"""Finish the continuous studio shot with a fitted zoom and one rigid revolution."""
import bpy
import hashlib
import json
from math import pi
import numpy as np
from pathlib import Path
import sys
import time

args = sys.argv[sys.argv.index("--")+1:]
history = Path(args[0])
source = history / "source_files"
film = args[args.index("--view")+1]
suffix = "" if film=="mixed" else "_" + film
scene = bpy.context.scene
camera = scene.camera
style = json.loads((source / "style.json").read_bytes())
timeline_path = source/f"timeline{suffix}.json"
timeline = json.loads(timeline_path.read_bytes())
directory = source/"frames"/film
directory.mkdir(exist_ok=True, parents=True)


def smooth(t):
    return t*t*(3-2*t)


def rotation(t):
    # Slow the first and last half-second, with constant speed in between.
    ramp = .09
    if t < ramp:
        return t*t/(2*ramp*(1-ramp))
    if t > 1-ramp:
        return 1-rotation(1-t)
    return (t-ramp/2)/(1-ramp)


def framing(obj):
    # Bound the actual model over a complete turn in camera space.
    width = scene.render.resolution_x
    height = scene.render.resolution_y
    coords = np.empty(len(obj.data.vertices)*3,dtype=np.float32)
    obj.data.vertices.foreach_get("co",coords)
    points = coords.reshape(-1,3)*np.array(obj.scale)
    x,y,z = points.T
    inverse = np.array(camera.matrix_world.inverted())
    origin = inverse[:3,:3] @ np.array(obj.location) + inverse[:3,3]
    focal = camera.data.lens*width/camera.data.sensor_width
    # Every vertex traverses its own circle. With an untilted horizon the
    # vertical extrema lie at the nearest and farthest points of each circle.
    radius = np.hypot(x,y)
    # Horizontal travel along the viewing direction, including camera yaw.
    pitch_sin = np.linalg.norm(inverse[1,:2])
    pitch_cos = np.linalg.norm(inverse[2,:2])
    low,high = float("inf"),float("-inf")
    for distance in (-radius,radius):
        v = origin[1]+pitch_sin*distance+inverse[1,2]*z
        depth = -(origin[2]-pitch_cos*distance+inverse[2,2]*z)
        projected = -focal*v/depth
        low = min(low,float(projected.min()))
        high = max(high,float(projected.max()))
    # Once the notes have gone, use the whole frame for the rotating part.
    safe = .86*height/(high-low)
    safe = min(safe,.445*width/float((focal*radius/depth.min()).max()))
    scale = min(style.get("maximum_zoom",4.5),safe)
    shift = -(low+high)*.5*scale/width
    return camera.data.lens*scale,shift


def animate():
    fps = style["fps"]
    number = next(reversed(timeline["shots"]))
    last = timeline["shots"][number]
    old_end = len(timeline["frames"])
    front = timeline["frames"][-1]
    scene.frame_set(front)
    obj = next(o for o in scene.objects if o.type=="MESH" and o.name.startswith(number+"  "))
    for field in ("hide_render","hide_viewport"):
        obj.keyframe_delete(data_path=field,frame=old_end+1)
        setattr(obj,field,False)
    start = front+round(.25*fps)
    zoom_end = start+fps
    turn = zoom_end+round(.25*fps)
    finish = turn+round(style.get("turn_seconds",6)*fps)
    end = finish+fps
    scene.frame_end = end
    scene.timeline_markers.new("Close-up",frame=start)
    scene.timeline_markers.new("Full turn",frame=turn)
    data = camera.data
    lens,shift = data.lens,data.shift_y
    zoom,offset = framing(obj)
    print("Final zoom",film,zoom/lens,flush=True)
    bpy.context.preferences.edit.keyframe_new_interpolation_type = "LINEAR"
    for f in range(start,zoom_end+1):
        t = smooth((f-start)/(zoom_end-start))
        data.lens = lens+(zoom-lens)*t
        data.shift_y = shift+(offset-shift)*t
        data.dof.aperture_fstop = 14+22*t
        for field in ("lens","shift_y","dof.aperture_fstop"):
            data.keyframe_insert(data_path=field,frame=f)
    angle = obj.rotation_euler.z
    for f in range(turn,finish+1):
        obj.rotation_euler.z = angle+2*pi*rotation((f-turn)/(finish-turn))
        obj.keyframe_insert("rotation_euler",index=2,frame=f)
    scene.frame_set(end)
    assert not obj.hide_render
    assert abs(obj.rotation_euler.z-angle-2*pi)<1e-5
    timeline["frames"] = timeline["frames"][:front] + [front]*(start-front)
    timeline["frames"].extend(range(start+1,zoom_end+1))
    timeline["frames"].extend([zoom_end]*(turn-zoom_end))
    timeline["frames"].extend(range(turn+1,finish+1))
    timeline["frames"].extend([finish]*fps)
    timeline["closeup"] = dict(exit_start=front-style["transition_frames"],exit_end=front,start=start,zoom_end=zoom_end,turn=turn,finish=finish,zoom=zoom/lens,degrees=360)
    last["end"] = end
    scene.frame_set(1)
    scene.render.filepath = "//frames/"+film+"/"
    bpy.context.preferences.filepaths.save_version = 0
    # Publish once after both the slides and turn have been keyed. Windows
    # thumbnail readers can briefly hold a newly written file open.
    target = source/f"development{suffix}.blend"
    pending = source/f"development{suffix}.new.blend"
    bpy.ops.wm.save_as_mainfile(filepath=str(pending),compress=True,copy=True)
    for attempt in range(21):
        try:
            pending.replace(target)
            break
        except PermissionError:
            if attempt == 20:
                raise
            time.sleep(.5)
    timeline_path.write_text(json.dumps(timeline,indent=2),encoding="utf-8")
    if "--scene-only" in args or "--photos-only" in args:
        return
    cache = directory/"keys.json"
    keys = json.loads(cache.read_bytes()) if cache.exists() else {}
    key = hashlib.sha256(Path(__file__).read_bytes()+keys.get(str(front),"").encode()).hexdigest()
    needed = range(start+1,finish+1)
    if "--preview" in args:
        needed = [zoom_end,turn+fps,turn+2*fps,turn+3*fps,turn+4*fps,turn+5*fps,finish]
    for frame in needed:
        path = directory/f"{frame:05}.png"
        if path.is_file() and keys.get(str(frame))==key and "--force" not in args:
            continue
        scene.frame_set(frame)
        scene.render.filepath = str(path)
        bpy.ops.render.render(write_still=True)
        keys[str(frame)] = key
        cache.write_text(json.dumps(keys))


animate()

