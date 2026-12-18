# Credits to biosp4rk for this extractor.
# Original copy taken from https://github.com/testyourmine/cvaos.
#
# Extracts the assets listed in assets.json from the base ROM into the assets folder. The file
# name says what an asset is and how the build turns it back into data:
#   foo.bin             raw bytes
#   foo.gbapal          raw GBA palette
#   foo.pal             GBA palette as an editable JASC palette, converted with gbagfx
#   foo.wav             sound sample, converted with wav2sample
#   foo.4bpp.png        graphics (also .1bpp.png, .8bpp.png), converted with gbagfx
#   foo.csv             text table, extracted as one foo.<language>.csv per language and turned
#                       into foo.inc (dFooTexts, dFooTextPointers) by tools/localization/textgen.py (markup:
#                       tools/localization/text_codec.py). Its columns, languages and kind (dialogue bank or
#                       not) are in localization.json (see tools/localization/project.py).
# Compressed data is extracted decompressed; the source file includes foo.4bpp.mlz.inc (or
# foo.bin.mlz.inc) and the build compresses it again with gbagfx.
#
# Database entries:
#   path          output path, relative to the assets folder
#   addr          ROM address per region, as a hex string
#   size          size in bytes (of one element when count is given)
#   count         optional number of elements, an int or a per-region dict
#   compressed    true when the data is compressed (MLSS format); size is the compressed size
#   Graphics only:
#   width         width of the png in tiles (default 1)
#   palette       path of a palette entry (.pal or .gbapal), used to color the png (default
#                 grayscale)
#   palette_bank  16-color bank of that palette to use for 4bpp graphics (default 0)
#   palette_banks 4bpp graphics whose tiles use different banks of the palette: [first tile, bank]
#                 pairs, each bank used up to the next pair. The png is then 8-bit with the whole
#                 palette (pixel = bank * 16 + color); the build keeps the low 4 bits of each pixel.
#   mwidth        metatile width in tiles (passed to gbagfx both ways)
#   mheight       metatile height in tiles (passed to gbagfx both ways)
#   num_tiles     tile count, when it isn't a multiple of the width (passed to gbagfx when building)
#   Text tables only (no size; addr is the table texts[language][rows][columns], or for a dialogue
#   bank its row table char* [rows][language], whose messages end at a 00 byte):
#   rows          number of rows
#   keys          optional row keys; by default a key is made from the English text of the row

import argparse
import csv
import json
import re
import struct
import subprocess
import sys
import tempfile
import unicodedata
from pathlib import Path

from localization import text_codec
from localization.project import Localization, Table


ROM_PATH = "baserom.gba"
ASSETS_PATH = "assets"
DATABASE_PATH = "assets.json"
GBAGFX_PATH = "tools/gbagfx/gbagfx"
ROM_BASE = 0x08000000

GRAPHICS_PATTERN = re.compile(r"\.([148])bpp\.png$")
TEXT_SUFFIX = ".csv"
PALETTE_SUFFIX = ".pal"
SAMPLE_SUFFIX = ".wav"
SAMPLE_FLAG_LOOP = 0x40000000


def read_entry(rom: bytes, entry: dict, region: str) -> bytes | None:
    addr = entry["addr"].get(region)
    if addr is None:
        return None

    count = entry.get("count", 1)
    if isinstance(count, dict):
        count = count[region]

    offset = int(addr, 16)
    if offset >= ROM_BASE:
        offset -= ROM_BASE

    size = entry["size"] * count
    data = rom[offset:offset + size]
    if len(data) != size:
        sys.exit(f"{entry['path']}: {addr} + {size:#x} is outside of the ROM")
    return data


def gbagfx(*args: str) -> None:
    if not Path(GBAGFX_PATH).exists():
        sys.exit(f"{GBAGFX_PATH} not found, run `make tools` first")
    result = subprocess.run([GBAGFX_PATH, *args], capture_output=True, text=True)
    if result.returncode != 0:
        sys.exit(f"gbagfx {' '.join(args)} failed:\n{result.stderr}")


def decompress(entry: dict, data: bytes, temp_dir: Path) -> bytes:
    compressed = temp_dir / "data.mlz"
    compressed.write_bytes(data)
    gbagfx(str(compressed), str(temp_dir / "data.bin"))
    decompressed = (temp_dir / "data.bin").read_bytes()

    # Check that the build can recreate the original bytes.
    gbagfx(str(temp_dir / "data.bin"), str(temp_dir / "check.mlz"))
    if (temp_dir / "check.mlz").read_bytes() != data:
        sys.exit(f"{entry['path']}: recompressing doesn't give the original data (wrong size or address?)")
    return decompressed


