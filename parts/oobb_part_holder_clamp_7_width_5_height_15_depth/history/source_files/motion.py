"""One fixed perspective camera. The models move on the studio floor."""
from math import pi
import hashlib

film = sys.argv[sys.argv.index("--view")+1] if "--view" in sys.argv else "mixed"
bench = json.loads((source/"workbench.json").read_bytes())
yaw = radians(bench.get("camera_yaw_degrees", -12))
suffix = "" if film == "mixed" else "_" + film


exec(compile((source/"workbench.py").read_bytes(),str(source/"workbench.py"),"exec"),globals())


def stage():
    for obj in list(scene.objects):
        if obj.type == "MESH" and obj != floor:
            bpy.data.objects.remove(obj, do_unlink=True)
    for mesh in list(bpy.data.meshes):
        if not mesh.users:
            bpy.data.meshes.remove(mesh)
    cam.animation_data_clear()
    cam.data.animation_data_clear()
    floor.animation_data_clear()
    build_desk(scene,floor,source,film)
    # Preserve the catalogue and print colours. Only the pencil is yellow on the desk.
    materials["yellow"] = materials[bench.get("model_accent","primary")]
    scene.view_settings.look = "AgX - Medium High Contrast"
    scene.render.resolution_x = style["width"]
    scene.render.resolution_y = style["height"]
    scene.cycles.samples = style["samples"]
    cam.data.type = "PERSP"
    tilt = radians(bench["camera_elevation_degrees"])
    cam.data.lens = bench["lens_mm"]
    width,height = style["width"],style["height"]
    focal = width*cam.data.lens/cam.data.sensor_width
    front = bench["front_mm"][film]*.001
    back = .420 - front + .073
    # Fit the desk and pencil vertically. Let the near corner extend past the
    # side of the frame. Moving the camera back reduces perspective distortion.
    near,far = .35,3.0
    for _ in range(30):
        distance = (near+far)/2
        den = distance*cos(yaw)-front*cos(tilt)
        slope = abs(sin(tilt)*sin(yaw)*distance/den)
        lift = front*sin(tilt)/den
        top = (back*sin(tilt)+.011*cos(tilt))/(distance+back*cos(tilt)-.011*sin(tilt))
        bottom = .826*height - .5*width*slope
        if bottom - focal*(lift+top) < .028*height:
            near = distance
        else:
            far = distance
    cam.data.shift_y = (bottom - focal*lift - height*.5)/width
    cam.location = Vector((distance*cos(tilt)*sin(yaw),-distance*cos(tilt)*cos(yaw),distance*sin(tilt)))
    aim(cam,Vector((0,0,0)))
    cam.data.dof.focus_distance = distance
    cam.data.clip_end = 200
    cam.data.dof.use_dof = True
    cam.data.dof.aperture_fstop = 14
    scene.render.filepath = "//frames/" + film + "/"
    bpy.context.preferences.edit.keyframe_new_interpolation_type = "LINEAR"


def pose(number):
    shot = story.get("revisions",{}).get(number,{})
    choices = (shot.get("view","assembled"), "assembled", "3dpr") if film=="mixed" else (film,)
    for view in choices:
        file = f"{view}_{number}"
        if (history / view / (file+".scad")).exists():
            return view, history/"stl"/(file+".stl")
    raise FileNotFoundError(number)


def put_model(number,view,path):
    bpy.ops.wm.stl_import(filepath=str(path))
    obj = bpy.context.object
    obj.name = f"{number}  {shots[number]['title']}  |  {view}"
    info = story.get("revisions",{}).get(number,{})
    if view=="3dpr":
        for key in ("primary","secondary","yellow"):
            obj.data.materials.append(materials[key])
        obj.data.set_sharp_from_angle(angle=radians(32))
        for face in obj.data.polygons:
            face.use_smooth = True
            y = face.center.y
            if y < info.get("yellow_y",-1e9):
                face.material_index = 2
            elif y < info.get("split_y",-1e9):
                face.material_index = 1
    else:
        assign_materials(obj,view,number)
    corners = [Vector(v) for v in obj.bound_box]
    center = sum(corners,Vector())/8
    center.z = min(v.z for v in corners)
    from mathutils import Matrix
    obj.data.transform(Matrix.Translation(-center))
    # One STL millimetre equals one ruler millimetre throughout each film.
    size = .001/scene.unit_settings.scale_length
    obj.scale = (size,)*3
    obj.rotation_euler.z = radians(24)
    return obj


