"""Cross-check the files produced by a full or filtered Make All."""
import csv
from hashlib import sha256
import json
import re

import fitz
import yaml

from working_3mf import ROOT, records
from part_details import definition_id, TAXONOMY


def digest(path):
    return sha256(path.read_bytes()).hexdigest()


def check_guides(folder):
    for filename in ("README.md", "README_AI.md"):
        text = (folder / filename).read_text(encoding="utf8")
        for ref in re.findall(r"\]\(([^)]+)\)",text):
            if not ref.startswith(("https://","#")) and not (folder/ref.split("#")[0]).exists():
                raise FileNotFoundError(folder/ref)


def check_project(folder, ids, **kwargs):
    sliced = kwargs.get("slice_profiles", True)
    index = yaml.safe_load((folder/"plates.yaml").read_bytes())
    projects = index["files"]
    seen = []
    reports = {entry["file"]:entry for entry in index.get("slice_validation",[])}
    for project in projects:
        file = project["file"]
        stamp = digest(folder/file)
        if project["sha256"]!=stamp:
            raise ValueError(f"3MF changed since publication in {folder}")
        if sliced and (reports[file]["sha256"]!=stamp or any(p["warnings"] for p in reports[file]["plates"])):
            raise ValueError(f"Check slice results for {folder/file}")
        for plate in project["plates"]:
            seen.append(plate["part_id"])
            if plate["source_sha256"] != [digest(ROOT/path) for path in plate["source_stls"]]:
                raise ValueError(f"3MF and STL differ in {folder}")
    if seen!=ids:
        raise ValueError(f"Wrong plate order in {folder}")


def check_part(folder, d, **kwargs):
    assembly = folder/"assembly"
    report = json.loads((assembly/"validation.json").read_bytes())
    manifest = json.loads((assembly/"assembly_manifest.json").read_bytes())
    layout = digest(folder/"3dpr.stl")
    if report["status"]!="passed" or manifest["print_layout_sha256"]!=layout:
        raise ValueError(f"Book failed validation in {folder}")
    if report["html_sha256"]!=digest(assembly/"assembly_instructions.html"):
        raise ValueError(f"Stale viewer in {folder}")
    for sub in ("parts_source","parts"):
        record = yaml.safe_load((ROOT/sub/folder.name/"working.yaml").read_bytes())
        taxonomy = {key:record[key] for key in TAXONOMY if record.get(key)}
        if definition_id(taxonomy)!=folder.name or record["oobb_details"]["pieces"]!=d["pieces"]:
            raise ValueError(f"Inventory mismatch in {sub}/{folder.name}")
    source = yaml.safe_load((ROOT/"config/part_details"/folder.name/"working.yaml").read_bytes())
    if source["guide_recipe"]!=d["guide_recipe"] or source["pieces"]!=d["pieces"]:
        raise ValueError(f"Stale definition in {folder}")
    link = ROOT/"navigation_oobb"
    for i in range(1,16):
        if d.get(f"taxonomy_{i}"):
            link /= d[f"taxonomy_{i}"]
    if digest(link/"3dpr.stl")!=layout or (link/"oomp_id.txt").read_text().strip()!=folder.name:
        raise ValueError(f"Stale navigation in {link}")
    for piece in d["pieces"]:
        for ext in ("stl","scad"):
            if digest(folder/f"part_{piece['index']}"/f"3dpr.{ext}")!=digest(folder/f"3dpr_{piece['role']}.{ext}"):
                raise ValueError(f"Stale indexed piece in {folder}")
    with fitz.open(assembly/"assembly_instructions.pdf") as book:
        if len(book)!=report["page_count"] or len(book)%4:
            raise ValueError(f"Invalid page count in {folder}")
        if d.get("cut_stock"):
            with (assembly/"cut_list.csv").open(encoding="utf8") as f:
                row, = csv.DictReader(f)
            if int(row["quantity"])!=d["cut_stock"]["quantity"] or float(row["finished_mm"])!=d["guide_length"]:
                raise ValueError(f"Guide lengths differ in {folder}")
            if report["page_roles"][3:5]!=["cut_list","cut_sheet"]:
                raise ValueError(f"Missing cut pages in {folder}")
            with fitz.open(assembly/"cut_sheet.pdf") as sheet:
                if len(sheet)!=1 or row["piece_id"] not in sheet[0].get_text():
                    raise ValueError(f"Wrong guide in {folder}")
    if d["oobb_type"]=="clamp_fancy":
        engineering=json.loads((folder/"engineering.json").read_bytes())
        if engineering["layout_sha256"]!=layout or engineering["hardware_clashes"]:
            raise ValueError(f"Stale engineering checks in {folder}")
        for file in ("animated.scad","interference_test.scad","motion.csv","contact_sheet.png","assembled.blend"):
            if not (folder/file).stat().st_size:
                raise ValueError(f"Empty {folder/file}")
    check_guides(folder)
    check_project(folder,[folder.name],**kwargs)


def main(**kwargs):
    ids=[]
    for folder,d in records(**kwargs):
        check_part(folder,d,**kwargs)
        ids.append(folder.name)
    if not ids:
        raise ValueError("No matching clamp definition")
    if not kwargs.get("filter") and not any(k in kwargs for k in ("width","widths","height","sizes")):
        check_guides(ROOT)
        check_project(ROOT/"output/main",ids,**kwargs)
    print(f"Validated {len(ids)} clamp designs")


if __name__=="__main__":
    main()