def extract_palette(entry: dict, data: bytes, output: Path, temp_dir: Path) -> None:
    if len(data) % 2 != 0:
        sys.exit(f"{entry['path']}: size {len(data)} is not a multiple of 2")
    # A JASC palette can't store bit 15 of a color, so the build couldn't recreate it.
    for i in range(0, len(data), 2):
        if data[i + 1] & 0x80:
            sys.exit(f"{entry['path']}: color {i // 2} has bit 15 set, extract it as .gbapal instead")

    raw = temp_dir / "palette.gbapal"
    raw.write_bytes(data)
    gbagfx(str(raw), str(output))


def extract_graphics(entry: dict, data: bytes, output: Path, palettes: dict, temp_dir: Path) -> None:
    bit_depth = int(GRAPHICS_PATTERN.search(entry["path"]).group(1))
    tile_size = bit_depth * 8
    if len(data) % tile_size != 0:
        sys.exit(f"{entry['path']}: size {len(data)} is not a multiple of the tile size ({tile_size})")

    tiles = len(data) // tile_size
    width = entry.get("width", 1)
    if tiles % width != 0 and "num_tiles" not in entry:
        sys.exit(f"{entry['path']}: {tiles} tiles don't fill rows of {width}; change width or set num_tiles")

    raw = temp_dir / f"graphics.{bit_depth}bpp"
    if "palette_banks" in entry:
        if bit_depth != 4 or "palette" not in entry:
            sys.exit(f"{entry['path']}: palette_banks needs 4bpp graphics and a palette")
        # Each tile in its own bank: write 8bpp tiles with the bank in the high bits.
        banks = sorted(entry["palette_banks"])
        expanded = bytearray()
        bank = 0
        for tile in range(tiles):
            while banks and banks[0][0] <= tile:
                bank = banks.pop(0)[1]
            for byte in data[tile * 32:(tile + 1) * 32]:
                expanded += bytes((bank << 4 | byte & 0xF, bank << 4 | byte >> 4))
        data = bytes(expanded)
        bit_depth = 8
        raw = temp_dir / "graphics.8bpp"

    raw.write_bytes(data)
    args = [str(raw), str(output), "-width", str(width)]

    if "palette" in entry:
        palette = palettes.get(entry["palette"])
        if palette is None:
            sys.exit(f"{entry['path']}: palette {entry['palette']} is not in the database for this region")
        if "palette_banks" in entry:
            highest = max(bank for _, bank in entry["palette_banks"])
            if len(palette) < (highest + 1) * 32:
                sys.exit(f"{entry['path']}: palette {entry['palette']} has no bank {highest}")
            # Color 0 is transparent: give every bank the same one, so the background is even.
            palette = b"".join(palette[0:2] + palette[i + 2:i + 32] for i in range(0, len(palette), 32))
        elif bit_depth == 4:
            bank = entry.get("palette_bank", 0)
            palette = palette[bank * 32:(bank + 1) * 32]
            if len(palette) != 32:
                sys.exit(f"{entry['path']}: palette {entry['palette']} has no bank {bank}")
        palette_path = temp_dir / "palette.gbapal"
        palette_path.write_bytes(palette)
        args += ["-palette", str(palette_path)]

    for option in ("mwidth", "mheight"):
        if option in entry:
            args += [f"-{option}", str(entry[option])]

    gbagfx(*args)


def extract_sample(entry: dict, data: bytes, output: Path) -> None:
    """The sample format is described in tools/wav2sample/wav2sample.c."""
    flags, rate, loop_start, length = struct.unpack_from("<4I", data)
    samples = data[16:]
    if length != len(samples):
        sys.exit(f"{entry['path']}: size is {len(data)}, but the sample has {length} bytes of data")
    # The build couldn't recreate these.
    if flags not in (0, SAMPLE_FLAG_LOOP) or rate % 1024 != 0 or (flags == 0 and loop_start != 0):
        sys.exit(f"{entry['path']}: unexpected sample header")
    rate //= 1024

    def chunk(name: bytes, content: bytes) -> bytes:
        return name + struct.pack("<I", len(content)) + content + b"\0" * (len(content) % 2)

    wav = b"WAVE" + chunk(b"fmt ", struct.pack("<HHIIHH", 1, 1, rate, rate, 1, 8))
    wav += chunk(b"data", samples)
    if flags & SAMPLE_FLAG_LOOP:
        # Sampler chunk: the sample period in nanoseconds, the key that plays the sample at its own
        # pitch (60) and one forward loop. The end of the loop is the last sample that is played.
        sampler = struct.pack("<9I", 0, 0, round(1_000_000_000 / rate), 60, 0, 0, 0, 1, 0)
        wav += chunk(b"smpl", sampler + struct.pack("<6I", 0, 0, loop_start, length - 1, 0, 0))
    output.write_bytes(b"RIFF" + struct.pack("<I", len(wav)) + wav)


