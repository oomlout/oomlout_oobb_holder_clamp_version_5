"""Physical work surface, printed cutting mat and workshop props for the films."""
import bpy
import json
from math import cos, sin, pi, radians
from mathutils import Vector


def surface(name, colour, roughness=.6, metallic=0):
    mat = bpy.data.materials.new(name)
    mat.use_nodes = True
    rgb = [int(colour[i:i+2],16)/255 for i in (1,3,5)]
    base = tuple(v/12.92 if v<.04045 else ((v+.055)/1.055)**2.4 for v in rgb)+(1,)
    shader = mat.node_tree.nodes.get("Principled BSDF")
    shader.inputs["Base Color"].default_value = base
    shader.inputs["Roughness"].default_value = roughness
    shader.inputs["Metallic"].default_value = metallic
    shader.inputs["Specular IOR Level"].default_value = .22
    mat.diffuse_color = base
    return mat


def build_desk(scene, floor, source, film):
    data = json.loads((source/("mat_"+film+".json")).read_bytes())
    preset = json.loads((source/"workbench.json").read_bytes())
    scale = data["factor"]
    scene.unit_settings.system = "METRIC"
    scene.unit_settings.scale_length = scale
    scene.unit_settings.length_unit = "MILLIMETERS"
    desk = surface("Oomlout | Teal laminate",preset["desk"],.78)
    white = surface("White cutting mat | satin vinyl","#FCFCF9",.8)
    rubber = surface("Non-slip backing",preset["ink"],.83)
    gold = surface("Workshop yellow",preset["pencil"],.47)
    metal = surface("Brushed steel","#9DA6B1",.29,.81)
    # Keep a physical surface below the mat, with a thin dark backing at the rim.
    floor.name = "Desk | matte teal"
    floor.data.materials.clear()
    floor.data.materials.append(desk)
    floor.location.z = -.0024
    floor.scale = (1.5,1.5,1.5)
    uv_width = data["width"]*.001/scale
    uv_height = data["height"]*.001/scale
    cy = data["center_y"]*.001/scale

    def part(name,verts,faces,mat):
        mesh = bpy.data.meshes.new(name)
        mesh.from_pydata(verts,[],faces)
        mesh.update()
        obj = bpy.data.objects.new(name,mesh)
        scene.collection.objects.link(obj)
        obj.data.materials.append(mat)
        return obj

    def bevel(obj, amount):
        b = obj.modifiers.new("Soft edge","BEVEL")
        b.width,b.segments = amount,3
        b.harden_normals = True

    def slab(name,z0,z1,mat):
        outline = []
        r = .008
        for corner,(sx,sy) in enumerate(((1,1),(-1,1),(-1,-1),(1,-1))):
            for j in range(13):
                a = (corner+j/12)*pi/2
                outline.append((sx*(uv_width/2-r)+r*cos(a),sy*(uv_height/2-r)+r*sin(a)))
        n = len(outline)
        verts = [(x,y,z) for z in (z0,z1) for x,y in outline]
        faces = [tuple(reversed(range(n))),tuple(range(n,2*n))]
        for j in range(n):
            k=(j+1)%n
            faces.append((j,k,k+n,j+n))
        obj = part(name,verts,faces,mat)
        obj.location.y = cy
        uv = obj.data.uv_layers.new(name="Millimetres")
        for loop in obj.data.loops:
            x,y,z = verts[loop.vertex_index]
            uv.data[loop.index].uv = (.5+x/uv_width,.5+y/uv_height)
        bevel(obj,.00019)
        return obj

    slab("Mat | black core",-.0024,-.00129,rubber)
    slab("Mat | A2 | 1 cm grid",-.00129,-.00004,white)
    image = bpy.data.images.load(str(source/("mat_"+film+".png")))
    image.pack()
    tex = white.node_tree.nodes.new("ShaderNodeTexImage")
    tex.image = image
    tex.extension = "EXTEND"
    tex.interpolation = "Cubic"
    white.node_tree.links.new(tex.outputs["Color"],white.node_tree.nodes["Principled BSDF"].inputs["Base Color"])
    # Pencil rests behind the measuring area. Its cedar and graphite share a tip.
    wood = surface("Cedar","#EDBB85",.65)
    graphite = surface("Graphite","#303435",.55,.24)
    back = cy + uv_height/2
    pencil_dir = Vector((cos(.18),sin(.18),0))
    def section(name,start,end,r1,r2,mat,sides=6):
        loc = Vector((-.048,back+.024,.00155))+pencil_dir*((start+end)*.0005/scale)
        bpy.ops.mesh.primitive_cone_add(vertices=sides,radius1=.001*r1,radius2=.001*r2,
                                        depth=(end-start)*.001/scale,location=loc)
        obj = bpy.context.object
        obj.name = "Pencil | "+name
        obj.rotation_euler = (0,pi/2,.18)
        obj.data.materials.append(mat)
        bevel(obj,.00006)
    section("lead",0,4,.13,1,graphite,24)
    section("sharpened wood",4,19,1,4.5,wood)
    section("hexagonal barrel",19,159,4.5,4.5,gold)
    section("stripe",159,162,4.5,4.5,rubber)
    section("ferrule",162,166,4.5,4.5,metal,32)
    section("end",166,174,4.5,4.5,rubber,32)

    # Loose hex nuts sit on the desk beyond the back-left corner.
    def nut(x,y,a):
        profiles = ((.0054,0,True),(.0062,.0006,True),(.0062,.0049,True),
                    (.0054,.0055,True),(.00345,.0055,False),(.00295,.005,False),
                    (.00295,.0005,False),(.00345,0,False))
        verts,faces = [],[]
        n=48
        for r,z,hexagon in profiles:
            for j in range(n):
                t=j*2*pi/n
                rad = r*cos(pi/6)/cos((t%(pi/3))-pi/6) if hexagon else r
                verts.append((x+rad*cos(t+a)/scale,y+rad*sin(t+a)/scale,z/scale-.0024))
        for i in range(len(profiles)):
            for j in range(n):
                m=(j+1)%n
                k=(i+1)%len(profiles)
                faces.append((i*n+j,i*n+m,k*n+m,k*n+j))
        obj=part("Loose M6 nut",verts,faces,metal)
        bevel(obj,.00008)
    nut(-.106,back+.030,.51)
    nut(-.084,back+.019,.13)
    nut(-.088,back+.051,.41)
    return scale
