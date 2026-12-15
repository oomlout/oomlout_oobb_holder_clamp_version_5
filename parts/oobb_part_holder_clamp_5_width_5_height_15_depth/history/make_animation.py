"""Double-click to rebuild numbered STLs, the three Blender scenes and their movies."""
from pathlib import Path
import hashlib
import json
import os
import re
import shutil
import subprocess
import sys
import traceback
import time
from contextlib import contextmanager
from concurrent.futures import ThreadPoolExecutor

HERE = Path(__file__).resolve().parent
SOURCE = HERE / "source_files"


def program(name, env):
    path = os.environ.get(env) or shutil.which(name)
    if path:
        return path
    if name == "blender":
        candidates = sorted(Path("C:/Program Files/Blender Foundation").glob("Blender */blender.exe"))
        if candidates:
            return str(candidates[-1])
    if name == "ffmpeg":
        import imageio_ffmpeg
        return imageio_ffmpeg.get_ffmpeg_exe()
    raise FileNotFoundError(f"Install {name} on PATH or set {env}.")


@contextmanager
def single_writer():
    """Serialize make-all and double clicks on the same history."""
    with (SOURCE / "animation.lock").open("a+b") as handle:
        if os.name == "nt":
            import msvcrt
            handle.seek(0)
            while True:
                try:
                    msvcrt.locking(handle.fileno(), msvcrt.LK_NBLCK, 1)
                    break
                except PermissionError:
                    time.sleep(1)
        else:
            import fcntl
            fcntl.flock(handle.fileno(), fcntl.LOCK_EX)
        yield


def main():
    os.chdir(HERE)
    scads = sorted((p for p in (HERE / "3dpr").glob("3dpr_*.scad") if re.fullmatch(r"3dpr_[1-9][0-9]*", p.stem)),
                   key=lambda p: int(p.stem.split("_")[1]))
    scads.extend(sorted((p for p in (HERE / "assembled").glob("assembled_*.scad")
                         if p.stem.split("_")[-1].isdigit()), key=lambda p: int(p.stem.split("_")[-1])))
    scads.extend(sorted((p for p in (HERE / "exploded").glob("exploded_*.scad")
                         if p.stem.split("_")[-1].isdigit()), key=lambda p: int(p.stem.split("_")[-1])))
    if not any(p.parent.name == "3dpr" for p in scads):
        raise RuntimeError("No numbered 3dpr snapshots found")
    revisions = {p.stem.split("_")[-1] for p in scads if p.parent.name=="3dpr"}
    films = ["3dpr", "assembled", "exploded"]
    if "--view" in sys.argv:
        selected = sys.argv[sys.argv.index("--view")+1]
        if selected not in films+["mixed"]:
            raise ValueError("Use --view 3dpr, assembled, exploded or mixed")
        films = [selected]
    for view in list(films):
        present = {p.stem.split("_")[-1] for p in scads if p.parent.name==view}
        if view!="mixed" and not revisions.issubset(present):
            if present or "--view" in sys.argv:
                raise FileNotFoundError(f"Missing {view} revisions {sorted(revisions-present)}")
            films.remove(view)
    if "--encode-only" not in sys.argv:
        mesh_all(scads)
    if "--stls-only" in sys.argv:
        return
    with ThreadPoolExecutor(max_workers=1) as encoder:
        futures = []
        for film in films:
            if "--build" in sys.argv and "--force" not in sys.argv:
                from source_files.encode import complete
                if complete(HERE,film):
                    print("Verified",film,flush=True)
                    continue
            if "--encode-only" not in sys.argv:
                build_scene(film)
            if not any(flag in sys.argv for flag in ("--scene-only","--photos-only","--preview")):
                futures.append(encoder.submit(write_movie,film))
        for job in futures:
            job.result()


def write_movie(film):
    from source_files.encode import encode
    movie = encode(HERE, program("ffmpeg", "FFMPEG_EXE"), film)
    print("Ready",movie,flush=True)


def mesh_all(scads):
    stls = HERE / "stl"
    stls.mkdir(exist_ok=True)
    openscad = program("openscad", "OPENSCAD_EXE")
    cache = stls / "hashes.json"
    hashes = json.loads(cache.read_bytes()) if cache.exists() else {}
    for path in scads:
        digest = hashlib.sha256(path.read_bytes()).hexdigest()
        target = stls / path.with_suffix(".stl").name
        if target.exists() and hashes.get(path.name) == [digest, hashlib.sha256(target.read_bytes()).hexdigest()] and "--force" not in sys.argv:
            continue
        print("Meshing", path.name, flush=True)
        temp = target.with_suffix(".new.stl")
        subprocess.run([openscad, "--export-format", "binstl", "-o", str(temp), str(path)], check=True)
        if temp.stat().st_size <= 84:
            raise ValueError(f"Empty mesh from {path}")
        temp.replace(target)
        hashes[path.name] = [digest, hashlib.sha256(target.read_bytes()).hexdigest()]
        cache.write_text(json.dumps(hashes, indent=2) + "\n")


def build_scene(film):
    from source_files.mat_art import prepare
    prepare(film)
    blender = program("blender", "BLENDER_EXE")
    command = [blender, "--background", "--factory-startup", "--python-exit-code", "1",
               "--python", str(SOURCE / "scene.py"),
               "--python", str(SOURCE / "turntable.py"), "--", str(HERE),"--view",film]
    for flag in ("--scene-only","--photos-only","--preview","--force"):
        if flag in sys.argv:
            command.append(flag)
    print("Building",film,"in Blender",flush=True)
    with (SOURCE / "blender.log").open("w") as log:
        subprocess.run(command, check=True, stdout=log, stderr=subprocess.STDOUT)


if __name__ == "__main__":
    try:
        with single_writer():
            main()
            (HERE / "animation_error.log").unlink(missing_ok=True)
    except Exception:
        detail = traceback.format_exc()
        (HERE / "animation_error.log").write_text(detail, encoding="utf-8")
        print(detail)
        if sys.platform == "win32" and len(sys.argv) == 1:
            import ctypes
            ctypes.windll.user32.MessageBoxW(0, "See animation_error.log and source_files/blender.log", "OOBB development", 16)
        sys.exit(1)