def terminator(rom: bytes, i: int, end: int | None = None) -> int:
    """The first 00 from rom[i] that isn't part of an FF command (NEWLINE is FF 00), or end."""
    while i != end and rom[i] != 0:
        i += text_codec.length(rom, i)
    return i


def read_message(rom: bytes, address: int) -> bytes:
    """Reads a dialogue message up to its terminating 00 byte. The two header bytes can be 00."""
    start = address - ROM_BASE
    return rom[start:terminator(rom, start + 2)]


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
        first = terminator(rom, start, end)
        stop = first
        if end is not None and first + 1 < end and rom[first + 1] != 0:
            # A single 00: does the rest end right before the next string?
            last = terminator(rom, first + 1, end)
            while last + 1 < end and rom[last + 1] != 0:
                last = terminator(rom, last + 1, end)
            if all(byte == 0 for byte in rom[last:end]):
                stop = last
        strings[pointer] = rom[start:stop]
    return strings


def text_table_pointers(rom: bytes, entry: dict, table: Table, languages: int, region: str) -> list:
    """Returns the string pointers of a text table as [language][row][column]."""
    offset = int(entry["addr"][region], 16) - ROM_BASE
    rows = entry["rows"]
    columns = len(table.columns)
    words = struct.unpack_from(f"<{languages * rows * columns}I", rom, offset)
    return [[list(words[(language * rows + row) * columns:][:columns]) for row in range(rows)]
            for language in range(languages)]


def dialogue_pointers(rom: bytes, entry: dict, languages: int, region: str) -> list:
    """Returns the message pointers of a dialogue bank as [language][row]."""
    offset = int(entry["addr"][region], 16) - ROM_BASE
    words = struct.unpack_from(f"<{entry['rows'] * languages}I", rom, offset)
    return [list(words[language::languages]) for language in range(languages)]


def extract_dialogue(entry: dict, table: Table, codes: list, rom: bytes, region: str,
                     output: Path) -> None:
    """Dialogue keys are row numbers: the original names are lost."""
    pointers = dialogue_pointers(rom, entry, len(codes), region)
    for language, code in enumerate(codes):
        with open(text_path(output, code), "w", newline="", encoding="utf-8") as f:
            writer = csv.writer(f, lineterminator="\n")
            writer.writerow(["key"] + table.columns)
            for row, pointer in enumerate(pointers[language]):
                message = read_message(rom, pointer)
                writer.writerow([row, text_codec.decode(message, header=True)])


def make_key(text: str) -> str:
    """Makes a csv key from the English text: the singular of "plural{0}singular" names."""
    text = text.split("{0}")[-1].replace("{NEWLINE}", " ")
    text = re.sub(r"\{[^}]*\}|\\", "", text)
    text = unicodedata.normalize("NFKD", text).encode("ascii", "ignore").decode()
    return re.sub(r"[^a-z0-9]+", "_", text.lower()).strip("_")


def extract_text_table(entry: dict, table: Table, codes: list, rom: bytes, region: str,
                       strings: dict, output: Path) -> None:
    pointers = text_table_pointers(rom, entry, table, len(codes), region)
    keys = list(entry.get("keys", []))
    for row in pointers[0][len(keys):]:
        key = make_key(text_codec.decode(strings[row[0]])) if row[0] else ""
        key = key or f"row_{len(keys)}"
        # Rows are sometimes duplicates (unused rows were never removed).
        unique = key
        number = 2
        while unique in keys:
            unique = f"{key}_{number}"
            number += 1
        keys.append(unique)

    for language, code in enumerate(codes):
        with open(text_path(output, code), "w", newline="", encoding="utf-8") as f:
            writer = csv.writer(f, lineterminator="\n")
            writer.writerow(["key"] + table.columns)
            for key, row in zip(keys, pointers[language]):
                # An empty cell is a NULL pointer.
                writer.writerow([key] + [text_codec.decode(strings[p]) if p else "" for p in row])


