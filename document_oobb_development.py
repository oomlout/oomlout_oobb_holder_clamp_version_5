"""Opt-in, per-design SCAD snapshots. No Git operations or network access."""
import argparse
from contextlib import contextmanager
from datetime import datetime, timezone
from hashlib import sha256
import json
from pathlib import Path
import re
import shutil


def versions(folder):
    found = {}
    for path in (Path(folder) / "3dpr").glob("3dpr_*.scad"):
        match = re.fullmatch(r"3dpr_([1-9][0-9]*)\.scad", path.name)
        if match:
            found[int(match[1])] = path
    return dict(sorted(found.items()))


def save_index(folder, records):
    lines = ["# OOBB development", "",
             "Use [3dpr.scad](../3dpr.scad) for the current design. Numbered files are historical and can contain known defects.",
             "", "The date records when the snapshot was saved. Reconstructed entries describe earlier work.",
             "", "Run [make_animation.py](make_animation.py) to regenerate the STL and PNG views and the three separate Blender scenes and movies for the print layout, assembled design and exploded design.",
             "", "| Print | Assembly | Exploded | Origin | Change |", "| --- | --- | --- | --- | --- |"]
    for name, record in records.items():
        note = " ".join(record["note"].split()).replace("|", "&#124;")
        number = Path(name).stem.split("_")[1]
        assembly = record.get("assembly")
        link = f"[{assembly['origin']}](assembled/assembled_{number}.scad)" if assembly else "Pending"
        exploded = record.get("exploded")
        detail = f"[{exploded['origin']}](exploded/exploded_{number}.scad)" if exploded else "Pending"
        lines.append(f"| [{name}](3dpr/{name}) | {link} | {detail} | {record['origin']} | {note} |")
    lines.extend(["", "See [development.json](development.json) for UTC capture times and SHA-256 hashes.", ""])
    for name, text in (("development.json", json.dumps(records, indent=2, ensure_ascii=False) + "\n"),
                       ("DEVELOPMENT.md", "\n".join(lines))):
        dest = folder / name
        tmp = dest.with_suffix(dest.suffix + ".tmp")
        tmp.write_text(text, encoding="utf-8")
        tmp.replace(dest)


def prepare_history(part):
    history = Path(part) / "history"
    template = Path(__file__).resolve().parent / "development"
    for name in ("make_animation.py", "source_files/README.md", "source_files/style.json",
                 "source_files/scene.py", "source_files/encode.py",
                 "source_files/views.py", "source_files/motion.py",
                 "source_files/turntable.py", "source_files/workbench.py", "source_files/workbench.json",
                 "source_files/mat_art.py", "source_files/oomlout.svg", ".gitignore"):
        target = history / name
        target.parent.mkdir(parents=True, exist_ok=True)
        if not target.exists():
            shutil.copyfile(template / name, target)
    for view in ("3dpr", "assembled", "exploded"):
        (history / view).mkdir(exist_ok=True)
    return history


def snapshot(folder, **kwargs):
    enabled = kwargs.get("document_oobb_development", False)
    note = kwargs.get("note", "Updated the generated print layout.")
    origin = kwargs.get("origin", "Generated")
    folder = Path(folder)
    source = Path(kwargs.get("source", folder / "3dpr.scad"))
    if not enabled or not source.is_file():
        return None
    folder = prepare_history(folder)
    payload = source.read_bytes()
    if not payload.strip():
        raise ValueError(f"Cannot record empty source {source}")
    found = versions(folder)
    last = max(found, default=0)
    if last and not kwargs.get("force_revision") and found[last].read_bytes().replace(b"\r\n",b"\n") == payload.replace(b"\r\n",b"\n"):
        return None
    index = folder / "development.json"
    records = json.loads(index.read_bytes()) if index.exists() else {}
    for path in found.values():
        if path.name not in records:
            records[path.name] = dict(note="Existing snapshot", origin="Imported",
                                      sha256=sha256(path.read_bytes()).hexdigest(), captured_utc=None)
    if any(not (folder / "3dpr" / name).is_file() for name in records):
        raise FileNotFoundError("Restore missing snapshots before continuing the history")
    target = folder / "3dpr" / f"3dpr_{last + 1}.scad"
    with target.open("xb") as output:
        output.write(payload)
    records[target.name] = dict(note=note, origin=origin, sha256=sha256(payload).hexdigest(),
                                captured_utc=datetime.now(timezone.utc).isoformat(timespec="seconds"))
    save_index(folder, records)
    return target


def save_assembly(part, **kwargs):
    """Pair a self-contained assembly with the print source at the same number."""
    if not kwargs.get("document_oobb_development", False):
        return None
    part = Path(part)
    view = kwargs.get("view", "assembled")
    if view not in ("assembled", "exploded"):
        raise ValueError(view)
    source = kwargs.get("source", part / ("assembly.scad" if view == "assembled" else "exploded.scad"))
    if not Path(source).exists():
        return None
    history = prepare_history(part)
    payload = Path(source).read_bytes()
    number = kwargs.get("revision") or max(versions(history))
    target = history / view / f"{view}_{number}.scad"
    if target.exists():
        if target.read_bytes().replace(b"\r\n",b"\n") == payload.replace(b"\r\n",b"\n"):
            return None
        if kwargs.get("revision"):
            raise FileExistsError(target)
        snapshot(part, document_oobb_development=True, force_revision=True,
                 note=kwargs.get("note") or "Changed the assembly with the same print layout.")
        number = max(versions(history))
        target = history / view / f"{view}_{number}.scad"
    index = json.loads((history/"development.json").read_bytes())
    entry = index[f"3dpr_{number}.scad"]
    with target.open("xb") as output:
        output.write(payload)
    entry["assembly" if view == "assembled" else "exploded"] = dict(origin=kwargs.get("origin","Generated"),
                             sha256=sha256(payload).hexdigest())
    save_index(history, index)
    return target


def save_views(part, **kwargs):
    """Start at most one new revision if either assembly view changes."""
    enabled = kwargs.get("document_oobb_development", False)
    note = kwargs.get("note") or "Updated the assembly views."
    if not enabled:
        return
    part = Path(part)
    history = prepare_history(part)
    sources = {"assembled": part / "assembly.scad", "exploded": part / "exploded.scad"}
    for path in sources.values():
        if not path.is_file() or not path.read_bytes().strip():
            raise FileNotFoundError(path)
    snapshot(part, document_oobb_development=True, note=note)
    number = max(versions(history))
    for view, source in sources.items():
        saved = history / view / f"{view}_{number}.scad"
        if saved.exists() and saved.read_text(encoding="utf-8") != source.read_text(encoding="utf-8"):
            snapshot(part, document_oobb_development=True, force_revision=True, note=note)
            number += 1
            break
    for view in sources:
        save_assembly(part, document_oobb_development=True, revision=number, view=view)


@contextmanager
def recording(folder, **kwargs):
    enabled = kwargs.get("document_oobb_development", False)
    note = kwargs.get("development_note") or "Updated the generated print layout."
    if enabled:
        snapshot(folder, document_oobb_development=True, note="Preserved the file before rebuilding.",
                 origin="Pre-build")
    yield
    if enabled:
        snapshot(folder, document_oobb_development=True, note=note)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("folder", type=Path)
    parser.add_argument("--record", action="store_true", help="Save a changed 3dpr.scad")
    parser.add_argument("--note", default="Recorded the current design.")
    args = parser.parse_args()
    print(snapshot(args.folder, document_oobb_development=args.record, note=args.note)
          or "No snapshot written.")

