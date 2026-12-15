"""Build a self-contained Blender timeline from the actual historical STL files."""
import bpy
import json
from math import sin, cos, radians
from mathutils import Vector
from pathlib import Path
import sys

history = Path(sys.argv[sys.argv.index("--") + 1])
source = history / "source_files"
style = json.loads((source / "style.json").read_bytes())
story = json.loads((source / "story.json").read_bytes()) if (source / "story.json").exists() else {}
records = json.loads((history / "development.json").read_bytes()) if (history / "development.json").exists() else {}
meshes = [history / "stl" / p.with_suffix(".stl").name for p in (history / "3dpr").glob("3dpr_*.scad")
          if p.stem[5:].isdigit()]
meshes.sort(key=lambda p: int(p.stem[5:]))
output = history / "png"
output.mkdir(exist_ok=True)
bpy.ops.wm.read_factory_settings(use_empty=True)
scene = bpy.context.scene
scene.render.engine = "CYCLES"
scene.render.use_persistent_data = True
scene.render.fps = style["fps"]
scene.render.resolution_x = style["width"] - 400
scene.render.resolution_y = style["height"] - 112
scene.render.resolution_percentage = 100
scene.render.image_settings.file_format = "PNG"
scene.render.image_settings.color_mode = "RGB"
scene.render.image_settings.compression = 15
scene.cycles.use_denoising = True
scene.cycles.samples = style["samples"]
scene.cycles.max_bounces = 3
scene.cycles.use_adaptive_sampling = False
try:
    prefs = bpy.context.preferences.addons["cycles"].preferences
    prefs.compute_device_type = "OPTIX"
    prefs.get_devices()
    for d in prefs.devices:
        d.use = d.type == "OPTIX"
    if any(d.use for d in prefs.devices):
        scene.cycles.device = "GPU"
        scene.cycles.denoiser = "OPTIX"
except (TypeError, RuntimeError):
    pass

def material(key):
    colour = bytes.fromhex(style[key][1:])
    mat = bpy.data.materials.new(key.title())
    mat.use_nodes = True
    shader = mat.node_tree.nodes["Principled BSDF"]
    rgb = tuple((c/255/12.92 if c < 11 else ((c/255+.055)/1.055)**2.4) for c in colour)
    shader.inputs["Base Color"].default_value = (*rgb, 1)
    shader.inputs["Roughness"].default_value = style["roughness"]
    mat.diffuse_color = (*rgb, 1)
    if key == "steel":
        shader.inputs["Metallic"].default_value = .86
    return mat

def aim(obj, target):
    obj.rotation_euler = (target - obj.location).to_track_quat("-Z", "Y").to_euler()

materials = {key: material(key) for key in ("primary","secondary","steel","background","yellow")}
scene.world = bpy.data.worlds.new("Warm studio")
scene.world.use_nodes = True
scene.world.node_tree.nodes["Background"].inputs[0].default_value = (.87,.87,.88,1)
scene.world.node_tree.nodes["Background"].inputs[1].default_value = .62
scene.view_settings.view_transform = "AgX"
bpy.ops.mesh.primitive_plane_add(size=6, location=(0,0,-.00008))
floor = bpy.context.object
floor.name = "Seamless floor"
floor.data.materials.append(materials["background"])
for name, direction, power, radius in style["lights"]:
    light = bpy.data.lights.new(name, "AREA")
    light.energy, light.shape, light.size = power,"DISK",radius
    obj = bpy.data.objects.new(name, light)
    scene.collection.objects.link(obj)
    obj.location = Vector(direction) * .1
    aim(obj, Vector((0,0,0)))
bpy.context.preferences.edit.keyframe_new_interpolation_type = "CONSTANT"
cam = bpy.data.objects.new("Studio camera", bpy.data.cameras.new("Orthographic"))
scene.collection.objects.link(cam)
scene.camera = cam
cam.data.type = "ORTHO"
cam.data.clip_start = .0001
shots = {}
frames = []
hold = style["frames_per_revision"]


