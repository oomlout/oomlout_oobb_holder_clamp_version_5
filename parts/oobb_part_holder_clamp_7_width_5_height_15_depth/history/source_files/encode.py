"""Composite the lower-third captions over a single continuous Blender shot."""
import json
import os
import hashlib
from pathlib import Path
import subprocess

from PIL import Image, ImageDraw, ImageFont


def font(size, bold=False):
    for name in (("segoeuib.ttf", "DejaVuSans-Bold.ttf", "Arial Bold.ttf") if bold else
                 ("segoeui.ttf", "DejaVuSans.ttf", "Arial.ttf")):
        try:
            return ImageFont.truetype(name, size)
        except OSError:
            pass
    return ImageFont.load_default(size=size)


def smooth(t):
    t = min(1,max(0,t))
    return t*t*(3-2*t)


def counter(number, count, style):
    """Keep the slash and total anchored even across a change in digit count."""
    w,h = style["width"],style["height"]
    layer = Image.new("RGBA",(round(.12*w),round(.2*h)))
    draw = ImageDraw.Draw(layer)
    face = font(round(.042*h),True)
    slash = round(.06*w)
    baseline = layer.height-round(.026*h)
    draw.text((slash,baseline),str(number),font=face,anchor="rs",fill=style.get("desk_ink","#071C20"))
    draw.text((slash,baseline),f"/{count}",font=face,anchor="ls",fill=style.get("desk_ink","#071C20"))
    return layer


