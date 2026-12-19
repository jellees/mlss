"""Extracts the text tables of assets.json from the ROM, as one csv file per language.

The addr of a text table is its texts[language][row][column]; that of a dialogue bank is its row
table char* [row][language], whose messages start with the two {BOX w h} bytes and end at a 00
byte. A table's rows are keyed from the English text (or by the entry's keys); a dialogue bank's
rows by number, because the original names are lost.
"""

import csv
import re
import struct
import unicodedata
from pathlib import Path

from . import text_codec
from .project import Localization

ROM_BASE = 0x08000000


def terminator(rom: bytes, i: int, end: int | None = None) -> int:
    """The first 00 from rom[i] that isn't part of an FF command (NEWLINE is FF 00), or end."""
    while i != end and rom[i] != 0:
        i += text_codec.length(rom, i)
    return i


def read_strings(rom: bytes, pointers: set) -> dict:
    """Reads the C strings of text tables, without the 00 terminator and the padding. A name can
    contain a single 00 ("plural{0}singular"): such a string runs on to the next string, with only
    zero padding in between. Otherwise a string ends at its first 00, because other literals can
    follow it."""
    pointers = sorted(pointers - {0})
    strings = {}
    for pointer, next_pointer in zip(pointers, pointers[1:] + [None]):
        start = pointer - ROM_BASE
        end = next_pointer - ROM_BASE if next_pointer is not None else None
        stop = terminator(rom, start, end)
        if end is not None:
            # Single 00 bytes: does the string then end right before the next one?
            last = stop
            while last + 1 < end and rom[last + 1] != 0:
                last = terminator(rom, last + 1, end)
            if not any(rom[last:end]):
                stop = last
        strings[pointer] = rom[start:stop]
    return strings


def make_key(text: str) -> str:
    """Makes a csv key from the English text: the singular of "plural{0}singular" names."""
    text = text.split("{0}")[-1].replace("{NEWLINE}", " ")
    text = re.sub(r"\{[^}]*\}|\\", "", text)
    text = unicodedata.normalize("NFKD", text).encode("ascii", "ignore").decode()
    return re.sub(r"[^a-z0-9]+", "_", text.lower()).strip("_")


def make_keys(keys: list, texts: list) -> list:
    """The given keys, then keys made from the texts of the other rows. Rows are sometimes
    duplicates (unused rows were never removed), so a key can get a number."""
    keys = list(keys)
    for text in texts[len(keys):]:
        key = make_key(text) or f"row_{len(keys)}"
        unique, number = key, 2
        while unique in keys:
            unique, number = f"{key}_{number}", number + 1
        keys.append(unique)
    return keys


class TextExtractor:
    def __init__(self, rom: bytes, entries: list, region: str):
        """entries: the text entries of assets.json."""
        self.rom = rom
        self.region = region
        self.localization = Localization()
        self.languages = len(self.localization.language_codes)
        # The strings of all text tables, read together: a string ends where the next one starts.
        pointers = set()
        for entry in entries:
            table = self.localization.asset_table(entry["path"])
            if region in entry["addr"] and not table.dialogue:
                pointers.update(pointer for language in self.pointers(entry)
                                for row in language for pointer in row)
        self.strings = read_strings(rom, pointers)

    def pointers(self, entry: dict) -> list:
        """The string pointers of a text table or the message pointers of a dialogue bank, as
        [language][row][column]."""
        table = self.localization.asset_table(entry["path"])
        languages, rows, columns = self.languages, entry["rows"], len(table.columns)
        offset = int(entry["addr"][self.region], 16) - ROM_BASE
        words = struct.unpack_from(f"<{languages * rows * columns}I", self.rom, offset)

        def index(language: int, row: int, column: int) -> int:
            if table.dialogue:
                return row * languages + language
            return (language * rows + row) * columns + column

        return [[[words[index(language, row, column)] for column in range(columns)]
                 for row in range(rows)] for language in range(languages)]

    def decode(self, pointer: int, dialogue: bool) -> str:
        if dialogue:
            start = pointer - ROM_BASE
            return text_codec.decode(self.rom[start:terminator(self.rom, start + 2)], header=True)
        # An empty cell is a NULL pointer.
        return text_codec.decode(self.strings[pointer]) if pointer else ""

    def csv_path(self, output: Path, code: str | None = None) -> Path:
        """foo.csv -> foo.<language>.csv (the first language by default)"""
        return output.with_suffix(f".{code or self.localization.language_codes[0]}.csv")

    def extract(self, entry: dict, output: Path) -> None:
        table = self.localization.asset_table(entry["path"])
        texts = [[[self.decode(pointer, table.dialogue) for pointer in row] for row in language]
                 for language in self.pointers(entry)]
        if table.dialogue:
            keys = [str(row) for row in range(entry["rows"])]
        else:
            keys = make_keys(entry.get("keys", []), [row[0] for row in texts[0]])
        for code, rows in zip(self.localization.language_codes, texts):
            with open(self.csv_path(output, code), "w", newline="", encoding="utf-8") as f:
                writer = csv.writer(f, lineterminator="\n")
                lines = [["key"] + table.columns] + [[key] + row for key, row in zip(keys, rows)]
                writer.writerows(zip(*lines) if table.transpose else lines)
