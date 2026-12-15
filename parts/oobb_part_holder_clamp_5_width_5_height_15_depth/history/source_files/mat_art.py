"""Editable metric artwork for the Blender workbench, with the Oomlout vector mark."""
import hashlib
import json
from pathlib import Path
import xml.etree.ElementTree as ET

HERE = Path(__file__).resolve().parent


def draw_mat(**kwargs):
    factor = kwargs.get("factor", 1)
    width, height = 594, 420
    # Landscape A2, in millimetres. The near margin stays clear for the film captions.
    left, top = 22, 18
    right, bottom = left + 550, top + 300
    art = [f'<svg xmlns="http://www.w3.org/2000/svg" width="{width}mm" height="{height}mm" viewBox="0 0 {width} {height}">',
           '<rect width="100%" height="100%" fill="#fff"/>',
           '<g stroke="#000" fill="none">']

    def rule(x, y, dx, dy, major):
        weight, opacity = (.48, .9) if major else (.24, .48)
        art.append(f'<path d="M{x} {y} l{dx} {dy}" stroke-width="{weight}" stroke-opacity="{opacity}"/>')

    for x in range(left, right+1, 10):
        rule(x, top, 0, bottom-top, (x-left)%50 == 0)
    for y in range(top, bottom+1, 10):
        rule(left, y, right-left, 0, (bottom-y)%50 == 0)
    art.append('</g><g fill="#000" font-family="Arial, DejaVu Sans, sans-serif" font-weight="700" font-size="5" text-anchor="middle">')
    for cm in range(5, 56, 5):
        art.append(f'<text x="{left+cm*10}" y="{bottom+7}">{cm}</text>')
    for cm in range(5, 31, 5):
        art.append(f'<text x="{left-7}" y="{bottom-cm*10+1.8}">{cm}</text>')
    # Use only the unlettered outline and two openings, with a white quiet zone.
    logo = ET.parse(HERE/"oomlout.svg").find(".//{*}path").get("d")
    art.append('<rect x="185" y="280" width="46" height="26" fill="#fff"/>')
    art.append(f'<path transform="translate(190.5 283) scale(2)" d="{logo}" fill-rule="evenodd"/>')
    art.append('</g></svg>')
    center_y = bottom - height/2 - 40*factor
    return "".join(art), dict(width=width, height=height, center_y=center_y, factor=factor)


def prepare(film):
    settings = json.loads((HERE/"workbench.json").read_bytes())
    factor = settings["scales"].get(film,1)
    svg,geometry = draw_mat(factor=factor)
    name = "mat_"+film
    path = HERE/(name+".png")
    manifest = HERE/(name+".json")
    digest = hashlib.sha256(svg.encode()).hexdigest()
    record = dict(geometry, sha256=digest)
    artwork = HERE/(name+".svg")
    if path.exists() and artwork.exists() and manifest.exists():
        if json.loads(manifest.read_bytes()) == record and artwork.read_text(encoding="utf-8") == svg:
            return
    import resvg_py
    # Keep physical units for the vector file. The texture converter expects pixels.
    texture = svg.replace('mm"', '"')
    pixels = resvg_py.svg_to_bytes(svg_string=texture,width=3584)
    artwork.write_text(svg,encoding="utf-8")
    path.write_bytes(pixels)
    manifest.write_text(json.dumps(record,indent=2),encoding="utf-8")
