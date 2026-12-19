"""Reads localization.json, the project file of the text assets.

    directory   the folder of the csv files and the generated files
    languages   language code -> name, in the order of the language index in the game
    types       row structs of text tables, named in snake case (item_text -> struct ItemText):
                    ["name", "description"]   one member (and csv column) per name
                    {"texts": 14}             char* texts[14], csv columns 0-13
    tables      the text tables, named after their files in the directory (key_item ->
                <directory>/key_item.<language>.csv, built into <directory>/key_item.inc):
                    type            the row struct; or
                    column          the csv column of a table of plain char*
                    pointers        false when the pointer table is handwritten in the source
                    dialogue        true for a dialogue bank (with a column): each message is its
                                    own array and the row table goes to <name>.table.inc; every
                                    message starts with the {BOX w h} header
                    transpose       true to store the table with a line per column and the keys
                                    in the header, for tables with few rows and many columns
"""

import json
import sys
from dataclasses import dataclass
from pathlib import Path

PATH = Path("localization.json")
# The folder that the paths in assets.json are relative to
ASSET_DIRECTORY = Path("assets")


@dataclass
class Type:
    name: str
    columns: list
    members: list  # C declarations
    array: bool    # one char* array member


@dataclass
class Table:
    name: str
    columns: list
    type: Type | None
    pointers: bool
    dialogue: bool
    transpose: bool


def read_type(name: str, members) -> Type:
    if isinstance(members, list):
        return Type(name, members, [f"char* {member};" for member in members], False)
    if len(members) != 1:
        sys.exit(f"{PATH}: type {name}: an array type has one member")
    (member, count), = members.items()
    return Type(name, [str(number) for number in range(count)], [f"char* {member}[{count}];"],
                True)


def read_table(name: str, options: dict, types: dict) -> Table:
    def error(message: str):
        sys.exit(f"{PATH}: table {name}: {message}")

    unknown = set(options) - {"type", "column", "pointers", "dialogue", "transpose"}
    if unknown:
        error(f"unknown options {sorted(unknown)}")
    if ("type" in options) == ("column" in options):
        error("give either a type or a column")
    if "type" in options and options["type"] not in types:
        error(f"unknown type {options['type']}")
    if options.get("dialogue") and ("type" in options or "pointers" in options):
        error("a dialogue bank has no type and no pointers option")
    row_type = types.get(options.get("type"))
    return Table(name, row_type.columns if row_type else [options["column"]], row_type,
                 options.get("pointers", True), options.get("dialogue", False),
                 options.get("transpose", False))


class Localization:
    def __init__(self):
        with open(PATH, encoding="utf-8") as f:
            data = json.load(f)
        self.directory = Path(data["directory"])
        self.language_codes = list(data["languages"])
        self.language_names = list(data["languages"].values())
        self.types = {name: read_type(name, members) for name, members in data["types"].items()}
        self.tables = {name: read_table(name, options, self.types)
                       for name, options in data["tables"].items()}

    def table(self, name: str) -> Table:
        if name not in self.tables:
            sys.exit(f"{PATH}: no table {name}")
        return self.tables[name]

    def asset_table(self, asset_path: str) -> Table:
        """The table of a text entry of assets.json: localization/key_item.csv -> key_item."""
        try:
            name = (ASSET_DIRECTORY / asset_path).relative_to(self.directory).with_suffix("")
        except ValueError:
            sys.exit(f"{asset_path}: not in the localization directory {self.directory}")
        return self.table(name.as_posix())
