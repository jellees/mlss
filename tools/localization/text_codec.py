"""Converts game text between its bytes and the markup used in the text assets (.csv files).

Markup:
    {BOX w h}       the two header bytes of a dialogue message (box width and height, decimal)
    {NEWLINE}       FF 00, new line
    {FF xx}         another FF command; FF 01 and FF 0B-FF 11 take an argument byte: {FF 0B 01}
    {0}, {87}       any other byte, in hex: 00 (inside item names), 01-1F and 7F-9F (special
                    characters such as the button icons)
    \\{, \\\\         a literal { or backslash
Everything else is the character itself: the font follows ASCII and Latin-1 (0xE9 = é).

Run it (PYTHONPATH=tools python3 -m localization.text_codec) to check that every text in the ROM
survives a decode/encode round trip.
"""

import re
import struct
import sys

COMMAND = 0xFF
# FF commands followed by an argument byte
COMMANDS_WITH_ARGUMENT = {0x01} | set(range(0x0B, 0x12))
# Named FF commands
COMMAND_NAMES = {0x00: "NEWLINE"}
COMMAND_CODES = {name: code for code, name in COMMAND_NAMES.items()}

TOKEN = re.compile(r"\\(.)|\{([^}]*)\}|([^\\{])", re.S)
HEX_BYTE = re.compile(r"[0-9A-Fa-f]{1,2}$")


def is_plain(byte: int) -> bool:
    """Bytes written as the character itself."""
    return 0x20 <= byte <= 0x7E and byte not in (0x5C, 0x7B) or byte >= 0xA0


def decode(data: bytes, header: bool = False) -> str:
    """Decodes one text without its terminating 00 byte."""
    out = []
    i = 0
    if header:
        if len(data) < 2:
            raise ValueError("text is shorter than its header")
        out.append(f"{{BOX {data[0]} {data[1]}}}")
        i = 2
    while i < len(data):
        byte = data[i]
        i += 1
        if byte == COMMAND and i < len(data):
            code = data[i]
            i += 1
            if code in COMMAND_NAMES:
                out.append(f"{{{COMMAND_NAMES[code]}}}")
            elif code in COMMANDS_WITH_ARGUMENT and i < len(data):
                out.append(f"{{FF {code:02X} {data[i]:02X}}}")
                i += 1
            else:
                out.append(f"{{FF {code:02X}}}")
        elif byte == 0:
            out.append("{0}")
        elif byte in (0x5C, 0x7B):
            out.append("\\" + chr(byte))
        elif is_plain(byte):
            out.append(chr(byte))
        else:
            out.append(f"{{{byte:02X}}}")
    return "".join(out)


def encode(text: str, header: bool = False) -> bytes:
    """Encodes one text, without adding a terminating 00 byte."""
    out = bytearray()
    position = 0
    for match in TOKEN.finditer(text):
        if match.start() != position:
            raise ValueError(f"can't parse {text!r} at {position}")
        position = match.end()
        escaped, markup, char = match.groups()
        if escaped is not None or char is not None:
            code = ord(escaped if escaped is not None else char)
            if code > 0xFF:
                raise ValueError(f"{text!r}: character {chr(code)!r} is not in the font")
            out.append(code)
            continue
        words = markup.split()
        if not words:
            raise ValueError(f"{text!r}: empty {{}}")
        name, args = words[0], words[1:]
        if name == "BOX":
            if out or len(args) != 2:
                raise ValueError(f"{text!r}: {{BOX w h}} must start the text")
            out += bytes(int(arg) for arg in args)
        elif name in COMMAND_CODES and not args:
            out += bytes((COMMAND, COMMAND_CODES[name]))
        elif all(HEX_BYTE.match(word) for word in words):
            out += bytes(int(word, 16) for word in words)
        else:
            raise ValueError(f"{text!r}: unknown markup {{{markup}}}")
    if position != len(text):
        raise ValueError(f"can't parse {text!r} at {position}")
    if header and len(out) < 2:
        raise ValueError(f"{text!r}: missing {{BOX w h}}")
    return bytes(out)


