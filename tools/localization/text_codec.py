"""Converts game text between its bytes and the markup used in the text assets (.csv files).

Markup:
    {BOX w h}       the two header bytes of a dialogue message (box width and height, decimal)
    {NEWLINE}       FF 00, new line
    {FF xx}         another FF command; FF 01 and FF 0B-FF 11 take an argument byte: {FF 0B 01}
    {0}, {87}       any other byte, in hex: 00 (inside item names), 01-1F and 7F-9F (special
                    characters such as the button icons)
    \\{, \\\\         a literal { or backslash
Everything else is the character itself: the font follows ASCII and Latin-1 (0xE9 = é).
"""

import re

COMMAND = 0xFF
# FF commands followed by an argument byte
COMMANDS_WITH_ARGUMENT = {0x01} | set(range(0x0B, 0x12))
NAMES = {b"\xff\x00": "NEWLINE"}
CODES = {name: code for code, name in NAMES.items()}

TOKEN = re.compile(r"\\(?P<escaped>.)|\{(?P<markup>[^}]*)\}|(?P<char>[^\\{])|(?P<error>.)", re.S)
HEX_BYTE = re.compile(r"[0-9A-Fa-f]{1,2}$")


def length(data: bytes, i: int) -> int:
    """Length of the character at data[i]: an FF command is 2 bytes, or 3 with its argument byte
    (which can be 00)."""
    if data[i] != COMMAND or i + 1 == len(data):
        return 1
    return 3 if data[i + 1] in COMMANDS_WITH_ARGUMENT else 2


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
        character = data[i:i + length(data, i)]
        i += len(character)
        byte = character[0]
        if character in NAMES:
            out.append(f"{{{NAMES[character]}}}")
        elif len(character) > 1:
            out.append(f"{{{' '.join(f'{part:02X}' for part in character)}}}")
        elif byte == 0:
            out.append("{0}")
        elif byte in b"\\{":
            out.append("\\" + chr(byte))
        elif 0x20 <= byte <= 0x7E or byte >= 0xA0:
            out.append(chr(byte))
        else:
            out.append(f"{{{byte:02X}}}")
    return "".join(out)


def encode(text: str) -> bytes:
    """Encodes one text, without adding a terminating 00 byte."""
    out = bytearray()
    for match in TOKEN.finditer(text):
        kind, value = match.lastgroup, match[match.lastgroup]
        if kind == "error":
            raise ValueError(f"{text!r}: unexpected {value!r} at {match.start()}")
        if kind != "markup":
            if ord(value) > 0xFF:
                raise ValueError(f"{text!r}: character {value!r} is not in the font")
            out.append(ord(value))
            continue
        words = value.split()
        if words[:1] == ["BOX"]:
            if out or len(words) != 3:
                raise ValueError(f"{text!r}: {{BOX w h}} must start the text")
            out += bytes(int(word) for word in words[1:])
        elif len(words) == 1 and words[0] in CODES:
            out += CODES[words[0]]
        elif words and all(HEX_BYTE.match(word) for word in words):
            out += bytes(int(word, 16) for word in words)
        else:
            raise ValueError(f"{text!r}: unknown markup {{{value}}}")
    return bytes(out)
