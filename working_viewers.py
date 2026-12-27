"""Rebuild standalone readers from verified assembly outputs without running CAD."""
import argparse
import csv
import hashlib
import json
from pathlib import Path

from presentation import assembly_viewer


ROOT = Path(__file__).resolve().parent


def refresh(folder):
    output = folder / "assembly"
    data = json.loads((output / "assembly_manifest.json").read_bytes())
    report = json.loads((output / "validation.json").read_bytes())
    if report["status"] != "passed":
        raise ValueError(f"Check the assembly validation in {output}")
    for file, digest in ((folder / "3dpr.stl", data["print_layout_sha256"]),
                         (output / "assembly_instructions.pdf", report["pdf_sha256"])):
        if hashlib.sha256(file.read_bytes()).hexdigest() != digest:
            raise ValueError(f"Rebuild the book after changes to {file}")
    with (output / "parts.csv").open(encoding="utf-8", newline="") as stream:
        rows = list(csv.DictReader(stream))
    if len(rows) != len(data["parts"]) or {r["key"] for r in rows} != set(data["parts"]):
        raise ValueError(f"Wrong part list in {folder}")
    for row in rows:
        part = data["parts"][row["key"]]
        if row["id"] != part["id"] or int(row["quantity"]) != part["quantity"]:
            raise ValueError(f"Check inventory for {row['key']} in {folder}")
    assembly_viewer.publish(output=output, data=data)


def main(**kwargs):
    kwargs.setdefault("filter", "")
    kwargs.setdefault("root", ROOT)
    root = Path(kwargs["root"])
    count = 0
    for source in sorted((root / "config/part_details").glob("*/working.yaml")):
        if kwargs["filter"] in source.parent.name:
            refresh(root / "parts" / source.parent.name)
            count += 1
    if not count:
        raise ValueError("No matching clamp designs")
    print(f"Updated {count} offline guides")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--filter", default="")
    main(**vars(parser.parse_args()))
