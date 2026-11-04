# Genera las hojas imprimibles de los Packs didácticos (estilo «Para colorear»:
# blanco y negro, letra Andika, dibujos de línea para que los niños pinten).
# Uso: ver LEEME.md en esta carpeta.
import os, json

# PACK_COLOR=1 arma la versión a colores: el mismo contenido, con el aguayo en color y los
# dibujos pintados (img/color, ver colorear.py). Sale en html-color/ y pdf-color/.
COLOR = os.environ.get('PACK_COLOR') == '1'
OUT = os.path.dirname(os.path.abspath(__file__)) + ('/html-color' if COLOR else '/html')
os.makedirs(OUT, exist_ok=True)

CSS = """
@page { size: letter %(orient)s; margin: 0 }
* { box-sizing: border-box }
body { margin: 0; font-family: Andika, 'Liberation Sans', Arial, sans-serif; color: #111; }
.pag { width: %(w)s; height: %(h)s; padding: 0.38in 0.5in 0.34in; display: flex; flex-direction: column; position: relative; page-break-after: always; overflow: hidden }
.aguayo { height: 20px; flex: none; border: 2.5px solid #111; border-radius: 6px; background:
  linear-gradient(135deg, #111 25%%, transparent 25%%) 0 0/14px 14px, linear-gradient(225deg, #111 25%%, transparent 25%%) 0 0/14px 14px; }
.cab { display: flex; justify-content: space-between; align-items: flex-end; gap: 14px; margin-top: 10px; padding-bottom: 8px }
.pill { display: inline-block; font-size: 12.5px; font-weight: 700; letter-spacing: .04em; border: 2px solid #111; border-radius: 99px; padding: 2px 12px }
h1 { font-size: 34px; line-height: 1.02; margin: 7px 0 3px; color: #111 }
.sub { font-size: 15px; color: #222 }
.ilus { width: 1.05in; height: 1.05in; object-fit: contain; flex: none }
.pic { object-fit: contain; display: block; margin: 0 auto }
.nom { display: flex; gap: 18px; font-size: 16px; font-weight: 700; margin: 8px 0 8px }
.nom span { flex: 1; border-bottom: 2.5px dashed #111 }
.nom span.c { flex: .45 }
.inst { font-size: 15px; color: #111; margin: 4px 0 10px; border-left: 5px solid #111; padding-left: 10px }
.cuerpo { flex: 1; display: flex; flex-direction: column; gap: 10px; min-height: 0 }
.tarj { border: 3px solid #111; border-radius: 16px; padding: 12px 14px }
.pie { display: flex; justify-content: space-between; font-size: 11px; color: #111; border-top: 2px solid #111; padding-top: 5px; margin-top: 8px }
.pie b { color: #111 }
.emo { font-family: 'Noto Color Emoji'; }
.corte { border: 2.5px dashed #111 }
table.reg { border-collapse: collapse; width: 100%%; font-size: 10px }
table.reg th { background: #fff; color: #111; padding: 3px 2px; font-weight: 700; border: 1.5px solid #111; font-size: 9.5px }
table.reg td { border: 1px solid #555; height: 12.5px; padding: 0 4px; font-size: 9px; line-height: 1 }
table.reg tr:nth-child(even) td { background: #f2f2f2 }
.leyenda { font-size: 13px; font-weight: 700; color: #111; margin-bottom: 5px; letter-spacing: .02em }
"""

IMG = os.path.dirname(os.path.abspath(__file__)) + '/img/'
CSS_COLOR = """
.aguayo { border: none; height: 22px; border-radius: 6px; background:
  linear-gradient(90deg, #c2185b 0 14%%, #f7a35c 14%% 28%%, #f9d66b 28%% 42%%, #2e9e6a 42%% 56%%, #26408b 56%% 70%%, #8e44ad 70%% 84%%, #d9622b 84%% 100%%); }
.aguayo { box-shadow: inset 0 0 0 3px rgba(0,0,0,.15) }
.pill { background: #c2185b; color: #fff; border-color: #c2185b }
h1 { color: #26408b }
.tarj { border-color: #26408b }
.corte { border-color: #d9622b }
.leyenda { color: #c2185b }
.inst { border-left-color: #f7a35c }
.nom span { border-bottom-color: #26408b }
.pie { border-top-color: #c2185b }
table.reg th { background: #fde3ec; border-color: #26408b }
"""
PORTADA = {'lectura': 'p2-portada', 'rincones': 'p3-portada', 'sonidos': 'p4-portada', 'llama': 'p5-portada', 'charla': 'p6-portada'}
LIN = IMG + 'linea/'
FOTOS = {f[:-4] for f in os.listdir(LIN)}
# Las palabras sin ilustración propia en el banco siguen con el dibujo de emoji.
ALIAS = {'plátano': 'platano', 'ratón': 'raton', 'árbol': 'arbol', 'león': 'leon', 'camión': 'camion', 'botón': 'boton', 'lápiz': 'lapiz', 'alegre': 'feliz', 'llama': 'llama-cara'}
def pic(palabra, emoji, px):
    clave = ALIAS.get(palabra, palabra)
    if clave in FOTOS:
        return f'<img class="pic" src="file://{LIN}{clave}.jpg" style="width:{px * 1.25:.0f}px;height:{px * 1.25:.0f}px">'
    return f'<span class="emo" style="font-size:{px}px">{emoji}</span>'

