"""Render paired assembly and exploded stills with the timeline studio."""
import hashlib


def assign_materials(obj,view,revision):
    for k in ("primary","secondary","steel","yellow"):
        obj.data.materials.append(materials[k])
    obj.data.set_sharp_from_angle(angle=radians(32))
    for face in obj.data.polygons:
        face.use_smooth = True
        if story.get("clamp"):
            x,y,z = face.center
            # Restored clamps use the same base coordinate system throughout.
            plate = 35 if 5 <= int(revision) <= 9 else 18
            if -30.99 < y < -0.01:
                face.material_index = 2
            elif view == "assembled":
                if y < -60.01:
                    face.material_index = 1 if abs(x)<16.1 else 2
                elif y < -57.01 and z < plate:
                    face.material_index = 1
            elif y < -60.01:
                face.material_index = 1 if -82.01 <= y <= -78.99 or y < -105.3 else 2
            if "yellow_y" in story.get("revisions",{}).get(revision,{}):
                limit = -61.35 if view=="assembled" else -105.35
                if y < limit and abs(x) <= 16.1:
                    face.material_index = 3
            if int(revision) >= 21:
                # Separate the visible screw heads and nuts from their recesses.
                if view == "exploded":
                    if y < -141.25 or (y < -82.1 and abs(x) > 17):
                        face.material_index = 2
                    if -118.5 < y < -105.4 and x*x + (z-9)**2 < 34:
                        face.material_index = 2
                else:
                    if -60 < y < -57 and (abs(x)-31)**2 + (z-9)**2 <= 9.01:
                        face.material_index = 2
                    if -77.4 < y < -74.4 and (abs(x)-10.5)**2 + (z-9)**2 <= 9.01:
                        face.material_index = 2
                    if 22.74 < z < 27.76 and ((x+7.5)%15-7.5)**2+(y+53)**2 < 33.4:
                        face.material_index = 2


def render_views():
    photos = history / "png"
    photos.mkdir(exist_ok=True)
    for obj in list(scene.objects):
        if obj.type == "MESH" and obj != floor:
            bpy.data.objects.remove(obj, do_unlink=True)
    floor.animation_data_clear()
    cam.animation_data_clear()
    cam.data.animation_data_clear()
    scene.render.resolution_x = 1000
    scene.render.resolution_y = 760
    scene.cycles.samples = max(8, style["samples"])
    cache = photos / "keys.json"
    saved = json.loads(cache.read_bytes()) if cache.exists() else {}
    for view in ("assembled", "exploded"):
        for file in meshes:
            revision = file.stem.split("_")[1]
            path = file.with_name(f"{view}_{revision}.stl")
            if not (history / view / path.with_suffix(".scad").name).exists():
                continue
            dest = photos / path.with_suffix(".png").name
            key = hashlib.sha256(path.read_bytes() + (source/"views.py").read_bytes() +
                                 (source/"style.json").read_bytes() + json.dumps(story.get("revisions",{}).get(revision,{})).encode()).hexdigest()
            if saved.get(dest.name) == key and dest.exists():
                continue
            bpy.ops.wm.stl_import(filepath=str(path))
            obj = bpy.context.object
            obj.scale = (.001,)*3
            assign_materials(obj,view,revision)
            bpy.context.view_layer.update()
            bounds = [obj.matrix_world @ Vector(v) for v in obj.bound_box]
            center = sum(bounds,Vector()) / 8
            obj.location -= center
            floor.location.z = min(v.z for v in bounds) - center.z - .0001
            cam.location = Vector((.28,-.39,.34) if view=="assembled" else (-.3,-.42,.31))
            aim(cam,Vector())
            bpy.context.view_layer.update()
            inv = cam.matrix_world.inverted() @ obj.matrix_world
            points = [inv @ v.co for v in obj.data.vertices]
            span = [max(v[k] for v in points)-min(v[k] for v in points) for k in (0,1)]
            midpoint = [(max(v[k] for v in points)+min(v[k] for v in points))/2 for k in (0,1)]
            cam.location += cam.rotation_euler.to_quaternion() @ Vector((*midpoint,0))
            cam.data.ortho_scale = max(span[0],span[1]*1000/760)*1.14
            scene.render.filepath = str(dest)
            bpy.ops.render.render(write_still=True)
            saved[dest.name] = key
            cache.write_text(json.dumps(saved))
            bpy.data.objects.remove(obj,do_unlink=True)


if "--scene-only" not in sys.argv:
    render_views()