def ease(t):
    return t*t*(3-2*t)


def position(slot, progress):
    # Slide in a shallow arc so the incoming and outgoing jaws clear each other.
    angle = progress*pi/2
    if slot == 0:
        return (-.165*sin(angle),.116*(1-cos(angle)),0)
    if slot == 1:
        return (.165*cos(angle),.145*(1-sin(angle)),0)
    if slot < 0:
        return (-.165-.455*progress,.116,0)
    return (.165+.455*(1-progress),.145,0)


def build_motion():
    stage()
    transition = style.get("transition_frames",22)
    count = len(shots)
    total = count*hold + style["final_hold_frames"]
    base = hashlib.sha256()
    for name in ("scene.py","motion.py","views.py","style.json","workbench.json","workbench.py","mat_art.py","oomlout.svg",f"mat_{film}.json"):
        base.update((source/name).read_bytes())
    # Text edits affect only the caption overlay.
    poses = {key: {name:value for name,value in info.items() if name not in ("title","text")}
             for key,info in story.get("revisions",{}).items()}
    base.update(json.dumps([film,poses,story.get("clamp")],sort_keys=True).encode())
    for index,number in enumerate(shots):
        view,path = pose(number)
        base.update(path.read_bytes())
        obj = put_model(number,view,path)
        first = max(1,(index-1)*hold-transition+1)
        last = min(total,(index+2)*hold)
        if index == count-1:
            last = total
        if index == count-2:
            last = count*hold+transition
        show(obj,first,last)
        def locate(f,xyz):
            # Keep slide paths in camera coordinates.
            x, y, z = xyz
            obj.location = (x*cos(yaw)-y*sin(yaw),x*sin(yaw)+y*cos(yaw),z)
            obj.keyframe_insert("location",frame=f)
        for current in range(max(0,index-2),min(index+2,count-1)):
            slot = index-current
            boundary = (current+1)*hold
            for step in range(transition+1):
                t = ease(step/transition)
                locate(boundary-transition+step,position(slot,t))
        if count == 1:
            locate(1,(0,0,0))
        if index in (count-1,count-2):
            for step in range(transition+1):
                t = ease(step/transition)
                point = (0,0,0) if index==count-1 else position(-1,t)
                locate(count*hold+step,point)
        shots[number]["view"] = view
    frames.clear()
    for i in range(count):
        start = i*hold+1
        for offset in range(hold):
            frame = start+offset
            moving = i<count-1 and offset >= hold-transition
            frames.append(frame if moving else start)
    for offset in range(1,style["final_hold_frames"]+1):
        frames.append(count*hold+min(offset,transition))
    shots[next(reversed(shots))]["end"] = total
    scene.frame_start,scene.frame_end = 1,total
    scene.frame_set(1)
    return base.hexdigest()


def render_motion(key):
    directory = source/"frames"/film
    directory.mkdir(parents=True,exist_ok=True)
    cache = directory/"keys.json"
    keys = json.loads(cache.read_bytes()) if cache.exists() else {}
    needed = sorted(set(frames))
    if "--preview" in sys.argv:
        count = len(shots)
        needed = sorted({1, (count//2)*hold+1, (count-1)*hold+1, frames[-1],
                         max(1,(count-1)*hold-style["transition_frames"]//2)})
    for frame in needed:
        target = directory/f"{frame:05}.png"
        if keys.get(str(frame))==key and target.exists() and "--force" not in sys.argv:
            continue
        scene.frame_set(frame)
        scene.render.filepath = str(target)
        bpy.ops.render.render(write_still=True)
        keys[str(frame)] = key
        cache.write_text(json.dumps(keys))


motion_key = build_motion()
(source/f"timeline{suffix}.json").write_text(json.dumps(dict(shots=shots,frames=frames),indent=2),encoding="utf-8")
if not any(flag in sys.argv for flag in ("--scene-only","--photos-only")):
    render_motion(motion_key)