ICONO = {'tiendita': 'dinero', 'lectura': 'libro', 'rincones': 'bloques', 'sonidos': 'tambor', 'llama': 'llama', 'charla': 'nina-mano',
         'feria': 'puesto-feria', 'semaforo': 'semaforo', 'estaciones': 'bloques', 'roles': 'libros', 'escribo': 'nino-escribe',
         'conversando': 'gallina', 'hacemos': 'maestra-pizarra', 'poe': 'brote', 'profe': 'nina-explica', 'sale': 'estrella',
         'detectives': 'lupa', 'cuento': 'cuaderno', 'tejo': 'rayuela', 'mejora': 'estrella'}
def ilus(tipo):
    return f'<img class="ilus" src="file://{LIN}{ICONO[tipo]}.jpg">'

def ilus_svg(tipo):
    nino = lambda x, y, ropa, pelo='#2a2622', s=1: (
        f'<g transform="translate({x} {y}) scale({s})"><rect x="-11" y="14" width="22" height="26" rx="9" fill="{ropa}"/>'
        f'<circle cx="0" cy="4" r="12" fill="#c98b5e"/><path d="M-12 2 Q-11 -10 0 -10 Q11 -10 12 2 Q6 -4 0 -4 Q-6 -4 -12 2Z" fill="{pelo}"/>'
        '<circle cx="-4" cy="5" r="1.4" fill="#2a2622"/><circle cx="4" cy="5" r="1.4" fill="#2a2622"/>'
        '<path d="M-3.5 9.5 Q0 12 3.5 9.5" stroke="#2a2622" stroke-width="1.3" fill="none"/></g>')
    if tipo == 'lectura':
        c = (nino(50, 34, '#111') + '<rect x="28" y="54" width="44" height="24" rx="3" fill="#fff" stroke="#111" stroke-width="2"/>'
             '<path d="M50 54v24M34 61h12M34 67h10M54 61h12M54 67h10" stroke="#111" stroke-width="1.5"/>'
             + nino(108, 34, '#111', '#5a3b22') +
             '<path d="M126 22q10-8 18 0M128 30q14-6 22 4" stroke="#111" stroke-width="2.5" fill="none" stroke-linecap="round"/>')
    elif tipo == 'rincones':
        c = ('<rect x="8" y="58" width="30" height="20" fill="#111"/><rect x="14" y="40" width="20" height="18" fill="#111"/><rect x="18" y="26" width="14" height="14" fill="#f4c542"/>'
             + nino(70, 36, '#111') +
             '<rect x="98" y="30" width="44" height="48" rx="4" fill="#fff" stroke="#111" stroke-width="2"/><path d="M104 40h32M104 48h26M104 56h30M104 64h20" stroke="#111" stroke-width="3"/>')
    else:
        c = ''.join(f'<circle cx="{x}" cy="18" r="15" fill="{f}"/><text x="{x}" y="23" font-size="13" font-weight="900" text-anchor="middle" fill="#111">{s}</text>'
                    for x, f, s in [(30, '#f9d9cf', 'MA'), (75, '#cfe9eb', 'RI'), (120, '#e2ddf4', 'PO')])
        c += nino(52, 50, '#111', s=.85) + nino(100, 50, '#111', '#5a3b22', .85)
        c += '<text x="74" y="66" font-size="16" class="emo" text-anchor="middle">👏</text>'
    return f'<svg class="ilus" viewBox="0 0 150 92">{c}</svg>'

def pagina(pack, n, total, titulo, sub, cuerpo, materia, tipo, nombre=True, inst=''):
    nom = '<div class="nom">Nombre: <span></span> Fecha: <span class="c"></span></div>' if nombre else ''
    ins = f'<div class="inst">{inst}</div>' if inst else ''
    etiqueta = pack.replace('&nbsp;/&nbsp;', '·')
    return f'''<div class="pag"><div class="aguayo"></div><div class="cab"><div class="txt"><span class="pill">{etiqueta} · HOJA {n}</span>
<h1>{titulo}</h1><div class="sub">{sub}</div></div>{ilus(tipo)}</div>{nom}{ins}<div class="cuerpo">{cuerpo}</div>
<div class="pie"><span>{materia} &nbsp;|&nbsp; Packs didácticos · pdcfaster.com</span><b>Hoja {n} de {total}</b></div></div>'''

