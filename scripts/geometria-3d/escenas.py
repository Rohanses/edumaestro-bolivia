# Escenas 3D de geometría para el Espacio familia (5.° y 6.°). Uso:
#   bv/bin/python escenas.py OUTDIR [nombre...]
import sys, math, json, bpy, mathutils
from bpy_extras.object_utils import world_to_camera_view
OUT = sys.argv[1]; SOLO = sys.argv[2:]
V = mathutils.Vector
R = math.radians

def limpio():
    MATS.clear()
    bpy.ops.wm.read_factory_settings(use_empty=True)
    s = bpy.context.scene
    s.render.engine = 'CYCLES'; s.cycles.samples = 48; s.cycles.use_denoising = True
    s.cycles.device = 'CPU'
    s.render.resolution_x, s.render.resolution_y = 480, 360
    s.render.film_transparent = False
    s.view_settings.view_transform = 'Standard'; s.view_settings.look = 'None'
    s.view_settings.exposure = -0.35
    w = bpy.data.worlds.new('w'); s.world = w; w.use_nodes = True
    w.node_tree.nodes['Background'].inputs[0].default_value = (0.86, 0.93, 1.0, 1)
    w.node_tree.nodes['Background'].inputs[1].default_value = 0.9
    return s

MATS = {}
def mat(c, rough=0.42, emit=0):
    k = (c, rough, emit)
    if k in MATS: return MATS[k]
    m = bpy.data.materials.new('m'); m.use_nodes = True
    b = m.node_tree.nodes['Principled BSDF']
    rgb = tuple(int(c[i:i+2], 16) / 255 for i in (1, 3, 5))
    lin = tuple(x ** 2.2 for x in rgb)
    b.inputs['Base Color'].default_value = (*lin, 1)
    b.inputs['Roughness'].default_value = rough
    b.inputs['Coat Weight'].default_value = 0.25
    if emit:
        b.inputs['Emission Color'].default_value = (*lin, 1); b.inputs['Emission Strength'].default_value = emit
    MATS[k] = m; return m

def fin(o, m, bevel=0.0, smooth=False):
    o.data.materials.append(m)
    if bevel:
        bm = o.modifiers.new('b', 'BEVEL'); bm.width = bevel; bm.segments = 3
    if smooth:
        for p in o.data.polygons: p.use_smooth = True
    return o

def caja(loc, size, c, bevel=0.03, rot=(0, 0, 0)):
    bpy.ops.mesh.primitive_cube_add(location=loc, rotation=rot)
    o = bpy.context.object; o.scale = (size[0] / 2, size[1] / 2, size[2] / 2)
    bpy.ops.object.transform_apply(scale=True)
    return fin(o, mat(c), bevel)

def cil(loc, r, h, c, rot=(0, 0, 0), v=48, bevel=0.0):
    bpy.ops.mesh.primitive_cylinder_add(vertices=v, radius=r, depth=h, location=loc, rotation=rot)
    return fin(bpy.context.object, mat(c), bevel, smooth=True)

def esfera(loc, r, c, sc=(1, 1, 1)):
    bpy.ops.mesh.primitive_uv_sphere_add(radius=r, location=loc, segments=32, ring_count=16)
    o = bpy.context.object; o.scale = sc
    return fin(o, mat(c), smooth=True)

def cono(loc, r, h, c, v=32):
    bpy.ops.mesh.primitive_cone_add(vertices=v, radius1=r, depth=h, location=loc)
    return fin(bpy.context.object, mat(c), smooth=True)

def piso(c='#b9e2a0', size=40, z=0):
    bpy.ops.mesh.primitive_plane_add(size=size, location=(0, 0, z))
    return fin(bpy.context.object, mat(c, 0.8))

def poly(pts, z0, z1, c, bevel=0.02):
    """Prisma de base poligonal (pts en xy)."""
    me = bpy.data.meshes.new('p'); n = len(pts)
    vs = [(x, y, z0) for x, y in pts] + [(x, y, z1) for x, y in pts]
    fs = [list(range(n))[::-1], list(range(n, 2 * n))] + [[i, (i + 1) % n, n + (i + 1) % n, n + i] for i in range(n)]
    me.from_pydata(vs, [], fs); me.update()
    o = bpy.data.objects.new('p', me); bpy.context.collection.objects.link(o)
    return fin(o, mat(c), bevel)

