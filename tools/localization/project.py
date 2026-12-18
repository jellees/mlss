"""Reads localization.json, the project file of the text assets.

    directory   the folder of the csv files and the generated files
    languages   language code -> name, in the order of the language index in the game
    types       row structs of text tables, named in snake case (item_text -> struct ItemText):
                    ["name", "description"]   one member (and csv column) per name
                    {"texts": 14}             char* texts[14], csv columns 0-13
    tables      the text tables, named after their files in the directory (key_item ->
                <directory>/key_item.<language>.csv, built into <directory>/key_item.inc):
                    type            the row struct; or
                    columns         [column]: the csv column of a table of plain char* (one
                                    column; more columns need a type)
                    pointers        false when the pointer table is handwritten in the source
                    dialogue        true for a dialogue bank: one text column, each message is
                                    its own array and the row table goes to <name>.table.inc;
                                    every message starts with the {BOX w h} header
"""

import json
import sys
from dataclasses import dataclass
from pathlib import Path

PATH = Path("localization.json")
# The folder that the paths in assets.json are relative to
ASSET_DIRECTORY = Path("assets")

TABLE_OPTIONS = {"type", "columns", "pointers", "dialogue"}


@dataclass
class Table:
    name: str
    columns: list
    type: str | None
    pointers: bool
    dialogue: bool


class Localization:
    def __init__(self, path: Path = PATH):
        with open(path, encoding="utf-8") as f:
            data = json.load(f)
        self.directory = Path(data["directory"])
        self.language_codes = list(data["languages"])
        self.language_names = list(data["languages"].values())
        self.types = data["types"]
        for name, members in self.types.items():
            if isinstance(members, dict) and len(members) != 1:
                sys.exit(f"{path}: type {name}: an array type has one member")
        self.tables = {}
        for name, options in data["tables"].items():
            unknown = set(options) - TABLE_OPTIONS
            if unknown:
                sys.exit(f"{path}: table {name}: unknown options {sorted(unknown)}")
            if ("type" in options) == ("columns" in options):
                sys.exit(f"{path}: table {name}: give either a type or columns")
            if "type" in options and options["type"] not in self.types:
                sys.exit(f"{path}: table {name}: unknown type {options['type']}")
            table = Table(name=name,
                          columns=(self.columns(options["type"]) if "type" in options
                                   else options["columns"]),
                          type=options.get("type"),
                          pointers=options.get("pointers", True),
                          dialogue=options.get("dialogue", False))
            if not table.type and len(table.columns) != 1:
                sys.exit(f"{path}: table {name}: a table without a type has one column")
            if table.dialogue and (table.type or "pointers" in options):
                sys.exit(f"{path}: table {name}: a dialogue bank has no type and no pointers"
                         " option")
            self.tables[name] = table

    def columns(self, type_name: str) -> list:
        """The csv columns of a type."""
        members = self.types[type_name]
        if isinstance(members, dict):
            return [str(number) for number in range(next(iter(members.values())))]
        return list(members)

    def members(self, type_name: str) -> list:
        """The struct members of a type, as C declarations."""
        members = self.types[type_name]
        if isinstance(members, dict):
            name, count = next(iter(members.items()))
            return [f"char* {name}[{count}];"]
        return [f"char* {member};" for member in members]

    def asset_table(self, asset_path: str) -> Table:
        """The table of a text entry of assets.json: localization/key_item.csv -> key_item."""
        try:
            name = (ASSET_DIRECTORY / asset_path).relative_to(self.directory).with_suffix("")
        except ValueError:
            sys.exit(f"{asset_path}: not in the localization directory {self.directory}")
        return self.table(name.as_posix())

    def table(self, name: str) -> Table:
        if name not in self.tables:
            sys.exit(f"{PATH}: no table {name}")
        return self.tables[name]
