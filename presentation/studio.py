"""Blender Cycles studio shared by the product photograph-style render and assembly plates."""
import bpy
from mathutils import Vector
from pathlib import Path
import sys, json, math
import numpy as np

root = Path(sys.argv[-1]).parent
job = json.loads((root/"scene.json").read_bytes())
output = Path(job["output"])
hero = "centre" in job
bpy.ops.wm.read_factory_settings(use_empty=True)
scene = bpy.context.scene
scene.render.engine = "CYCLES"
scene.cycles.samples = job["samples"]
scene.cycles.use_denoising = True
scene.render.use_persistent_data = not hero
scene.cycles.max_bounces = 6
scene.render.film_transparent = not hero
scene.render.image_settings.file_format = "PNG"
scene.render.image_settings.color_mode = "RGB" if hero else "RGBA"
scene.render.resolution_percentage = 100
scene.view_settings.view_transform = "AgX"
scene.view_settings.look = "AgX - Medium High Contrast"
scene.unit_settings.system = 'METRIC'
scene.unit_settings.length_unit = 'MILLIMETERS'
prefs = bpy.context.preferences.addons["cycles"].preferences
for backend in ("OPTIX","CUDA","HIP"):
    try:
        prefs.compute_device_type = backend
        prefs.get_devices()
        if any(d.type==backend for d in prefs.devices):
            for d in prefs.devices:
                d.use = d.type==backend
            scene.cycles.device="GPU"
            if backend=="OPTIX":
                scene.cycles.denoiser="OPTIX"
            break
    except (TypeError, RuntimeError):
        pass
scene.view_settings.exposure = -.57 if hero else -.35
scene.world = bpy.data.worlds.new("Warm studio")
scene.world.use_nodes = True
scene.world.node_tree.nodes["Background"].inputs[0].default_value=(.78,.83,.94,1)
scene.world.node_tree.nodes["Background"].inputs[1].default_value=.43

def rgb(code):
    return tuple(((c/255+.055)/1.055)**2.4 if c>10 else c/3294.6 for c in bytes.fromhex(code))+(1,)

mats = {}
def finish(name, code, rough=.4, metal=0):
    m=bpy.data.materials.new(name)
    node=m.node_tree.nodes["Principled BSDF"]
    node.inputs["Base Color"].default_value=rgb(code)
    node.inputs["Roughness"].default_value=rough
    node.inputs["Metallic"].default_value=metal
    if hero and name in ("teal","yellow","black","graphite"):
        bevel=m.node_tree.nodes.new("ShaderNodeBevel")
        bevel.inputs["Radius"].default_value=.00011
        bevel.samples=3
        m.node_tree.links.new(bevel.outputs[0],node.inputs["Normal"])
    mats[name]=m
    return m

finish("teal","00B1B7")
finish("yellow","FEC601")
finish("black","121212")
finish("graphite","252A32",.36)
finish("metal","CCD2D8",.24,.91)
finish("steel_dark","646B70",.24,.89)
finish("ceramic","F4F3EF",.18,.08)
finish("gold","DAB57B",.2,.95)
finish("lens","131623",.13,.42)
finish("warm","F6F4EF",.65)
finish("oak","D7A26A",.57)
finish("tube","778591",.27,.72)
assets={}
for key, color in job["assets"].items():
    bpy.ops.wm.stl_import(filepath=str(root/(key+".stl")))
    obj=bpy.context.object
    obj.name=key
    obj.scale=(.001,)*3
    obj.data.materials.append(mats[color])
    if job.get("soft_edges"):
        obj.data.set_sharp_from_angle(angle=math.radians(32))
        for poly in obj.data.polygons:
            poly.use_smooth=True
    assets[key]=obj

