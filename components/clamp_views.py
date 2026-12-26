"""Studio views using the shared OOBB catalogue lighting and material helpers."""
import json
from pathlib import Path
import sys
import bpy
from mathutils import Vector

sys.path.insert(0, str(Path(__file__).parent))
from render_catalogue import material, aim


def render(name, pieces, folder):
    bpy.ops.wm.read_factory_settings(use_empty=True)
    scene = bpy.context.scene
    scene.render.engine = "CYCLES"
    scene.cycles.samples = 16
    scene.cycles.use_denoising = True
    prefs = bpy.context.preferences.addons["cycles"].preferences
    try:
        prefs.compute_device_type = "OPTIX"
        prefs.get_devices()
        for device in prefs.devices:
            device.use = device.type == "OPTIX"
        if any(d.use for d in prefs.devices):
            scene.cycles.device = "GPU"
            scene.cycles.denoiser = "OPTIX"
    except (TypeError, RuntimeError):
        pass
    scene.render.resolution_x = 1280
    scene.render.resolution_y = 1000
    scene.render.resolution_percentage = 100
    scene.view_settings.view_transform = "AgX"
    scene.world = bpy.data.worlds.new("Studio")
    scene.world.use_nodes = True
    scene.world.node_tree.nodes["Background"].inputs[1].default_value = 0.6
    scene.world.node_tree.nodes["Background"].inputs[0].default_value = (0.8, 0.8, 0.8, 1)
    teal = material("Teal PLA", (0, 177, 183))
    black = material("Black PLA", (18, 18, 18))
    yellow = material("OOBB yellow PLA", (254, 198, 0))
    steel = material("Steel", (185, 193, 201), 0.29)
    steel.node_tree.nodes["Principled BSDF"].inputs["Metallic"].default_value = 0.88
    points = []
    for role, path in pieces.items():
        bpy.ops.wm.stl_import(filepath=path)
        part = bpy.context.object
        part.scale = (0.001,) * 3
        part.data.materials.append({"cover": black, "wheel": yellow, "cap": yellow, "steel": steel}.get(role, teal))
        bpy.context.view_layer.update()
        points.extend(part.matrix_world @ vertex.co for vertex in part.data.vertices)

    def midpoint(vertices):
        return Vector([(min(v[i] for v in vertices) + max(v[i] for v in vertices))/2 for i in range(3)])

    focus = midpoint(points)
    bpy.ops.mesh.primitive_plane_add(size=4, location=(0, 0, min(v.z for v in points) - 0.00005))
    bpy.context.object.data.materials.append(material("Warm white", (246, 244, 239), 0.8))
    for label, pos, energy, radius in [
        ("Key", (-2, -3, 5), 22, 4), ("Fill", (3, -1, 3), 12, 3), ("Rim", (0, 4, 4), 18, 3),
    ]:
        lamp = bpy.data.lights.new(label, "AREA")
        lamp.energy = energy * 0.085
        lamp.shape = "DISK"
        lamp.size = 0.1 * radius
        obj = bpy.data.objects.new(label, lamp)
        scene.collection.objects.link(obj)
        obj.location = focus + Vector(pos) * 0.1
        aim(obj, focus)
    data = bpy.data.cameras.new("Camera")
    data.type = "ORTHO"
    data.clip_start = 0.0001
    cam = bpy.data.objects.new("Camera", data)
    scene.collection.objects.link(cam)
    scene.camera = cam
    direction = {"assembled": (1.15, -1.45, 1.45), "retainer": (-0.9, -1.5, 1.15),
                 "drive": (1, -0.09, .22), "3dpr": (0.9, -0.9, 3.7)}[name]
    cam.location = focus + Vector(direction) * 0.15
    aim(cam, focus)
    bpy.context.view_layer.update()
    inverse = cam.matrix_world.inverted()
    projected = [inverse @ v for v in points]
    center = midpoint(projected)
    cam.location += cam.matrix_world.to_quaternion() @ Vector((center.x, center.y, 0))
    span = [max(v[i] for v in projected) - min(v[i] for v in projected) for i in (0, 1)]
    data.ortho_scale = max(span[0], 1.28 * span[1]) * 1.16
    scene.render.filepath = str(folder / (name + ".png"))
    bpy.ops.render.render(write_still=True)


config, output = sys.argv[-2:]
for view, meshes in json.loads(Path(config).read_text()).items():
    render(view, meshes, Path(output))