def text_path(output: Path, language: str) -> Path:
    """foo.csv -> foo.<language>.csv"""
    return output.with_suffix(f".{language}{TEXT_SUFFIX}")


def make_rules(entry: dict, out_dir: Path) -> str | None:
    """Returns the gbagfx flags the Makefile needs to turn the png back into binary data."""
    flags = []
    for option in ("num_tiles", "mwidth", "mheight"):
        if option in entry:
            flags.append(f"-{option} {entry[option]}")
    if not flags:
        return None
    target = out_dir / GRAPHICS_PATTERN.sub(lambda m: f".{m.group(1)}bpp", entry["path"])
    return f"{target.as_posix()}: GFX_FLAGS := {' '.join(flags)}\n"


def extract_data(rom_path: str, out_path: str, region: str, force: bool, quiet: bool) -> None:
    rom = Path(rom_path).read_bytes()
    with open(DATABASE_PATH, "r") as f:
        db = json.load(f)

    out_dir = Path(out_path)
    rules = []
    extracted = skipped = 0

    # Graphics are colored with the palettes from the ROM, so an edited palette file doesn't matter.
    palettes = {}
    for entry in db:
        if entry["path"].endswith((PALETTE_SUFFIX, ".gbapal")):
            data = read_entry(rom, entry, region)
            if data is not None:
                palettes[entry["path"]] = data

    # The strings of all text tables, read together: a string ends where the next one starts.
    localization = Localization()
    codes = localization.language_codes
    text_pointers = set()
    for entry in db:
        if not entry["path"].endswith(TEXT_SUFFIX) or region not in entry["addr"]:
            continue
        table = localization.asset_table(entry["path"])
        if not table.dialogue:
            for language in text_table_pointers(rom, entry, table, len(codes), region):
                for row in language:
                    text_pointers.update(row)
    strings = read_strings(rom, text_pointers)

    with tempfile.TemporaryDirectory() as temp:
        for entry in db:
            path: str = entry["path"]
            is_graphics = GRAPHICS_PATTERN.search(path) is not None

            if is_graphics:
                rule = make_rules(entry, out_dir)
                if rule is not None:
                    rules.append(rule)

            output = out_dir / path
            is_text = path.endswith(TEXT_SUFFIX)
            if (text_path(output, "en") if is_text else output).exists() and not force:
                skipped += 1
                continue

            if is_text:
                if region not in entry["addr"]:
                    continue
                if not quiet:
                    print(f"Extracting {path}")
                output.parent.mkdir(parents=True, exist_ok=True)
                table = localization.asset_table(entry["path"])
                if table.dialogue:
                    extract_dialogue(entry, table, codes, rom, region, output)
                else:
                    extract_text_table(entry, table, codes, rom, region, strings, output)
                extracted += 1
                continue

            data = read_entry(rom, entry, region)
            if data is None:
                continue

            if not quiet:
                print(f"Extracting {path}")

            output.parent.mkdir(parents=True, exist_ok=True)
            if entry.get("compressed", False):
                data = decompress(entry, data, Path(temp))
            if is_graphics:
                extract_graphics(entry, data, output, palettes, Path(temp))
            elif path.endswith(PALETTE_SUFFIX):
                extract_palette(entry, data, output, Path(temp))
            elif path.endswith(SAMPLE_SUFFIX):
                extract_sample(entry, data, output)
            else:
                output.write_bytes(data)
            extracted += 1

    out_dir.mkdir(parents=True, exist_ok=True)
    (out_dir / "assets.mk").write_text("# Generated by tools/extractor.py from assets.json\n" + "".join(rules))

    if not quiet:
        print(f"Extracted {extracted} assets, skipped {skipped} existing ones (use --force to overwrite)")


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("-r", "--region", type=str, choices=["us"],
        default="us", help="The region of the rom to extract from")
    parser.add_argument("--rom", default=ROM_PATH, help="The rom to extract from")
    parser.add_argument("--out", default=ASSETS_PATH, help="The folder to extract the assets to")
    parser.add_argument("-f", "--force", action="store_true", help="Overwrite assets that already exist")
    parser.add_argument("-q", "--quiet", action="store_true", help="Suppress output")

    args = parser.parse_args()
    extract_data(args.rom, args.out, args.region, args.force, args.quiet)
