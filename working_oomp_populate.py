"""Read project_base definitions and expand one printable inventory per design."""
from pathlib import Path

import working_cad
from oomp_populate_helper import build_oomp_id, write_extras
from part_details import definition_id, load_definitions, legacy_parts

ROOT = Path(__file__).resolve().parent


def prepare(source, **kwargs):
    overrides = source.get("oobb_details", {})
    data = {**source, **overrides}
    if not data.get("oobb_type") or "pieces" not in data:
        return source
    ddict_prints = []
    for piece in data["pieces"]:
        if piece["quantity"] != 1:
            raise ValueError("Declare each physical print with its own stable index")
        ddict_prints.append({
            "index": piece["index"],
            "role": piece["role"],
            "name": piece["label"],
            "slot": piece["slot"],
            "plate": 1,
        })
    return {**source, "printed_pieces": ddict_prints}


def clamp_options(**kwargs):
    sizes = kwargs.get("sizes")
    widths = kwargs.get("widths", (kwargs["width"],) if "width" in kwargs else None)
    height = kwargs.get("height")
    root = Path(kwargs.get("root", ROOT))
    sources = load_definitions(root)
    ddict_parts = []
    for source in sorted(sources, key=lambda s:s.get("plate",999)):
        if not source.get("pieces"):
            continue
        w,h = source["width"],source["height"]
        if sizes is not None and (w,h) not in sizes:
            continue
        if widths is not None and w not in widths or height is not None and h != height:
            continue
        ddict_parts.append(prepare(source))
    return ddict_parts


def main(**kwargs):
    root = Path(kwargs.get("root", ROOT))
    sources = load_definitions(root)
    if root != Path.cwd() and Path("working_manual.yaml").exists():
        sources.extend(legacy_parts(Path.cwd()))
    ddict_parts = []
    for source in sorted(sources,key=lambda s:s.get("plate",999)):
        part = prepare(source)
        details = part.get("oobb_details", {})
        if part.get("oobb_type") or details.get("oobb_type"):
            fields = {key:value for key,value in part.items() if key!="oobb_details"}
            details = {"run_scad":True,"run_solidcraft":False,**fields,**details}
            working_cad.validate(details)
            part["oobb_details"] = details
        ddict_parts.append(part)
    import working_oomp_populate_extra_detail
    working_oomp_populate_extra_detail.main(extras=ddict_parts)
    write_extras(ddict_parts)


if __name__ == "__main__":
    main()