def doc(nombre, paginas, horizontal=False):
    w, h = ('11in', '8.5in') if horizontal else ('8.5in', '11in')
    css = CSS % {'orient': 'landscape' if horizontal else 'portrait', 'w': w, 'h': h}
    if COLOR:
        css += CSS_COLOR % {}
    html = f'<!doctype html><html lang="es"><meta charset="utf-8"><link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Andika:wght@400;700&display=swap"><style>{css}</style><body>{"".join(paginas)}</body></html>'
    if COLOR:
        html = html.replace('/img/linea/', '/img/color/')
    open(f'{OUT}/{nombre}.html', 'w').write(html)

def registro(filas, grupos, niveles, extra_cols=()):
    th1 = '<tr><th rowspan="2" style="width:26px">N.º</th><th rowspan="2" style="width:30%">ESTUDIANTE</th>'
    th1 += ''.join(f'<th colspan="{len(niveles)}">{g}</th>' for g in grupos)
    th1 += ''.join(f'<th rowspan="2">{c}</th>' for c in extra_cols) + '</tr>'
    th2 = '<tr>' + ''.join(f'<th>{n}</th>' for _ in grupos for n in niveles) + '</tr>'
    tds = ''.join(f'<tr><td style="text-align:center">{i}</td><td></td>' + '<td></td>' * (len(grupos) * len(niveles) + len(extra_cols)) + '</tr>' for i in range(1, filas + 1))
    return f'<table class="reg">{th1}{th2}{tds}</table>'

def curso_linea():
    return '<div class="nom" style="margin:6px 0 4px">Curso: <span class="c"></span> Docente: <span></span> Fecha: <span class="c"></span></div>'

# ------------------------------------------------------------------ PACK 2
P2 = 'PACK 2 &nbsp;/&nbsp; LEO, REPITO Y ACTÚO'
M2 = 'COMUNICACIÓN Y LENGUAJES · 1.º a 4.º'
T2 = 6

lulu = [('Lulu es una llama.', 4), ('Lulu vive en el cerro.', 9), ('Lulu come pasto.', 12), ('Un día Lulu ve la nieve.', 18),
        ('—¡Qué frío! —dice Lulu.', 22), ('Lulu baja a la casa de Ana.', 29), ('Ana le da su chompa.', 34)]
llama_svg = '''<svg viewBox="0 0 120 130" style="width:150px;height:160px;flex:none"><g fill="none" stroke="#111" stroke-width="2.4" stroke-linejoin="round" stroke-linecap="round">
<path d="M30 120V78q-6-30 8-34l2-26q-6-8 0-14l6 8 6-8q4 8-2 14l2 30q30-6 50 4 10 8 6 30v38M44 120v-28M84 120v-30M96 120v-34"/>
<circle cx="44" cy="30" r="1.8" fill="#111"/><path d="M36 50q10 8 22 0l-2 10q-8 4-18 0z" stroke="#111"/></g></svg>'''
estrellas = ''.join(f'<div style="text-align:center;flex:1"><svg viewBox="0 0 40 40" style="width:46px;height:46px"><path d="M20 3l5 11 12 1-9 8 3 12-11-6-11 6 3-12-9-8 12-1z" fill="none" stroke="#111" stroke-width="2"/></svg><div style="font-size:11px">{t}</div></div>'
                    for t in ['Escucho', 'Leo en coro', 'Leo con mi pareja', 'Leo solo', 'Leo en casa'])
h1 = pagina(P2, 1, T2, 'La llama Lulu', 'Texto para 1.º y 2.º · 34 palabras', f'''
<div class="tarj" style="display:flex;gap:18px;align-items:center;flex:1">
<div style="flex:1">{''.join(f'<div style="display:flex;justify-content:space-between;align-items:baseline;font-size:27px;line-height:2.05"><span>{t}</span><span style="font-size:14px;color:#111;font-weight:700">{n}</span></div>' for t, n in lulu)}</div>
{pic('llama', '🦙', 150)}</div>
<div class="tarj"><div class="leyenda">CADA VEZ QUE LO LEO, PINTO UNA ESTRELLA</div><div style="display:flex">{estrellas}</div></div>''',
            M2, 'lectura', inst='Los números de la derecha cuentan las palabras: así sabes cuántas leíste en un minuto.')