def luces(sol=(R(50), R(10), R(35)), fuerza=3.2):
    bpy.ops.object.light_add(type='SUN', rotation=sol); l = bpy.context.object
    l.data.energy = fuerza; l.data.angle = R(12)
    bpy.ops.object.light_add(type='AREA', location=(-6, -8, 8)); a = bpy.context.object
    a.data.energy = 900; a.data.size = 8
    a.rotation_euler = (V((0, 0, 0)) - a.location).to_track_quat('-Z', 'Y').to_euler()

def camara(loc, mira, lente=50, orto=None):
    bpy.ops.object.camera_add(location=loc); c = bpy.context.object
    c.rotation_euler = (V(mira) - V(loc)).to_track_quat('-Z', 'Y').to_euler()
    c.data.lens = lente
    if orto: c.data.type = 'ORTHO'; c.data.ortho_scale = orto
    bpy.context.scene.camera = c; return c

ANCLAS = {}
def anclas(nombre, pts):
    s = bpy.context.scene; cam = s.camera; bpy.context.view_layer.update()
    d = {}
    for k, p in pts.items():
        v = world_to_camera_view(s, cam, V(p))
        d[k] = [round(v.x * 100, 1), round((1 - v.y) * 100, 1)]
    ANCLAS[nombre] = d

def render(nombre):
    s = bpy.context.scene
    s.render.filepath = f'{OUT}/{nombre}.png'
    bpy.ops.render.render(write_still=True)
    print('OK', nombre)

# ── 5.°: ángulos y rectas ───────────────────────────────────────────────────
def reloj(h):
    limpio(); luces()
    caja((0, 0.3, 0), (14, 0.2, 10), '#fbe7c6', 0)  # pared
    cil((0, 0, 0), 2.2, 0.35, '#e0892b', rot=(R(90), 0, 0))
    cil((0, -0.12, 0), 2.0, 0.2, '#fffdf7', rot=(R(90), 0, 0))
    for i in range(12):
        a = R(90 - 30 * i); x, z = 1.75 * math.cos(a), 1.75 * math.sin(a)
        caja((x, -0.25, z), (0.12, 0.05, 0.32 if i % 3 == 0 else 0.18), '#2b3a55', 0.01, rot=(0, -a + R(90), 0))
    # cuña del ángulo (lo que se pregunta) entre las 12 y la hora
    ang = 30 * h
    pts = [(0, 0)] + [(1.35 * math.sin(R(t)), 1.35 * math.cos(R(t))) for t in range(0, ang + 1, 3)]
    o = poly(pts, 0.21, 0.23, '#ffd34d', 0)
    o.rotation_euler = (R(90), 0, 0); o.location = (0, 0, 0)
    for a_, largo, grueso, c in ((0, 1.55, 0.16, '#2b3a55'), (ang, 1.1, 0.24, '#c0392b')):
        ar = R(90 - a_)
        caja((largo / 2 * math.cos(ar), -0.32, largo / 2 * math.sin(ar)), (largo, 0.06, grueso), c, 0.02, rot=(0, -ar, 0))
    esfera((0, -0.36, 0), 0.16, '#2b3a55')
    camara((1.2, -9.5, 0.8), (0, 0, 0), 42)
    render(f'g5-reloj-{h}')

def tijera():
    limpio(); luces(); piso('#cfe8f7')
    for s_ in (1, -1):
        a = R(20 * s_)
        bpy.ops.object.empty_add(location=(0, 0, 0.15)); p = bpy.context.object
        hoja = poly([(0, -0.18), (2.6, -0.02), (2.6, 0.04), (0, 0.18)], -0.04, 0.04, '#c9d3df', 0.02); hoja.parent = p
        mango = caja((-0.5, 0, 0), (1.0, 0.22, 0.12), '#e74c3c', 0.05); mango.parent = p
        bpy.ops.mesh.primitive_torus_add(major_radius=0.45, minor_radius=0.13, location=(-1.35, 0, 0)); t = bpy.context.object
        fin(t, mat('#e74c3c'), smooth=True); t.parent = p
        p.rotation_euler = (0, 0, a); p.location.z = 0.15 + (0.09 if s_ > 0 else 0)
    esfera((0, 0, 0.32), 0.13, '#7f8c8d')
    camara((0.4, -2.2, 7.5), (0.4, 0, 0), 45)
    render('g5-tijera')

