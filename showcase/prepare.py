from pathlib import Path
import json
import sys
import yaml

dest = Path(__file__).resolve().parent
sys.path.insert(0, str(dest.parent))
from working_fancy_assembly import tube_height

source = dest.parent / "config/part_details/oobb_part_clamp_fancy_version_1/working.yaml"
data = yaml.safe_load(source.read_bytes())
diameter = data["display_tube"]
(dest/"tube.json").write_text(json.dumps(dict(diameter=diameter, centre=tube_height(data, diameter/2)))+"\n")