def show(obj, start, end):
    for f, hide in ((0,True),(start,False),(end+1,True)):
        obj.hide_render = hide
        obj.hide_viewport = hide
        obj.keyframe_insert("hide_render",frame=f)
        obj.keyframe_insert("hide_viewport",frame=f)


def mesh_file(path, role, start, end):
    bpy.ops.wm.stl_import(filepath=str(path))
    obj = bpy.context.object
    obj.scale = (.001,) * 3
    obj.data.materials.append(materials[role])
    obj.data.set_sharp_from_angle(angle=radians(32))
    for face in obj.data.polygons:
        face.use_smooth = True
    show(obj,start,end)
    return obj


def camera(frame, center, span, azimuth, elevation):
    a,b = radians(azimuth),radians(elevation)
    cam.location = center + Vector((sin(a)*cos(b),-cos(a)*cos(b),sin(b))) * max(.4,span*3)
    aim(cam, center)
    cam.data.ortho_scale = span
    cam.keyframe_insert("location",frame=frame)
    cam.keyframe_insert("rotation_euler",frame=frame)
    cam.data.keyframe_insert("ortho_scale",frame=frame)


for i, path in enumerate(meshes):
    key = str(int(path.stem[5:]))
    start, end = 1 + i*hold, (i+1)*hold
    info = story.get("revisions",{}).get(key,{})
    record = records.get(path.stem+".scad",{})
    part = mesh_file(path, "primary", start, end)
    part.name = "Revision " + key
    if "split_y" in info:
        part.data.materials.append(materials["secondary"])
        for face in part.data.polygons:
            face.material_index = int(face.center.y < info["split_y"])
    if "yellow_y" in info:
        part.data.materials.append(materials["yellow"])
        for face in part.data.polygons:
            if face.center.y < info["yellow_y"]:
                face.material_index = 2
    corners = [Vector(v) for v in part.bound_box]
    center = sum(corners, Vector()) / 8
    part.location = Vector((-center.x,-center.y,0))*.001
    target = Vector((0,0,center.z))*.001
    span = story.get("span_mm",(corners[6]-corners[0]).length * 1.55) * .001
    az, el = info.get("camera", story.get("camera", [30,50]))
    span *= info.get("scale", 1)
    scene.timeline_markers.new(key + "  " + info.get("title","Revision"),frame=start)
    camera(start, target, span, az, el)
    shots[key] = dict(start=start,end=end,origin=record.get("origin","Generated"),
                      title=info.get("title",f"Revision {key}"),
                      text=info.get("text",record.get("note","")), number=key)
    frames.extend([start] * hold)

scene.frame_start,scene.frame_end = 1,len(frames)
scene.render.filepath = "//../png/3dpr_"
scene.frame_set(1)
for screen in bpy.data.screens:
    for area in screen.areas:
        if area.type == "VIEW_3D":
            area.spaces.active.region_3d.view_perspective = "CAMERA"
            area.spaces.active.shading.color_type = "MATERIAL"
if "--scene-only" not in sys.argv:
    import hashlib
    hashes = output / "layout_keys.json"
    keys = json.loads(hashes.read_bytes()) if hashes.exists() else {}
    base = (source / "scene.py").read_bytes() + (source / "style.json").read_bytes()
    for index, path in enumerate(meshes):
        frame = index * hold + 1
        target = output / (path.stem + ".png")
        settings = dict(shot=story.get("revisions",{}).get(path.stem[5:],{}),
                        camera=story.get("camera"),span=story.get("span_mm"))
        key = hashlib.sha256(base + path.read_bytes() + json.dumps(settings).encode()).hexdigest()
        if keys.get(path.stem) == key and target.is_file():
            continue
        scene.frame_set(frame)
        scene.render.filepath = str(target)
        bpy.ops.render.render(write_still=True)
        keys[path.stem] = key
        hashes.write_text(json.dumps(keys))
for helper in ("views.py","motion.py"):
    exec(compile((source/helper).read_bytes(), str(source/helper), "exec"), globals())
