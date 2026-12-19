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
#   foo.csv             text table, extracted as one foo.<language>.csv per language by
#                       tools/localization/extract.py; its columns, languages and kind are in
#                       localization.json, and textgen.py turns it into foo.inc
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
#   Text tables only (no size; addr is the table, see tools/localization/extract.py):
#   rows          number of rows
#   keys          optional row keys; by default a key is made from the English text of the row

import argparse
import json
import re
import struct
import subprocess
import sys
import tempfile
from pathlib import Path

from localization.extract import TextExtractor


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


def gbagfx(*args: str) -> None:
    if not Path(GBAGFX_PATH).exists():
        sys.exit(f"{GBAGFX_PATH} not found, run `make tools` first")
    result = subprocess.run([GBAGFX_PATH, *args], capture_output=True, text=True)
    if result.returncode != 0:
        sys.exit(f"gbagfx {' '.join(args)} failed:\n{result.stderr}")


class Extractor:
    """Extracts the assets of one region; every asset type has its own extract_ method."""

    def __init__(self, rom: bytes, db: list, region: str, temp: Path):
        self.rom = rom
        self.region = region
        self.temp = temp
        # Graphics are colored with the palettes from the ROM, so an edited palette file doesn't
        # matter.
        self.palettes = {entry["path"]: self.read(entry) for entry in db
                         if entry["path"].endswith((PALETTE_SUFFIX, ".gbapal"))
                         and region in entry["addr"]}
        self.texts = TextExtractor(rom, [entry for entry in db if is_text(entry)], region)

    def output_file(self, entry: dict, output: Path) -> Path:
        """The file that shows that an asset was extracted."""
        return self.texts.csv_path(output) if is_text(entry) else output

    def extract(self, entry: dict, output: Path) -> None:
        path = entry["path"]
        if is_text(entry):
            self.texts.extract(entry, output)
        elif GRAPHICS_PATTERN.search(path):
            self.extract_graphics(entry, output)
        elif path.endswith(PALETTE_SUFFIX):
            self.extract_palette(entry, output)
        elif path.endswith(SAMPLE_SUFFIX):
            self.extract_sample(entry, output)
        else:
            output.write_bytes(self.read(entry))

    def read(self, entry: dict) -> bytes:
        """The data of an entry, decompressed."""
        count = entry.get("count", 1)
        if isinstance(count, dict):
            count = count[self.region]
        addr = entry["addr"][self.region]
        offset = int(addr, 16)
        if offset >= ROM_BASE:
            offset -= ROM_BASE
        size = entry["size"] * count
        data = self.rom[offset:offset + size]
        if len(data) != size:
            sys.exit(f"{entry['path']}: {addr} + {size:#x} is outside of the ROM")
        return self.decompress(entry, data) if entry.get("compressed", False) else data

    def decompress(self, entry: dict, data: bytes) -> bytes:
        compressed = self.temp / "data.mlz"
        compressed.write_bytes(data)
        gbagfx(str(compressed), str(self.temp / "data.bin"))
        decompressed = (self.temp / "data.bin").read_bytes()

        # Check that the build can recreate the original bytes.
        gbagfx(str(self.temp / "data.bin"), str(self.temp / "check.mlz"))
        if (self.temp / "check.mlz").read_bytes() != data:
            sys.exit(f"{entry['path']}: recompressing doesn't give the original data"
                     " (wrong size or address?)")
        return decompressed

    def extract_palette(self, entry: dict, output: Path) -> None:
        data = self.read(entry)
        if len(data) % 2 != 0:
            sys.exit(f"{entry['path']}: size {len(data)} is not a multiple of 2")
        # A JASC palette can't store bit 15 of a color, so the build couldn't recreate it.
        for i in range(0, len(data), 2):
            if data[i + 1] & 0x80:
                sys.exit(f"{entry['path']}: color {i // 2} has bit 15 set,"
                         " extract it as .gbapal instead")

        raw = self.temp / "palette.gbapal"
        raw.write_bytes(data)
        gbagfx(str(raw), str(output))

    def extract_graphics(self, entry: dict, output: Path) -> None:
        data = self.read(entry)
        bit_depth = int(GRAPHICS_PATTERN.search(entry["path"]).group(1))
        tile_size = bit_depth * 8
        if len(data) % tile_size != 0:
            sys.exit(f"{entry['path']}: size {len(data)} is not a multiple of the tile size"
                     f" ({tile_size})")

        tiles = len(data) // tile_size
        width = entry.get("width", 1)
        if tiles % width != 0 and "num_tiles" not in entry:
            sys.exit(f"{entry['path']}: {tiles} tiles don't fill rows of {width};"
                     " change width or set num_tiles")

        raw = self.temp / f"graphics.{bit_depth}bpp"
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
            raw = self.temp / "graphics.8bpp"

        raw.write_bytes(data)
        args = [str(raw), str(output), "-width", str(width)]

        if "palette" in entry:
            palette = self.palettes.get(entry["palette"])
            if palette is None:
                sys.exit(f"{entry['path']}: palette {entry['palette']} is not in the database"
                         " for this region")
            if "palette_banks" in entry:
                highest = max(bank for _, bank in entry["palette_banks"])
                if len(palette) < (highest + 1) * 32:
                    sys.exit(f"{entry['path']}: palette {entry['palette']} has no bank {highest}")
                # Color 0 is transparent: give every bank the same one, so the background is even.
                palette = b"".join(palette[0:2] + palette[i + 2:i + 32]
                                   for i in range(0, len(palette), 32))
            elif bit_depth == 4:
                bank = entry.get("palette_bank", 0)
                palette = palette[bank * 32:(bank + 1) * 32]
                if len(palette) != 32:
                    sys.exit(f"{entry['path']}: palette {entry['palette']} has no bank {bank}")
            palette_path = self.temp / "palette.gbapal"
            palette_path.write_bytes(palette)
            args += ["-palette", str(palette_path)]

        for option in ("mwidth", "mheight"):
            if option in entry:
                args += [f"-{option}", str(entry[option])]

        gbagfx(*args)

    def extract_sample(self, entry: dict, output: Path) -> None:
        """The sample format is described in tools/wav2sample/wav2sample.c."""
        data = self.read(entry)
        flags, rate, loop_start, length = struct.unpack_from("<4I", data)
        samples = data[16:]
        if length != len(samples):
            sys.exit(f"{entry['path']}: size is {len(data)},"
                     f" but the sample has {length} bytes of data")
        # The build couldn't recreate these.
        if (flags not in (0, SAMPLE_FLAG_LOOP) or rate % 1024 != 0
                or (flags == 0 and loop_start != 0)):
            sys.exit(f"{entry['path']}: unexpected sample header")
        rate //= 1024

        def chunk(name: bytes, content: bytes) -> bytes:
            return name + struct.pack("<I", len(content)) + content + b"\0" * (len(content) % 2)

        wav = b"WAVE" + chunk(b"fmt ", struct.pack("<HHIIHH", 1, 1, rate, rate, 1, 8))
        wav += chunk(b"data", samples)
        if flags & SAMPLE_FLAG_LOOP:
            # Sampler chunk: the sample period in nanoseconds, the key that plays the sample at its
            # own pitch (60) and one forward loop. The end of the loop is the last sample that is
            # played.
            sampler = struct.pack("<9I", 0, 0, round(1_000_000_000 / rate), 60, 0, 0, 0, 1, 0)
            wav += chunk(b"smpl", sampler + struct.pack("<6I", 0, 0, loop_start, length - 1, 0, 0))
        output.write_bytes(b"RIFF" + struct.pack("<I", len(wav)) + wav)



