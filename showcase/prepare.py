from pathlib import Path
import json
import yaml

dest = Path(__file__).resolve().parent
source = dest.parent / "config/part_details/oobb_part_clamp_fancy_version_1/working.yaml"
data = yaml.safe_load(source.read_bytes())
(dest/"tube.json").write_text(json.dumps(dict(diameter=data["display_tube"], apex=data["apex"]))+"\n")