# Self test: all texts in the ROM.

ROM_BASE = 0x08000000


def command_length(data: bytes, i: int) -> int:
    """Length of the FF command at data[i], with its argument byte (which can be 00)."""
    return 3 if data[i + 1] in COMMANDS_WITH_ARGUMENT else 2


def read_message(rom: bytes, address: int) -> bytes:
    """Reads a dialogue message up to its terminating 00 byte. The two header bytes can be 00, and
    so can the bytes of an FF command."""
    start = address - ROM_BASE
    i = start + 2
    while True:
        if rom[i] == COMMAND:
            i += command_length(rom, i)
        elif rom[i] == 0:
            return rom[start:i]
        else:
            i += 1


def read_strings(rom: bytes, pointers: set) -> dict:
    """Reads the C strings of text tables, without the 00 terminator and the padding. A name can
    contain a single 00 ("plural{0}singular"): such a string runs on to the next string, with only
    zero padding in between. Otherwise a string ends at its first 00, because other literals can
    follow it. 00 bytes that belong to an FF command (NEWLINE is FF 00) don't count."""

    def terminator(i: int, end: int | None) -> int:
        """The first 00 from i that isn't part of an FF command (or end)."""
        while i != end and rom[i] != 0:
            i += command_length(rom, i) if rom[i] == COMMAND else 1
        return i

    pointers = sorted(pointers - {0})
    strings = {}
    for pointer, next_pointer in zip(pointers, pointers[1:] + [None]):
        start = pointer - ROM_BASE
        end = next_pointer - ROM_BASE if next_pointer is not None else None
        first = terminator(start, end)
        stop = first
        if end is not None and first + 1 < end and rom[first + 1] != 0:
            # A single 00: does the rest end right before the next string?
            last = terminator(first + 1, end)
            while last + 1 < end and rom[last + 1] != 0:
                last = terminator(last + 1, end)
            if all(byte == 0 for byte in rom[last:end]):
                stop = last
        strings[pointer] = rom[start:stop]
    return strings


def _check(rom: bytes, address: int, header: bool, null_terminated: bool) -> None:
    if null_terminated:
        data = read_message(rom, address)
    else:
        data = rom[address - ROM_BASE:rom.index(b"\0", address - ROM_BASE)]
    text = decode(data, header)
    if encode(text, header) != data:
        sys.exit(f"{address:#x}: round trip failed for {text!r}")


def self_test(rom_path: str = "baserom.gba", database_path: str = "assets.json") -> None:
    import json
    from .project import Localization

    rom = open(rom_path, "rb").read()
    localization = Localization()
    languages = len(localization.language_codes)

    def word(address: int) -> int:
        return struct.unpack_from("<I", rom, address - ROM_BASE)[0]

    entries = [entry for entry in json.load(open(database_path)) if entry["path"].endswith(".csv")]
    count = 0

    # Dialogue banks: a row table char* [rows][language]
    dialogue = [entry for entry in entries if localization.asset_table(entry["path"]).dialogue]
    for entry in dialogue:
        table = int(entry["addr"]["us"], 16)
        for address in range(table, table + entry["rows"] * languages * 4, 4):
            _check(rom, word(address), True, True)
            count += 1

    # Text tables
    tables = [entry for entry in entries if entry not in dialogue]
    pointers = set()
    for entry in tables:
        start = int(entry["addr"]["us"], 16)
        cells = languages * entry["rows"] * len(localization.asset_table(entry["path"]).columns)
        pointers |= {word(start + i * 4) for i in range(cells)}
    for data in read_strings(rom, pointers).values():
        text = decode(data)
        if encode(text) != data:
            sys.exit(f"round trip failed for {text!r}")
        count += 1
    print(f"{count} texts survive the round trip")


if __name__ == "__main__":
    self_test(*sys.argv[1:])