guion = [('Narrador 1', '📖', 'En lo alto del cerro vivía un zorro que quería volar.'),
         ('Zorro', '🦊', '¡Cóndor, enséñame a volar!'),
         ('Cóndor', '🦅', 'Para volar se necesitan alas, y tú tienes patas muy rápidas.'),
         ('Narrador 2', '📖', 'El zorro pensó un rato.'),
         ('Zorro', '🦊', 'Entonces tú vuelas y yo corro. ¿Quién llega primero al lago?'),
         ('Narrador 1', '📖', 'El cóndor llegó primero, pero esperó a su amigo.'),
         ('Cóndor', '🦅', 'Cada uno tiene su manera de llegar.'),
         ('Narrador 2', '📖', 'Y desde ese día fueron amigos.')]
h2 = pagina(P2, 2, T2, 'El zorro y el cóndor', 'Guion de teatro de lectores para 3.º y 4.º · 4 personajes', f'''
<div class="tarj" style="display:flex;flex-direction:column;gap:9px">{''.join(f'<div style="display:flex;gap:10px;align-items:flex-start"><span style="width:34px;flex:none">{pic({'🦊': 'zorro', '🦅': 'condor'}.get(e, 'libro'), e, 26)}</span><div style="font-size:16px;line-height:1.35"><b style="color:#111">{p}:</b> {t}</div></div>' for p, e, t in guion)}</div>
<div class="tarj"><div class="leyenda">CÓMO LO PRACTICAMOS</div><div style="display:grid;grid-template-columns:repeat(4,1fr);gap:8px;font-size:14px">
{''.join(f'<div><b style="color:#111">{i}.</b> {t}</div>' for i, t in enumerate(['Subrayo mi parte con color.', 'La leo en silencio dos veces.', 'La ensayo con mi grupo.', 'La presento con voz de personaje.'], 1))}</div></div>
<div class="tarj"><div class="leyenda">MI PERSONAJE ES:</div><div style="display:flex;gap:28px;font-size:13px">{''.join(f'<span>☐ {p}</span>' for p in ['Narrador 1', 'Narrador 2', 'Zorro', 'Cóndor'])}</div></div>''',
            M2, 'lectura', inst='Lee las líneas de tu personaje. Respeta los signos: ¡ ! y ¿ ? cambian la voz.')

dias = ['Lunes', 'Martes', 'Miércoles', 'Jueves', 'Viernes']
filas_g = ''.join(f'<tr><td style="font-size:10px;color:#222;text-align:right;padding-right:6px;border:none;width:30px">{v}</td>' + '<td style="border:1px solid #666"></td>' * 5 + '</tr>' for v in range(100, 0, -10))
h3 = pagina(P2, 3, T2, 'Mi gráfico de lectura', 'Pinto cuántas palabras leí en un minuto', f'''
<div class="tarj" style="font-size:14px;font-weight:700">Mi meta esta semana: ______ palabras por minuto &nbsp;&nbsp; <img src="file://{LIN}cohete.jpg" style="width:40px;height:40px;object-fit:contain"></div>
<div class="tarj" style="flex:1;display:flex;flex-direction:column">
<table style="border-collapse:collapse;width:100%;flex:1;height:100%">{filas_g}
<tr><td style="border:none"></td>{''.join(f'<td style="border:none;text-align:center;font-size:14px;font-weight:700;padding-top:6px">{d}</td>' for d in dias)}</tr>
<tr><td style="border:none"></td>{''.join('<td style="border:none;text-align:center;font-size:11px;padding-top:4px">____ pal.</td>' for d in dias)}</tr></table></div>''',
            M2, 'lectura', inst='Tu pareja cuenta las palabras con el reloj. Pinta la columna del día hasta ese número.')

caras = ''.join(f'<img src="file://{LIN}{c}.jpg" style="width:30px;height:30px;margin-left:8px;vertical-align:middle">' for c in ['feliz', 'tranquilo', 'triste'])
tarjeta = f'''<div class="tarj corte" style="flex:1"><div class="leyenda">PAREJA LECTORA · Escucho a: ______________________</div>
{''.join(f'<div style="display:flex;justify-content:space-between;font-size:13px;margin:7px 0"><span>{q}</span><span>{caras}</span></div>' for q in ['¿Leyó sin saltarse palabras?', '¿Respetó los puntos y las comas?', '¿Leyó con voz de personaje?'])}
<div style="font-size:13px;margin-top:8px">Leyó <b>______</b> palabras en un minuto.</div><div style="font-size:13px;margin-top:8px">Le digo algo bonito: ______________________________________</div></div>'''
h4 = pagina(P2, 4, T2, 'Tarjeta de la pareja lectora', 'Cuatro tarjetas para recortar', '<div style="display:grid;grid-template-columns:1fr 1fr;grid-template-rows:1fr 1fr;gap:10px;flex:1">' + tarjeta * 4 + '</div>', M2, 'lectura', nombre=False,
            inst='Mientras tu pareja lee, escucha con atención y marca una carita en cada pregunta.')

