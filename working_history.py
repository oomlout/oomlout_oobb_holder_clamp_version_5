"""Keep project-specific stage notes and framing with the portable launcher."""
from pathlib import Path
import shutil


def main(folder, data, **kwargs):
    enabled = data.get("document_oobb_development", False)
    assets = Path(__file__).parent / "source_file"
    name = "story.json" if data["width"] == 5 else f'story_{data["width"]}x{data["height"]}.json'
    story = kwargs.get("story", assets/name)
    if not enabled:
        return
    source = folder / "history/source_files"
    source.mkdir(parents=True, exist_ok=True)
    shutil.copyfile(story, source / "story.json")