def laptop(g):
    limpio(); luces(); piso('#f2e1c9')
    caja((0, 0, 0.08), (3.2, 2.2, 0.14), '#5b6b80', 0.05)
    caja((0, -0.2, 0.17), (2.6, 1.2, 0.02), '#2c3e50', 0.01)
    a = R(g)
    tapa = caja((0, 0, 0), (3.2, 0.12, 2.1), '#5b6b80', 0.05)
    bpy.ops.object.empty_add(location=(0, 1.1, 0.15)); piv = bpy.context.object
    tapa.parent = piv; tapa.location = (0, 0, 1.05)
    pan = caja((0, -0.07, 1.05), (2.8, 0.02, 1.8), '#7fd3ff', 0.01); pan.parent = piv
    piv.rotation_euler = (-(a - R(90)), 0, 0)
    camara((7.5, -1.4, 2.4), (0, 0.6, 0.9), 50)
    render(f'g5-laptop-{g}')

def escalera():
    limpio(); luces(); piso('#d9c7a6')
    caja((0, 2.0, 3), (8, 0.3, 6), '#f6e7d0', 0)
    inc = R(68)  # con el piso
    L = 5.0
    bpy.ops.object.empty_add(location=(0, 2.0 - L * math.cos(inc), 0)); p = bpy.context.object
    for x in (-0.6, 0.6):
        r = caja((x, 0, L / 2), (0.16, 0.16, L), '#c47a3a', 0.03); r.parent = p
    for i in range(1, 9):
        r = cil((0, 0, i * L / 9), 0.06, 1.2, '#e9a85c', rot=(0, R(90), 0)); r.parent = p
    p.rotation_euler = (-(R(90) - inc), 0, 0)
    camara((7.0, -2.6, 2.2), (0, 0.6, 2.0), 45)
    render('g5-escalera')