zorro = '''<svg viewBox="0 0 200 200" style="height:300px"><g fill="none" stroke="#111" stroke-width="3" stroke-linejoin="round">
<path d="M30 20 L70 70 L130 70 L170 20 L160 110 Q150 150 100 185 Q50 150 40 110 Z"/><path d="M45 40 L65 68M155 40 L135 68" stroke-width="2"/>
<path d="M70 130 Q100 150 130 130" /><ellipse cx="100" cy="160" rx="10" ry="7" fill="#111"/>
<ellipse cx="72" cy="100" rx="15" ry="10" stroke-dasharray="5 4"/><ellipse cx="128" cy="100" rx="15" ry="10" stroke-dasharray="5 4"/>
<circle cx="14" cy="105" r="5"/><circle cx="186" cy="105" r="5"/></g></svg>'''
condor = '''<svg viewBox="0 0 200 200" style="height:300px"><g fill="none" stroke="#111" stroke-width="3" stroke-linejoin="round">
<path d="M40 70 Q100 0 160 70 L160 120 Q100 135 40 120 Z"/><path d="M85 112 Q100 120 115 112 L112 150 Q100 175 92 150 Z"/><path d="M100 150 q6 10 -2 18"/>
<path d="M40 120 Q30 160 60 180 Q100 195 140 180 Q170 160 160 120" stroke-dasharray="2 6" stroke-width="4"/>
<ellipse cx="72" cy="88" rx="15" ry="10" stroke-dasharray="5 4"/><ellipse cx="128" cy="88" rx="15" ry="10" stroke-dasharray="5 4"/>
<circle cx="24" cy="95" r="5"/><circle cx="176" cy="95" r="5"/></g></svg>'''
h5 = pagina(P2, 5, T2, 'Máscaras de los personajes', 'Zorro y cóndor para colorear y recortar', f'''
<div style="display:flex;gap:12px;flex:1"><div class="tarj corte" style="flex:1;text-align:center">{zorro}<div style="font-weight:700">ZORRO</div></div>
<div class="tarj corte" style="flex:1;text-align:center">{condor}<div style="font-weight:700">CÓNDOR</div></div></div>
<div class="tarj" style="font-size:14px">Los ojos van recortados por la línea punteada. En los círculos de los costados pasa un elástico o una lana. El collar del cóndor se pinta de blanco.</div>''',
            M2, 'lectura', nombre=False, inst='Colorea, recorta por el borde y usa tu máscara el día de la presentación.')
doc('p2-01-la-llama-lulu', [h1]); doc('p2-02-guion-zorro-condor', [h2]); doc('p2-03-grafico-lectura', [h3])
doc('p2-04-tarjeta-pareja', [h4]); doc('p2-05-mascaras', [h5])

h6 = pagina(P2, 6, T2, 'Registro de lectura fluida', 'Lista de cotejo · 35 estudiantes · palabras por minuto', curso_linea() +
            '<div class="leyenda">Meta orientativa de mi curso: ______ palabras por minuto &nbsp;&nbsp; L = Logrado · EP = En proceso · NL = No logrado</div>' +
            registro(35, ['Lectura con expresión', 'Respeta la puntuación'], ['L', 'EP', 'NL'], ['Pal./min lunes', 'Pal./min viernes', 'Avance']),
            M2, 'lectura', nombre=False)
doc('p2-06-registro', [h6], horizontal=True)

# ------------------------------------------------------------------ PACK 3
P3 = 'PACK 3 &nbsp;/&nbsp; RINCONES DE JUEGO-TRABAJO'
M3 = 'EDUCACIÓN INICIAL · 1.º y 2.º'
T3 = 6
rincones = [('CONSTRUCCIÓN', 'bloques', '#111'), ('ARTE', 'paleta', '#111'), ('BIBLIOTECA', 'libros', '#111'), ('CASITA', 'cocinita', '#111')]
cartel = lambda n, e, c: f'<div class="tarj corte" style="flex:1;display:flex;flex-direction:column;align-items:center;justify-content:center;border-color:{c};border-width:3px"><img src="file://{LIN}{e}.jpg" style="width:3.4in;height:2.55in;object-fit:contain"><div style="font-size:44px;font-weight:900;color:{c};letter-spacing:.04em">{n}</div></div>'
h1a = pagina(P3, 1, T3, 'Carteles de los rincones', 'Parte 1 de 2 · Construcción y Arte', cartel(*rincones[0]) + cartel(*rincones[1]), M3, 'rincones', nombre=False,
             inst='Recorta y pega cada cartel a la altura de los ojos de los niños.')
