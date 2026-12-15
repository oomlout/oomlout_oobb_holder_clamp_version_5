"""Keep project-specific stage notes and framing with the portable launcher."""
from pathlib import Path
import shutil


def main(folder, data, **kwargs):
    enabled = data.get("document_oobb_development", False)
    story = kwargs.get("story", Path(__file__).parent / "source_file/story.json")
    if not enabled:
        return
    source = folder / "history/source_files"
    source.mkdir(parents=True, exist_ok=True)
    shutil.copyfile(story, source / "story.json")