def phone_face():
    x,y,z=job["centre"]
    z+=9.45
    def circle(key,dx,dy,r,h,mat,stretch=1):
        bpy.ops.mesh.primitive_cylinder_add(vertices=96, radius=r*.001,depth=.00004,
            location=((x+dx)*.001,(y+dy)*.001,(z+h)*.001))
        obj=bpy.context.object
        obj.scale.x=stretch
        obj.name=key
        obj.data.materials.append(mats[mat])
    circle("Home button trim",59.97,0,5.45,.021,"gold")
    circle("Touch surface",59.97,0,4.88,.062,"ceramic")
    circle("FaceTime camera",-60.06,-10.63,1.45,.021,"lens")
    circle("Front sensor",-63.9,0,.79,.021,"lens")
    circle("Earpiece",-60.1,0,.78,.021,"graphite",6.6)
    # An original backlit abstract wallpaper under the glass, generated in scene.
    w,h=1440,810
    u,v=np.meshgrid(np.linspace(0,1,w),np.linspace(0,1,h))
    def ramp(a,b,t):
        return np.array(rgb(a))+(np.array(rgb(b))-np.array(rgb(a)))*t[:,:,None].clip(0,1)
    art=ramp("FF4054","FFB847",v*.88+u*.75)
    for edge,a,b in [(0.77+.19*np.sin(u*4.7-.65),"AF185E","FF6062"),
                     (.66-.38*np.sin(u*4.2+.25),"291450","9056D6"),
                     (.46-.28*np.sin(u*4.9+.54),"162069","397BEC"),
                     (.23-.19*np.sin(u*5.6+.15),"1377CE","1BE5E7")]:
        art=np.where((v<edge)[:,:,None],ramp(a,b,1-(edge-v)*2.5-.35*u),art)
    im=bpy.data.images.new("Tidal light",width=w,height=h,float_buffer=True)
    im.pixels.foreach_set(art.astype(np.float32).ravel())
    im.pack()
    glass=finish("Display","030510",.14,.25)
    shader=glass.node_tree.nodes["Principled BSDF"]
    texture=glass.node_tree.nodes.new("ShaderNodeTexImage")
    texture.image=im
    glass.node_tree.links.new(texture.outputs["Color"],shader.inputs["Emission Color"])
    shader.inputs["Emission Strength"].default_value=1.32
    bpy.ops.mesh.primitive_plane_add(size=1,location=(x*.001,y*.001,(z+.025)*.001))
    pane=bpy.context.object
    pane.name="4.7 inch display"
    pane.scale=(.104,.0585,1)
    pane.data.materials.append(glass)

if hero:
    phone_face()
    bpy.ops.mesh.primitive_plane_add(size=5,location=(0,0,-.00705))
    bpy.context.object.data.materials.append(mats["warm"])

def aim(obj,at):
    obj.rotation_euler=(at-obj.location).to_track_quat("-Z","Y").to_euler()

for name,pos,energy,size,tint in (
        ("Diffused key",(-.25,-.28,.43),4.4,.33,(1,.94,.85)),
        ("Soft fill",(.34,-.16,.18),1.75,.27,(.73,.87,1)),
        ("Edge strip",(.24,.23,.27),2.95,.22,(1,1,1))):
    light=bpy.data.lights.new(name,"AREA")
    light.energy=energy
    light.specular_factor=.33 if name=="Edge strip" else .76
    light.color=tint
    light.shape="RECTANGLE"
    light.size=size
    light.size_y=size*(.33 if name=="Edge strip" else .85)
    lamp=bpy.data.objects.new(name,light)
    scene.collection.objects.link(lamp)
    lamp.location=pos
    aim(lamp,Vector((0,0,0)))
cam=bpy.data.objects.new("Studio camera",bpy.data.cameras.new("Lens"))
scene.collection.objects.link(cam)
scene.camera=cam
cam.data.type="ORTHO"
cam.data.clip_start=.0002
coords={}
for name,obj in assets.items():
    pts=np.empty(len(obj.data.vertices)*3,dtype=np.float32)
    obj.data.vertices.foreach_get("co",pts)
    coords[name]=pts.reshape((-1,3))*.001

def render(name, offsets, eye, width, height, pad=1.06):
    for key,obj in assets.items():
        obj.hide_render=key not in offsets
        obj.hide_viewport=obj.hide_render
        obj.location=Vector(offsets.get(key,(0,0,0)))*.001
    points=np.concatenate([coords[k]+np.array(v)*.001 for k,v in offsets.items()])
    cam.location=Vector(eye).normalized()*.6
    aim(cam,Vector((0,0,0)))
    axes=np.array(cam.rotation_euler.to_matrix())
    cloud=points@axes
    middle=(cloud.min(axis=0)+cloud.max(axis=0))*.5
    cam.location+=Vector(axes@middle)
    spans=np.ptp(cloud,axis=0)
    cam.data.ortho_scale=max(spans[0],spans[1]*width/height)*pad
    scene.render.resolution_x=width
    scene.render.resolution_y=height
    scene.render.filepath=str(output/(name+".png"))
    if name in job.get("save_views",[]):
        bpy.context.preferences.filepaths.save_version=0
        bpy.ops.wm.save_as_mainfile(filepath=str(output/(name+".blend")),compress=True)
    if hero:
        scene.render.filepath="//"+name+".png"
        bpy.context.preferences.filepaths.save_version = 0
        bpy.ops.wm.save_as_mainfile(filepath=str(output/(name+".blend")),compress=True)
    bpy.ops.render.render(write_still=True)

if hero:
    n=job["resolution"]
    render("iphone_6",dict.fromkeys(assets,(0,0,0)),(-.69,-1.15,1.33),n,round(n*.72),1.13)
else:
    for name,view in job["views"].items():
        render(name,**view)