def is_text(entry: dict) -> bool:
    return entry["path"].endswith(TEXT_SUFFIX)


def write_rules(db: list, out_dir: Path) -> None:
    """Writes assets.mk: the gbagfx flags the Makefile needs to turn pngs back into binary data."""
    rules = []
    for entry in db:
        flags = [f"-{option} {entry[option]}" for option in ("num_tiles", "mwidth", "mheight")
                 if option in entry]
        if GRAPHICS_PATTERN.search(entry["path"]) and flags:
            target = out_dir / GRAPHICS_PATTERN.sub(lambda m: f".{m.group(1)}bpp", entry["path"])
            rules.append(f"{target.as_posix()}: GFX_FLAGS := {' '.join(flags)}\n")
    out_dir.mkdir(parents=True, exist_ok=True)
    (out_dir / "assets.mk").write_text("# Generated by tools/extractor.py from assets.json\n"
                                       + "".join(rules))


def extract_data(rom_path: str, out_path: str, region: str, force: bool, quiet: bool) -> None:
    with open(DATABASE_PATH, "r") as f:
        db = json.load(f)
    out_dir = Path(out_path)
    extracted = skipped = 0
    with tempfile.TemporaryDirectory() as temp:
        extractor = Extractor(Path(rom_path).read_bytes(), db, region, Path(temp))
        for entry in db:
            output = out_dir / entry["path"]
            if extractor.output_file(entry, output).exists() and not force:
                skipped += 1
            elif region in entry["addr"]:
                if not quiet:
                    print(f"Extracting {entry['path']}")
                output.parent.mkdir(parents=True, exist_ok=True)
                extractor.extract(entry, output)
                extracted += 1
    write_rules(db, out_dir)
    if not quiet:
        print(f"Extracted {extracted} assets, skipped {skipped} existing ones"
              " (use --force to overwrite)")


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("-r", "--region", type=str, choices=["us"], default="us",
                        help="The region of the rom to extract from")
    parser.add_argument("--rom", default=ROM_PATH, help="The rom to extract from")
    parser.add_argument("--out", default=ASSETS_PATH, help="The folder to extract the assets to")
    parser.add_argument("-f", "--force", action="store_true",
                        help="Overwrite assets that already exist")
    parser.add_argument("-q", "--quiet", action="store_true", help="Suppress output")

    args = parser.parse_args()
    extract_data(args.rom, args.out, args.region, args.force, args.quiet)