h1b = pagina(P3, 1, T3, 'Carteles de los rincones', 'Parte 2 de 2 · Biblioteca y Casita', cartel(*rincones[2]) + cartel(*rincones[3]), M3, 'rincones', nombre=False,
             inst='Recorta y pega cada cartel a la altura de los ojos de los niños.')
doc('p3-01-carteles-rincones', [h1a, h1b])

cols = ''.join(f'<div class="tarj" style="flex:1;display:flex;flex-direction:column;gap:8px;align-items:center;border-color:{c};border-width:2px"><img src="file://{LIN}{e}.jpg" style="width:72px;height:72px;object-fit:contain"><div style="font-weight:900;color:{c};font-size:14px">{n}</div>' +
               '<div style="width:86px;height:58px;border:1.5px dashed #444;border-radius:8px"></div>' * 6 + '</div>' for n, e, c in rincones)
h2 = pagina(P3, 2, T3, '¿Dónde juego hoy?', 'Tablero de elección · cada niño pega su ficha debajo de un rincón', f'<div style="display:flex;gap:10px;flex:1">{cols}</div>',
            M3, 'rincones', nombre=False, inst='En la ronda de la mañana, cada niño elige un rincón y pega su ficha. Máximo 6 por rincón.')
doc('p3-02-donde-juego-hoy', [h2], horizontal=True)

guarda = '<svg viewBox="0 0 200 14" preserveAspectRatio="none" style="width:100%;height:12px"><path d="' + ''.join(f'M{x} 12 h6 v-4 h6 v-4 h6 v4 h6 v4 h6 ' for x in range(0, 200, 30)) + '" fill="none" stroke="#111" stroke-width="1.5"/></svg>'
ficha = f'<div class="tarj corte" style="display:flex;flex-direction:column;gap:6px;padding:8px">{guarda}<div style="display:flex;gap:8px;align-items:center"><div style="width:62px;height:72px;border:1.5px solid #444;border-radius:8px;font-size:13px;color:#333;display:flex;align-items:center;justify-content:center;text-align:center">foto o<br>dibujo</div><div style="flex:1;border-bottom:1.5px solid #444;height:40px"></div></div>{guarda}</div>'
h3 = pagina(P3, 3, T3, 'Fichas con mi nombre', '12 fichas para recortar', f'<div style="display:grid;grid-template-columns:repeat(3,1fr);gap:10px">{ficha * 12}</div>',
            M3, 'rincones', nombre=False, inst='La maestra o el maestro escribe el nombre. El niño pega su foto o se dibuja, y pinta la guarda.')
doc('p3-03-fichas-nombre', [h3])

normas = [('compartimos', 'COMPARTIMOS'), ('guardamos', 'GUARDAMOS'), ('bajito', 'HABLAMOS BAJITO'), ('ayudamos', 'NOS AYUDAMOS')]
h4 = pagina(P3, 4, T3, 'Las normas de los rincones', 'Cuatro normas con dibujos, para pegar en el aula',
            '<div style="display:grid;grid-template-columns:1fr 1fr;gap:12px;flex:1">' + ''.join(f'<div class="tarj" style="display:flex;flex-direction:column;align-items:center;justify-content:center;gap:10px"><img src="file://{LIN}{e}.jpg" style="width:2.6in;height:2.6in;object-fit:contain"><div style="font-size:24px;font-weight:900;color:#111">{t}</div></div>' for e, t in normas) + '</div>',
            M3, 'rincones', nombre=False, inst='Lean juntos cada norma señalando el dibujo, antes de ir a los rincones.')
doc('p3-04-normas', [h4])

h5 = pagina(P3, 5, T3, 'Lo que hice hoy', 'Dibujo lo que hice en mi rincón', '''
<div class="tarj" style="flex:1;border-width:2px"><div class="leyenda">MI DIBUJO</div></div>
<div class="tarj"><div class="leyenda">¿CÓMO ME SENTÍ? (PINTO UNA)</div><div style="display:flex;justify-content:space-around">''' +
            ''.join(f'<div style="text-align:center">{pic(k, e, 64)}<div style="font-size:14px">{t}</div></div>' for k, e, t in [('alegre', '😄', 'feliz'), ('tranquilo', '😌', 'tranquilo'), ('triste', '😢', 'triste')]) +
            '''</div></div><div class="tarj"><div class="leyenda">LO QUE ME CONTÓ (LO ESCRIBE LA MAESTRA O EL MAESTRO)</div>
<div style="border-bottom:1px solid #666;height:26px"></div><div style="border-bottom:1px solid #666;height:26px"></div></div>''',
            M3, 'rincones', inst='Mi rincón fue: ☐ Construcción &nbsp; ☐ Arte &nbsp; ☐ Biblioteca &nbsp; ☐ Casita')