def caption(shot, style):
    w,h = style["width"],style["height"]
    # Slide off the actual screen edges, above the fixed counter baseline.
    layer = Image.new("RGBA",(w,round(.2*h)))
    draw = ImageDraw.Draw(layer)
    limit = round(.78*w)
    for size in range(round(.047*h),11,-1):
        title = font(size,True)
        if draw.textlength(shot["title"],font=title) <= limit:
            break
    note = shot["text"].strip()
    for size in range(max(16,round(.037*h)),12,-1):
        body = font(size)
        if draw.textlength(note,font=body) <= limit:
            break
    draw.text((layer.width//2,layer.height-round(.126*h)),shot["title"],
              font=title,anchor="ms",fill=style.get("desk_ink","#071C20"))
    if draw.textlength(note,font=body) > limit:
        import textwrap
        lines = textwrap.wrap(note, width=max(10,int(len(note)*.94*limit/draw.textlength(note,font=body))))
        note = "\n".join(lines)
    draw.multiline_text((layer.width//2,layer.height-round(.087*h)),note,
                        font=body,anchor="mm",align="center",fill=style.get("desk_ink","#071C20"))
    return layer


def lower_third(layers, counters, index, progress, exit_progress=0):
    """Slide the copy with the models. Change the number once as they cross."""
    layer = layers[index]
    w,h = layer.size
    strip = Image.new("RGBA",(w,h))
    if index+1 < len(layers) and progress > 0:
        shift = round(w*smooth(progress))
        moving = Image.new("RGBA",(w,h))
        moving.paste(layer,(-shift,0))
        moving.paste(layers[index+1],(w-shift,0))
        layer = moving
        if progress >= .5:
            index += 1
    strip.paste(layer,(0,0))
    strip.alpha_composite(counters[index])
    if exit_progress > 0:
        outgoing = Image.new("RGBA",(w,h))
        outgoing.paste(strip,(-round(w*smooth(exit_progress)),0))
        return outgoing
    return strip


def fingerprint(history, film):
    source = history / "source_files"
    key = hashlib.sha256(film.encode())
    files = sorted(source.glob("*.py"))
    files.extend([source / "workbench.json", source / "oomlout.svg", source / "style.json", source / "story.json", history / "development.json",
                  history / "stl/hashes.json", history / "make_animation.py"])
    for file in files:
        if file.exists():
            key.update(file.read_bytes())
    for view in ("3dpr","assembled","exploded"):
        for path in sorted((history / view).glob("*.scad")):
            key.update(path.name.encode())
            key.update(path.read_bytes())
    return key.hexdigest()


def complete(history,film):
    """An unchanged make-all can reuse complete local footage."""
    source = history / "source_files"
    suffix = "" if film == "mixed" else "_" + film
    cache = source/"frames"/film/"render.json"
    if not cache.exists():
        return False
    for extension in ("png","svg","json"):
        if not (source / f"mat_{film}.{extension}").exists():
            return False
    saved = json.loads(cache.read_bytes())
    if saved["inputs"] != fingerprint(history,film):
        return False
    for view in ("3dpr","assembled","exploded"):
        for path in (history / view).glob("*.scad"):
            if not (history/"png"/path.with_suffix(".png").name).exists():
                return False
    for file in (source/f"development{suffix}.blend",source/f"timeline{suffix}.json",
                 history/f"development{suffix}.mp4"):
        if not file.is_file() or hashlib.sha256(file.read_bytes()).hexdigest()!=saved.get(file.name):
            return False
    return True


def encode(history, ffmpeg, film="mixed"):
    suffix = "" if film=="mixed" else "_" + film
    source = history / "source_files"
    style = json.loads((source/"style.json").read_bytes())
    timeline = json.loads((source/f"timeline{suffix}.json").read_bytes())
    shots = list(timeline["shots"].values())
    # Let a caption edit take effect without regenerating the Blender meshes.
    if (source / "story.json").exists():
        revisions = json.loads((source/"story.json").read_bytes()).get("revisions",{})
        for shot in shots:
            note = revisions.get(shot["number"],{})
            for field in ("title","text"):
                if field in note:
                    shot[field] = note[field]
    frames = timeline["frames"]
    closeup = timeline["closeup"]
    exit_end = closeup.get("exit_end", closeup["start"])
    exit_start = closeup.get("exit_start",exit_end-style["transition_frames"])
    w,h = style["width"],style["height"]
    transition = style["transition_frames"]
    hold = style["frames_per_revision"]
    layers = [caption(shot,style) for shot in shots]
    counters = [counter(shot["number"],len(shots),style) for shot in shots]
    tmp = history / f"development{suffix}.new.mp4"
    cmd = [ffmpeg,"-loglevel","error","-y","-f","rawvideo","-pix_fmt","rgb24","-s",f"{w}x{h}",
           "-framerate",str(style["fps"]),"-i","-","-an","-c:v","libx264","-crf","15",
           "-preset","veryfast","-pix_fmt","yuv420p","-movflags","+faststart",str(tmp)]
    last = None
    with subprocess.Popen(cmd,stdin=subprocess.PIPE) as process:
        for i,frame in enumerate(frames):
            leaving = min(1,max(0,(i+1-exit_start)/(exit_end-exit_start)))
            if (frame,leaving) != last:
                index = min(i//hold,len(shots)-1)
                t = (i+1-(index+1)*hold+transition)/transition
                layer = lower_third(layers,counters,index,t,leaving)
                with Image.open(source/"frames"/film/f"{frame:05}.png") as rendered:
                    image = rendered.convert("RGB")
                    image.paste(layer,(0,h-layer.height),layer)
                    packet = image.tobytes()
                last = frame,leaving
            process.stdin.write(packet)
        process.stdin.close()
        if process.wait():
            raise RuntimeError("FFmpeg failed")
    target = history / f"development{suffix}.mp4"
    try:
        os.replace(tmp,target)
    except PermissionError:
        # Windows players can hold an open file exclusively.
        target = history / f"development{suffix}_latest.mp4"
        os.replace(tmp,target)
    if target.name == f"development{suffix}.mp4":
        saved = {"inputs":fingerprint(history,film)}
        for file in (source/f"development{suffix}.blend",source/f"timeline{suffix}.json",target):
            saved[file.name] = hashlib.sha256(file.read_bytes()).hexdigest()
        (source/"frames"/film/"render.json").write_text(json.dumps(saved,indent=2))
    return target