def pizza():
    limpio(); luces(); piso('#f7d9c4')
    cil((0, 0, 0.05), 2.8, 0.1, '#ffffff', v=64)
    ang = 40
    pts = [(0, 0)] + [(2.2 * math.cos(R(t)), 2.2 * math.sin(R(t))) for t in range(-ang // 2, ang // 2 + 1, 2)]
    poly(pts, 0.1, 0.32, '#f4c542', 0.03)
    pts2 = [(2.0 * math.cos(R(t)), 2.0 * math.sin(R(t))) for t in range(-ang // 2, ang // 2 + 1, 2)] + [(2.35 * math.cos(R(t)), 2.35 * math.sin(R(t))) for t in range(ang // 2, -ang // 2 - 1, -2)]
    poly(pts2, 0.1, 0.42, '#c97b2b', 0.04)
    for x, y in ((0.9, 0.12), (1.4, -0.18), (1.6, 0.25)):
        cil((x, y, 0.35), 0.17, 0.04, '#c0392b')
    camara((2.5, -4.6, 5.0), (0.9, 0, 0.2), 50)
    render('g5-pizza')

def casa():
    limpio(); luces(); piso('#b9e2a0')
    caja((0, 0, 1.2), (4, 3, 2.4), '#f4d6a0', 0.04)
    caja((0, -1.52, 0.75), (0.9, 0.06, 1.5), '#8e5b34', 0.02)
    for x in (-1.3, 1.3): caja((x, -1.52, 1.4), (0.7, 0.06, 0.7), '#7fd3ff', 0.02)
    ap = R(110)
    h = 2.25 * math.tan(R(90) - ap / 2)
    pts = [(-2.25, 2.4), (2.25, 2.4), (0, 2.4 + h)]
    t = poly([(x, z) for x, z in pts], -1.75, 1.75, '#c0392b', 0.03)
    t.rotation_euler = (R(90), 0, 0)
    camara((4.5, -10, 3.4), (0, 0, 2.0), 45)
    render('g5-techo')

def rieles():
    limpio(); luces(); piso('#c8b89a')
    for x in (-0.75, 0.75): caja((x, 6, 0.18), (0.14, 30, 0.14), '#8a96a8', 0.02)
    for i in range(-6, 30): caja((0, i * 0.9, 0.06), (2.4, 0.3, 0.12), '#7a4b2a', 0.02)
    camara((0.4, -4.5, 2.2), (0, 6, 0), 40)
    render('g5-rieles')

def calles(g):
    limpio(); luces(); piso('#a8d58a', 60)
    caja((0, 0, 0.01), (40, 2.4, 0.04), '#5f6b7a', 0)
    c2 = caja((0, 0, 0.02), (40, 2.4, 0.045), '#5f6b7a', 0); c2.rotation_euler = (0, 0, R(g))
    u = (math.cos(R(g)), math.sin(R(g)))
    for (x, y, c) in ((-5, 4.2, '#f4d6a0'), (5.5, 2.2, '#9ad0f5'), (-5.5, -2.4, '#f5b7a5'), (5, -4.2, '#ffe08a'), (-2.5, -5.5, '#c5e1a5'), (2.2, 5.6, '#ffccbc')):
        d2 = abs(-u[1] * x + u[0] * y)
        if abs(y) < 2.6 or d2 < 2.6: continue
        caja((x, y, 0.9), (2, 2, 1.8), c, 0.06); caja((x, y, 2.0), (2.1, 2.1, 0.4), '#c0392b', 0.06)
    camara((0, -11, 13), (0, 0, 0), 26)
    render(f'g5-calles-{g}')

def poste():
    limpio(); luces(); piso('#cfd8dc')
    caja((0, 0, 0.05), (14, 3, 0.1), '#b0bec5', 0.02)
    cil((0, 0, 2.5), 0.12, 5, '#37474f')
    caja((0.6, 0, 5.0), (1.3, 0.12, 0.12), '#37474f', 0.02)
    esfera((1.2, 0, 4.85), 0.25, '#fff3b0', (1, 1, 0.7))
    camara((5.5, -7.5, 2.2), (0, 0, 2.2), 40)
    render('g5-poste')

def teleferico():
    limpio(); luces(sol=(R(40), R(5), R(-30)))
    s = bpy.context.scene
    s.world.node_tree.nodes['Background'].inputs[0].default_value = (0.6, 0.82, 1.0, 1)
    for z, y0 in ((0, 0),):
        pass
    cono((-6, 14, -3), 7, 10, '#8fa98a', 6); cono((6, 18, -3), 8, 12, '#a3b18a', 6)
    for i, z in enumerate((3.4, 3.0)):
        cil((0, 0, z), 0.04, 30, '#263238', rot=(R(86), 0, 0))
    cab = caja((0.3, 0, 1.9), (1.1, 1.0, 0.9), '#e53935', 0.12)
    caja((0.3, -0.52, 2.0), (0.8, 0.02, 0.45), '#bbdefb', 0.01)
    cil((0.3, 0, 2.7), 0.04, 1.0, '#263238')
    camara((5.5, -7, 2.4), (0, 2, 2.6), 35)
    render('g5-teleferico')

def ventana():
    limpio(); luces()
    caja((0, 0.3, 0), (12, 0.2, 9), '#fbe7c6', 0)
    caja((0, 0, 0), (3.6, 0.2, 3.0), '#7fd3ff', 0.02)
    for (x, z, w, h) in ((0, 1.55, 3.9, 0.25), (0, -1.55, 3.9, 0.25), (-1.85, 0, 0.25, 3.3), (1.85, 0, 0.25, 3.3), (0, 0, 0.18, 3.0), (0, 0, 3.6, 0.18)):
        caja((x, -0.15, z), (w, 0.3, h), '#8e5b34', 0.03)
    camara((1.0, -9, 0.6), (0, 0, 0), 55)
    render('g5-ventana')

# ── 6.°: áreas y perímetros (con anclas para escribir las medidas) ─────────
def huerto():
    limpio(); luces(); piso('#a8d58a')
    W, D = 6, 4
    caja((0, 0, 0.08), (W, D, 0.16), '#7b5134', 0.05)
    for i in range(5):
        for j in range(3):
            esfera((-2.4 + i * 1.2, -1.2 + j * 1.2, 0.35), 0.32, '#43a047', (1, 1, 0.8))
    pos = [(-W / 2 - 0.25 + W * t / 8 * 1.08, s * (D / 2 + 0.25)) for t in range(9) for s in (1, -1)] + \
          [(s * (W / 2 + 0.25), -D / 2 - 0.25 + (D + 0.5) * t / 5) for t in range(6) for s in (1, -1)]
    for x, y in pos: caja((x, y, 0.45), (0.14, 0.14, 0.9), '#c48a4a', 0.02)
    for s_ in (1, -1):
        for z in (0.35, 0.7):
            caja((0, s_ * (D / 2 + 0.25), z), (W + 0.5, 0.06, 0.08), '#e0a868', 0.01)
            caja((s_ * (W / 2 + 0.25), 0, z), (0.06, D + 0.5, 0.08), '#e0a868', 0.01)
    camara((4.6, -8.0, 6.3), (0, 0, 0), 38)
    anclas('g6-huerto', {'abajo': (0, -D / 2 - 0.7, 0), 'derecha': (W / 2 + 0.8, 0, 0)})
    render('g6-huerto')

def baldosas():
    limpio(); luces(); piso('#efe3cf')
    nx, ny = 6, 4
    for i in range(nx):
        for j in range(ny):
            caja((i - nx / 2 + 0.5, j - ny / 2 + 0.5, 0.05), (0.96, 0.96, 0.1), '#f5b971' if (i + j) % 2 else '#ffe0b2', 0.03)
    caja((0, ny / 2 + 0.15, 0.8), (nx + 0.3, 0.3, 1.6), '#9ad0f5', 0.02)
    caja((-nx / 2 - 0.15, 0, 0.8), (0.3, ny + 0.3, 1.6), '#b3dcf7', 0.02)
    camara((4.0, -8.5, 7.5), (0, 0, 0), 40)
    anclas('g6-baldosas', {'abajo': (0, -ny / 2 - 0.5, 0), 'derecha': (nx / 2 + 0.6, 0, 0)})
    render('g6-baldosas')

def cancha():
    limpio(); luces(); piso('#cfd8dc')
    W, D = 8, 5
    caja((0, 0, 0.05), (W, D, 0.1), '#43a047', 0.02)
    for (x, y, w, d) in ((0, D / 2 - 0.1, W - 0.2, 0.08), (0, -D / 2 + 0.1, W - 0.2, 0.08), (W / 2 - 0.1, 0, 0.08, D - 0.2), (-W / 2 + 0.1, 0, 0.08, D - 0.2), (0, 0, 0.08, D - 0.2)):
        caja((x, y, 0.11), (w, d, 0.02), '#ffffff', 0)
    bpy.ops.mesh.primitive_torus_add(major_radius=0.9, minor_radius=0.04, location=(0, 0, 0.11)); fin(bpy.context.object, mat('#ffffff'))
    for s_ in (1, -1):
        for y in (-0.8, 0.8): cil((s_ * W / 2, y, 0.5), 0.06, 1.0, '#ffffff')
        cil((s_ * W / 2, 0, 1.0), 0.06, 1.6, '#ffffff', rot=(R(90), 0, 0))
    esfera((1.2, -0.6, 0.3), 0.2, '#ffffff')
    camara((5.2, -9.0, 7.2), (0, -0.3, 0), 40)
    anclas('g6-cancha', {'abajo': (0, -D / 2 - 0.7, 0), 'derecha': (W / 2 + 0.9, 0, 0)})
    render('g6-cancha')

def cuadro():
    limpio(); luces()
    caja((0, 0.3, 0), (14, 0.2, 10), '#fbe7c6', 0)
    W, H = 5, 3.4
    caja((0, 0, 0), (W, 0.12, H), '#9ad0f5', 0.01)
    m_ = poly([(-2.3, -1.6), (1.4, -1.6), (-0.6, 0.6)], 0.07, 0.1, '#66bb6a', 0.02); m_.rotation_euler = (R(90), 0, 0)
    esfera((1.4, -0.1, 0.9), 0.45, '#ffd54f')
    for (x, z, w, h) in ((0, H / 2, W + 0.5, 0.25), (0, -H / 2, W + 0.5, 0.25), (-W / 2, 0, 0.25, H + 0.25), (W / 2, 0, 0.25, H + 0.25)):
        caja((x, -0.12, z), (w, 0.25, h), '#b8742c', 0.04)
    camara((0.8, -12.5, 0.4), (0.4, 0, -0.2), 55)
    anclas('g6-cuadro', {'abajo': (0, -0.2, -H / 2 - 0.55), 'derecha': (W / 2 + 0.7, -0.2, 0)})
    render('g6-cuadro')

def terrenoL():
    limpio(); luces(); piso('#cfe8f7')
    # L: 6 x 4 menos un rincón 3 x 2 (arriba a la derecha)
    pts = [(-3, -2), (3, -2), (3, 0), (0, 0), (0, 2), (-3, 2)]
    poly(pts, 0, 0.2, '#8bc34a', 0.04)
    for (x, y) in ((-2.2, 1.2), (-1.0, 1.4), (-2.0, -1.0)):
        cono((x, y, 0.75), 0.35, 1.1, '#2e7d32'); cil((x, y, 0.25), 0.08, 0.3, '#795548')
    caja((1.6, -1.0, 0.5), (1.4, 1.2, 1.0), '#f4d6a0', 0.05); caja((1.6, -1.0, 1.1), (1.5, 1.3, 0.25), '#c0392b', 0.05)
    camara((2.6, -7.0, 6.4), (0, 0, 0), 40)
    anclas('g6-terreno-l', {'abajo': (0, -2.6, 0), 'izquierda': (-3.7, 0, 0), 'arriba': (-1.5, 2.6, 0), 'derecha': (3.6, -1, 0), 'medio_h': (1.5, 0.45, 0.2), 'medio_v': (0.45, 1.0, 0.2)})
    render('g6-terreno-l')

def banderin():
    limpio(); luces()
    s = bpy.context.scene; s.world.node_tree.nodes['Background'].inputs[0].default_value = (0.8, 0.9, 1.0, 1)
    pts = [(-2.4, 1.2), (2.4, 1.2), (0, -2.4)]
    t = poly(pts, -0.03, 0.03, '#e53935', 0.02); t.rotation_euler = (R(90), 0, 0)
    cil((0, -0.1, 1.25), 0.05, 7, '#5d4037', rot=(0, R(90), 0))
    caja((0, -0.05, 1.2 - 3.6 / 2), (0.03, 0.01, 3.6), '#ffffff', 0)  # altura punteada simulada
    camara((0.6, -10, 0), (0, 0, -0.3), 55)
    anclas('g6-banderin', {'base': (0, -0.2, 1.75), 'altura': (0.55, -0.2, -0.6)})
    render('g6-banderin')

TODO = {
    **{f'g5-reloj-{h}': (lambda h=h: reloj(h)) for h in (1, 2, 3, 4, 5, 6)},
    'g5-tijera': tijera, 'g5-laptop-90': lambda: laptop(90), 'g5-laptop-125': lambda: laptop(125),
    'g5-escalera': escalera, 'g5-pizza': pizza, 'g5-techo': casa, 'g5-rieles': rieles,
    'g5-calles-90': lambda: calles(90), 'g5-calles-50': lambda: calles(50), 'g5-poste': poste,
    'g5-teleferico': teleferico, 'g5-ventana': ventana,
    'g6-huerto': huerto, 'g6-baldosas': baldosas, 'g6-cancha': cancha, 'g6-cuadro': cuadro,
    'g6-terreno-l': terrenoL, 'g6-banderin': banderin,
}
for n, f in TODO.items():
    if SOLO and n not in SOLO: continue
    try:
        f()
    except Exception as e:
        import traceback; traceback.print_exc(); print('FALLO', n)
json.dump(ANCLAS, open(f'{OUT}/anclas-{"-".join(SOLO) or "todo"}.json', 'w'), indent=1)
