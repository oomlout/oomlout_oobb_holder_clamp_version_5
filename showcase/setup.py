import json
"""Set both production assemblies on the same workbench, in millimetres."""
from mathutils import Matrix


def arrange(**kwargs):
    kwargs.setdefault("span", 419)
    phone = "oobb_part_holder_clamp_7_width_7_height_15_depth"
    fancy = "oobb_part_clamp_fancy_version_1"

    def assembly(ident, file, offset, angle):
        model = ROOT / "parts" / ident / file
        with bpy.data.libraries.load(str(model), link=False) as (source, target):
            target.scenes = [source.scenes[0]]
        imported = target.scenes[0]
        bpy.context.window.scene = imported
        bpy.context.view_layer.update()
        objects = [(part, part.matrix_world.copy()) for part in imported.objects]
        bpy.context.window.scene = scene
        collection = bpy.data.collections.new(ident)
        scene.collection.children.link(collection)
        pose = Matrix.Translation(offset) @ Matrix.Rotation(math.radians(angle), 4, "Z")
        for part, transform in objects:
            if part.type != "MESH" or part.hide_render or part.name.startswith("Plane"):
                continue
            obj = part.copy()
            obj.parent = None
            collection.objects.link(obj)
            obj.matrix_world = pose @ Matrix.Scale(1000, 4) @ transform
            obj["source"] = model.relative_to(ROOT).as_posix()
        bpy.data.scenes.remove(imported)
        return pose

    bench(kwargs["span"])
    # The slider thumbwheel projects below the base. Support the fixed plate on a short pad.
    pose = assembly(phone, "iphone_6.blend", (-56, -20, 8), 18)
    box("Support pad", "black", pose @ Vector((0, 37, -4)), (102, 72, 8), 1.4, (0, 0, 18))
    upright = assembly(fancy, "assembled.blend", (122, 24, 0), 32)
    # The installed V and shoe in assembled.blend use the display tube pose.
    dimensions = json.loads((DEST / "tube.json").read_text())
    radius = dimensions["diameter"] / 2
    centre = dimensions["apex"] + math.sqrt(2) * radius
    # Revolve a thin-walled open tube along the Y axis.
    vertices, faces = [], []
    n = 144
    rings = [(radius, -76), (radius, 76), (radius-2, 76), (radius-2, -76)]
    for r, y in rings:
        for j in range(n):
            angle = 2 * math.pi * j / n
            vertices.append((r * math.cos(angle), y, centre + r * math.sin(angle)))
    for k in range(4):
        a, b = k*n, ((k+1) % 4)*n
        for j in range(n):
            nxt = (j+1) % n
            faces.append((a+j, b+j, b+nxt, a+nxt))
    geo = bpy.data.meshes.new("Tube section")
    geo.from_pydata(vertices, [], faces)
    tube = bpy.data.objects.new("Round stock", geo)
    scene.collection.objects.link(tube)
    tube.matrix_world = upright
    tube.data.materials.append(materials["brass"])
    edge = tube.modifiers.new("Cut edges", "BEVEL")
    edge.width, edge.segments = .28, 3
    camera(kwargs["span"], (0, 4, 24), (0, -1.5, 1.43))
