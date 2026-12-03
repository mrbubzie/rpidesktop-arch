#!/usr/bin/env python3
"""Copy the Arch mirror signatures embedded in the pacman sync databases."""
from base64 import b64decode
from pathlib import Path
import re
import sys
import tarfile

sync, repository = map(Path, sys.argv[1:])
entries = {}
for repo in ("core", "extra", "alarm"):
    with tarfile.open(sync / f"{repo}.db", "r:*") as database:
        for member in database:
            if not member.name.endswith("/desc"):
                continue
            with database.extractfile(member) as record:
                desc = record.read().decode()
            fields = dict(re.findall(r"^%([A-Z]+)%\n([^\n]+)$", desc, re.M))
            entries[fields["FILENAME"]] = fields

for package in repository.glob("*.pkg.tar.*"):
    if package.name.startswith("rpd-arch-") or package.suffix == ".sig":
        continue
    signature = package.with_name(package.name + ".sig")
    if signature.exists():
        continue
    if encoded := entries[package.name].get("PGPSIG"):
        signature.write_bytes(b64decode(encoded, validate=True))
    else:
        raise SystemExit(f"Missing Arch Linux ARM signature for {package.name}")