doc('p3-05-lo-que-hice-hoy', [h5])

h6 = pagina(P3, 6, T3, 'Registro de observación', 'Rincones de juego-trabajo · 30 estudiantes · dos niveles', curso_linea() +
            '<div class="leyenda">EP = En proceso · L = Logrado &nbsp;(en Inicial se usan solo estos dos niveles)</div>' +
            registro(30, ['Motriz', 'Pensamiento y lenguaje', 'Socioafectiva'], ['EP', 'L'], ['Observaciones']),
            M3, 'rincones', nombre=False)
doc('p3-06-registro', [h6], horizontal=True)

# ------------------------------------------------------------------ PACK 4
P4 = 'PACK 4 &nbsp;/&nbsp; JUEGOS DE SONIDOS'
M4 = 'INICIAL 2.º y PRIMARIA 1.º'
T4 = 6
silabas = [('sol', '☀️', 1), ('pan', '🍞', 1), ('flor', '🌸', 1), ('luz', '💡', 1), ('casa', '🏠', 2), ('papa', '🥔', 2), ('silla', '🪑', 2), ('llama', '🦙', 2),
           ('perro', '🐶', 2), ('gato', '🐱', 2), ('taza', '☕', 2), ('luna', '🌙', 2), ('oso', '🐻', 2), ('árbol', '🌳', 2), ('pelota', '⚽', 3), ('zapato', '👟', 3),
           ('ventana', '🪟', 3), ('tomate', '🍅', 3), ('plátano', '🍌', 3), ('conejo', '🐰', 3), ('mariposa', '🦋', 4), ('bicicleta', '🚲', 4), ('elefante', '🐘', 4), ('chocolate', '🍫', 4)]
def carta_sil(p, e, n):
    circ = '<span style="display:inline-block;width:18px;height:18px;border:2px solid #111;border-radius:50%;margin:0 3px"></span>' * n
    return f'<div class="tarj corte" style="display:flex;flex-direction:column;align-items:center;justify-content:center;gap:4px;padding:8px">{pic(p, e, 76)}<div>{circ}</div><div style="font-size:13px;color:#333">{p}</div></div>'
grid = lambda items: f'<div style="display:grid;grid-template-columns:repeat(3,1fr);grid-auto-rows:1fr;gap:10px;flex:1">{items}</div>'
doc('p4-01-tarjetas-silabas', [pagina(P4, 1, T4, 'Tarjetas para aplaudir', f'Parte {k + 1} de 2 · un círculo por cada aplauso',
                                      grid(''.join(carta_sil(*s) for s in silabas[k * 12:(k + 1) * 12])), M4, 'sonidos', nombre=False,
                                      inst='Muestra la tarjeta, digan la palabra aplaudiendo y pinten un círculo por cada aplauso. La palabra pequeña es para el adulto.') for k in range(2)])

pares = [('gato', '🐱', 'pato', '🦆'), ('sol', '☀️', 'caracol', '🐌'), ('casa', '🏠', 'taza', '☕'), ('pera', '🍐', 'escalera', '🪜'), ('foca', '🦭', 'boca', '👄'), ('cama', '🛏️', 'rama', '🌿'),
         ('león', '🦁', 'camión', '🚚'), ('pez', '🐟', 'nuez', '🌰'), ('flor', '🌸', 'tambor', '🥁'), ('rana', '🐸', 'campana', '🔔'), ('pino', '🌲', 'pepino', '🥒'), ('ratón', '🐭', 'botón', '🔘')]
carta = lambda p, e: f'<div class="tarj corte" style="display:flex;flex-direction:column;align-items:center;justify-content:center;padding:8px">{pic(p, e, 84)}<div style="font-size:13px;color:#333">{p}</div></div>'
doc('p4-02-rimas-memoria', [pagina(P4, 2, T4, 'Memoria de rimas', f'Parte {k + 1} de 2 · 6 pares que riman',
                                   grid(''.join(carta(a, b) + carta(c, d) for a, b, c, d in pares[k * 6:(k + 1) * 6])), M4, 'sonidos', nombre=False,
                                   inst='Recorta, pon las tarjetas boca abajo y busquen las parejas que suenan igual al final: gato y pato.') for k in range(2)])

