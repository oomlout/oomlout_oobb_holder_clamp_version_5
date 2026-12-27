"""Publish the complete size after the production print geometry exists."""
from pathlib import Path
import shutil

from working_3mf import ROOT, records


def navigation(folder, data):
    leaf = ROOT / "navigation_oobb"
    for level in range(1, 16):
        segment = data.get(f"taxonomy_{level}")
        if segment:
            leaf /= segment
    leaf.mkdir(parents=True, exist_ok=True)
    target = leaf / "3dpr.stl"
    source = folder / "3dpr.stl"
    shutil.copyfile(source, target)
    if source.read_bytes() != target.read_bytes():
        raise ValueError(f"Navigation STL does not match {source}")
    (leaf / "oomp_id.txt").write_text(folder.name + "\n", encoding="utf-8")
    import os
    link = Path(os.path.relpath(folder, leaf)).as_posix()
    (leaf / "README.md").write_text(
        f"# OOBB adjustable clamp\n\n[Print layout](3dpr.stl) · [All files and assembly]({link}/README.md)\n",
        encoding="utf-8",
    )


def main(**kwargs):
    make_movie = kwargs.get("make_movie", True)
    generate_stl = kwargs.get("generate_stl", True)
    slice_profiles = kwargs.get("slice_profiles", True)
    if not generate_stl:
        return

    import working_3mf
    import working_assembly
    import working_render
    import working_readme
    import working_phone_scene
    import working_book
    import working_history
    import subprocess
    import sys

    for folder, data in records(**kwargs):
        if data["oobb_type"]=="clamp_fancy":
            import working_fancy_checks
            import working_fancy_views
            working_fancy_views.main(folder,data)
            working_fancy_checks.main(folder,data)
        else:
            working_assembly.main(folder, data)
        navigation(folder, data)
    kwargs["slice_profiles"] = slice_profiles
    working_3mf.main(**kwargs)
    for folder, data in records(**kwargs):
        if data["oobb_type"]!="clamp_fancy":
            working_render.main(folder, data)
        if data["oobb_type"]=="clamp" and (data["width"], data["height"]) == (7,7):
            working_phone_scene.main(folder, data)
        working_book.main(folder, data)
        if data.get("document_oobb_development", False):
            working_history.main(folder, data)
            if make_movie:
                subprocess.run([sys.executable, str(folder / "history/make_animation.py"), "--build"],
                               check=True)
    working_readme.main(**kwargs)
    import working_release
    working_release.main(**kwargs)


if __name__ == "__main__":
    main()