cara = lambda e, p: f'<div style="width:1.85in;height:1.85in;border:2px solid #111;display:flex;flex-direction:column;align-items:center;justify-content:center">{pic(p, e, 80)}<div style="font-size:13px;color:#333">{p}</div></div>'
pest = '<div style="width:1.85in;height:.4in;border:1.5px dashed #444;border-radius:0 0 14px 14px;font-size:13px;color:#333;text-align:center;line-height:.4in">pegar</div>'
vacio = '<div style="width:1.85in;height:1.85in"></div>'
caras6 = [('🐒', 'mono'), ('☀️', 'sol'), ('🦆', 'pato'), ('🌙', 'luna'), ('🐻', 'oso'), ('🦭', 'foca')]
red = f'''<div style="display:grid;grid-template-columns:repeat(4,1.85in);justify-content:center">
{vacio}{cara(*caras6[0])}{vacio}{vacio}
{cara(*caras6[1])}{cara(*caras6[2])}{cara(*caras6[3])}{cara(*caras6[4])}
{vacio}{cara(*caras6[5])}{vacio}{vacio}
{vacio}{pest}{vacio}{vacio}</div>'''
doc('p4-03-dado-sonidos', [pagina(P4, 3, T4, 'El dado de los sonidos', 'Recorta, dobla y pega para armar el cubo', red, M4, 'sonidos', nombre=False,
                                  inst='Tiren el dado y digan otra palabra que empiece igual: «mono... mamá».')])

aplausos = [('sol', '☀️'), ('papa', '🥔'), ('pelota', '⚽'), ('mariposa', '🦋'), ('pan', '🍞'), ('casa', '🏠'), ('zapato', '👟'), ('bicicleta', '🚲')]
manos = '<span style="display:inline-block;width:34px;height:34px;border:2px dashed #444;border-radius:50%;margin:0 4px;vertical-align:middle"></span>' * 4
h4 = pagina(P4, 4, T4, '¿Cuántos aplausos?', 'Pinto un círculo por cada aplauso',
            '<div style="display:grid;grid-template-columns:1fr 1fr;gap:10px;flex:1">' + ''.join(f'<div class="tarj" style="display:flex;align-items:center;gap:10px">{pic(p, e, 60)}<div><div style="font-size:13px;color:#333">{p}</div>{manos}</div></div>' for p, e in aplausos) + '</div>',
            M4, 'sonidos', inst='Para el adulto: diga la palabra en voz alta y aplaudan juntos. Luego el niño pinta.')
doc('p4-04-cuantos-aplausos', [h4])

izq = [('m', 'mono', '🐒'), ('s', 'sol', '☀️'), ('p', 'pato', '🦆'), ('l', 'luna', '🌙'), ('f', 'foca', '🦭'), ('g', 'gato', '🐱')]
der = [('flor', '🌸'), ('gallina', '🐔'), ('mano', '✋'), ('lápiz', '✏️'), ('silla', '🪑'), ('pelota', '⚽')]
filas = ''.join(f'''<div style="display:flex;justify-content:space-between;align-items:center"><div class="tarj" style="display:flex;align-items:center;gap:12px;width:2.3in">{pic(p, e, 54)}<span style="font-size:30px;font-weight:700;color:#111">{l}</span><span style="width:12px;height:12px;background:#111;border-radius:50%;margin-left:auto"></span></div>
<div class="tarj" style="display:flex;align-items:center;gap:12px;width:2.3in"><span style="width:12px;height:12px;background:#111;border-radius:50%"></span>{pic(p2, e2, 54)}<span style="font-size:13px;color:#333">{p2}</span></div></div>'''
                for (l, p, e), (p2, e2) in zip(izq, der))
doc('p4-05-une-sonido-inicial', [pagina(P4, 5, T4, 'Une los que empiezan igual', 'Para 1.º de Primaria · con la letra inicial', f'<div style="display:flex;flex-direction:column;justify-content:space-between;flex:1">{filas}</div>', M4, 'sonidos',
                                        inst='Di el nombre de cada dibujo. Une con una línea los que empiezan con el mismo sonido.')])

h6 = pagina(P4, 6, T4, 'Registro de conciencia fonológica', 'Lista de cotejo · 30 estudiantes', curso_linea() +
            '<div class="leyenda">L = Logrado · EP = En proceso · NL = No logrado &nbsp;(en Inicial marque solo EP o L)</div>' +
            registro(30, ['Separa sílabas aplaudiendo', 'Reconoce rimas', 'Identifica el sonido inicial'], ['L', 'EP', 'NL'], ['Observaciones']),
            M4, 'sonidos', nombre=False)
doc('p4-06-registro', [h6], horizontal=True)
for _f in ('etapa2.py', 'pack1.py', 'etapa3.py', 'etapa4.py', 'guias.py'):
    exec(open(os.path.dirname(os.path.abspath(__file__)) + '/' + _f).read())
print('ok')
