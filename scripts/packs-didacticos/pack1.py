# ------------------------------------------------------------------ PACK 1 · La tiendita del curso
# Rehecho en el estilo «Para colorear» a partir de las 8 hojas del dueño (mismos textos y números).
# Se ejecuta desde generar.py: usa pagina(), doc(), registro(), curso_linea() y LIN.
P1 = 'PACK 1 &nbsp;/&nbsp; LA TIENDITA DEL CURSO'
M1 = 'MATEMÁTICA · PRIMARIA 3.º &nbsp;·&nbsp; Dinero didáctico, sin valor comercial'
T1 = 8

PALABRAS = {10: 'DIEZ', 20: 'VEINTE', 50: 'CINCUENTA', 100: 'CIEN', 200: 'DOSCIENTOS'}
import math
# Dinero de juego que se parezca a dinero de verdad (marco, viñeta, roseta, números en las
# esquinas, monedas con canto estriado) para que el niño lo trate como dinero, pero con diseño
# propio y la leyenda «sin valor comercial»: no imita ningún billete del BCB. Un animal de
# Bolivia por valor ayuda a reconocerlos sin leer el número.
ANIMAL = {10: ('llama-cara', 'Llama'), 20: ('condor', 'Cóndor'), 50: ('zorro', 'Zorro andino'), 100: ('picaflor', 'Picaflor'), 200: ('oso', 'Jucumari')}
TONO = {10: ('#2f6fbf', '#e4eefa'), 20: ('#d9701c', '#fdecd9'), 50: ('#7b3fa0', '#efe3f6'), 100: ('#c62f3a', '#fbe2e3'), 200: ('#8a5a2b', '#f3e8da')}
def _onda(cx, cy, R, a, k, fase, pasos=240):
    pts = []
    for i in range(pasos + 1):
        t = 2 * math.pi * i / pasos
        r = R + a * math.sin(k * t + fase)
        pts.append(f'{cx + r * math.cos(t):.1f},{cy + r * math.sin(t) * .92:.1f}')
    return 'M' + ' L'.join(pts) + 'Z'
def roseta(cx, cy, R, tinta, n=7, k=12):
    return ''.join(f'<path d="{_onda(cx, cy, R, R * .16, k, j * 2 * math.pi / n / k * 2)}" fill="none" stroke="{tinta}" stroke-width=".45"/>' for j in range(n))
def _franja(x0, x1, y, amp, per, fase):
    xs = [x0 + i * 2 for i in range(int((x1 - x0) / 2) + 1)]
    return 'M' + ' L'.join(f'{x:.1f},{y + amp * math.sin((x - x0) / per * 2 * math.pi + fase):.1f}' for x in xs)
def billete(v):
    img, nom = ANIMAL[v]
    fuerte, claro = TONO[v] if COLOR else ('#111', '#fff')
    fino = fuerte if COLOR else '#8a8a8a'
    ondas = ''.join(f'<path d="{_franja(14, 346, y, 2.2, 22, y * .7)}" fill="none" stroke="{fino}" stroke-width=".35" opacity=".55"/>' for y in range(20, 132, 6))
    marco = ''.join(f'<path d="{_franja(9, 351, yy, 1.6, 9, f)}" fill="none" stroke="{fino}" stroke-width=".5"/>' for yy in (8.5, 141.5) for f in (0, math.pi))
    serie = f'{chr(65 + [10, 20, 50, 100, 200].index(v))} {v * 37 % 9000 + 1000:05d}'
    return f'''<div class="corte" style="border-radius:12px;padding:3px;display:flex;min-height:0"><svg viewBox="0 0 360 150" style="width:100%;height:100%;display:block" preserveAspectRatio="xMidYMid meet">
<defs><clipPath id="vi{v}"><ellipse cx="74" cy="72" rx="44" ry="52"/></clipPath></defs>
<rect x="2" y="2" width="356" height="146" rx="9" fill="{claro}" stroke="{fuerte}" stroke-width="2.4"/>
{marco}<rect x="13" y="13" width="334" height="124" rx="5" fill="none" stroke="{fuerte}" stroke-width="1"/>
{ondas}
<ellipse cx="74" cy="72" rx="49" ry="57" fill="#fff" stroke="{fuerte}" stroke-width="1.6"/>{roseta(74, 72, 52, fino, 5, 16)}
<ellipse cx="74" cy="72" rx="44" ry="52" fill="#fff" stroke="{fuerte}" stroke-width="1"/>
<image href="file://{LIN}{img}.jpg" x="30" y="24" width="88" height="88" clip-path="url(#vi{v})" preserveAspectRatio="xMidYMid meet"/>
<rect x="40" y="114" width="68" height="13" rx="6.5" fill="#fff" stroke="{fuerte}" stroke-width="1"/><text x="74" y="123.8" font-size="8.5" font-weight="700" text-anchor="middle" fill="#111">{nom}</text>
<circle cx="303" cy="78" r="33" fill="#fff" stroke="{fuerte}" stroke-width="1"/>{roseta(303, 78, 26, fino, 7, 12)}
<circle cx="303" cy="78" r="17" fill="#fff" stroke="{fuerte}" stroke-width="1"/><text x="303" y="{85 if v < 100 else 84}" font-size="{20 if v < 100 else 15}" font-weight="700" text-anchor="middle" fill="{fuerte}">{v}</text>
<text x="196" y="34" font-size="10" font-weight="700" text-anchor="middle" letter-spacing="1.1" fill="#111">BANCO DE LA TIENDITA</text>
<text x="196" y="45" font-size="7.5" font-weight="700" text-anchor="middle" letter-spacing="2" fill="#111">DEL CURSO</text>
<text x="198" y="88" font-size="{38 if v < 100 else 33}" font-weight="700" text-anchor="middle" fill="{fuerte}" stroke="#fff" stroke-width=".8" paint-order="stroke">Bs {v}</text>
<text x="196" y="104" font-size="9.5" font-weight="700" text-anchor="middle" letter-spacing=".6" fill="#111">{PALABRAS[v]} BOLIVIANOS</text>
<text x="203" y="128" font-size="6.6" font-weight="700" text-anchor="middle" letter-spacing=".5" fill="#111">DINERO DIDÁCTICO · SIN VALOR COMERCIAL</text>
<text x="340" y="31" font-size="15" font-weight="700" text-anchor="end" fill="{fuerte}">{v}</text>
<text x="340" y="131" font-size="7" text-anchor="end" fill="{'#c62f3a' if COLOR else '#111'}" letter-spacing=".8">{serie}</text>
</svg></div>'''
def moneda(v):
    canto = ''.join(f'<line x1="{50 + 44.5 * math.cos(i * math.pi / 45):.2f}" y1="{50 + 44.5 * math.sin(i * math.pi / 45):.2f}" x2="{50 + 48 * math.cos(i * math.pi / 45):.2f}" y2="{50 + 48 * math.sin(i * math.pi / 45):.2f}" stroke="#555" stroke-width=".7"/>' for i in range(90))
    plata, oro = ('url(#pl)', 'url(#or)') if COLOR else ('#fff', '#fff')
    centro = oro if v == 5 else plata
    grad = '<radialGradient id="pl" cx="35%" cy="30%" r="80%"><stop offset="0" stop-color="#ffffff"/><stop offset=".55" stop-color="#d4d6dc"/><stop offset="1" stop-color="#9da1ab"/></radialGradient><radialGradient id="or" cx="35%" cy="30%" r="80%"><stop offset="0" stop-color="#fff4c2"/><stop offset=".55" stop-color="#ecc75a"/><stop offset="1" stop-color="#b8862a"/></radialGradient>' if COLOR else ''
    corte = '#d9622b' if COLOR else '#111'
    estrellas = ''.join(f'<text x="{50 + 35 * math.cos(a):.1f}" y="{51.8 + 35 * math.sin(a):.1f}" font-size="5" text-anchor="middle" fill="#333">★</text>' for a in (math.pi, 0))
    return f'''<svg viewBox="0 0 100 100" style="width:1.22in;height:1.22in;display:block;margin:auto"><defs>{grad}<path id="ar{v}" d="M 17 50 A 33 33 0 0 1 83 50"/><path id="ab{v}" d="M 12 50 A 38 38 0 0 0 88 50"/></defs>
<circle cx="50" cy="50" r="49.3" fill="none" stroke="{corte}" stroke-width="1" stroke-dasharray="3 2.2"/>
<circle cx="50" cy="50" r="48" fill="{plata}" stroke="#111" stroke-width="1.4"/>{canto}
<circle cx="50" cy="50" r="44.5" fill="{plata}" stroke="#111" stroke-width=".9"/>
<circle cx="50" cy="50" r="{29 if v == 5 else 41}" fill="{centro}" stroke="#111" stroke-width="{1 if v == 5 else .5}" {'' if v == 5 else 'stroke-dasharray="1 1.6"'}/>
<text font-size="6.4" font-weight="700" letter-spacing=".6" fill="#111"><textPath href="#ar{v}" startOffset="50%" text-anchor="middle">TIENDITA DEL CURSO</textPath></text>
<text font-size="5.2" font-weight="700" letter-spacing=".4" fill="#111"><textPath href="#ab{v}" startOffset="50%" text-anchor="middle">SIN VALOR COMERCIAL</textPath></text>
{estrellas}<text x="50" y="57" font-size="30" font-weight="700" text-anchor="middle" fill="#111">{v}</text>
<text x="50" y="68" font-size="9" font-weight="700" text-anchor="middle" fill="#111">Bs</text></svg>'''
h1a = pagina(P1, 1, T1, 'Mi dinero para jugar', 'Billetes recortables · Parte 1 de 2',
    '<div style="display:grid;grid-template-columns:1fr 1fr;gap:8px 10px;flex:1;grid-auto-rows:1fr;min-height:0">' + ''.join(billete(v) for v in [10, 10, 20, 20, 50, 50, 100, 100, 200, 200]) + '</div>',
    M1, 'tiendita', nombre=False, inst='Recorta por las líneas punteadas. Pinta tus billetes y guarda todas tus piezas en un sobre.')
h1b = pagina(P1, 1, T1, 'Mi dinero para jugar', 'Monedas recortables · Parte 2 de 2',
    '<div style="display:grid;grid-template-columns:repeat(5,1fr);gap:12px;flex:1">' + ''.join(moneda(v) for v in [1] * 10 + [2] * 5 + [5] * 5) + '</div>',
    M1, 'tiendita', nombre=False, inst='Recorta las monedas. Diez monedas de Bs 1 valen lo mismo que un billete de Bs 10.')
doc('p1-01-dinero-recortable', [h1a, h1b])

cdu = lambda l, n, v: f'<div class="tarj" style="flex:1;display:flex;flex-direction:column;gap:6px;text-align:center"><div style="font-size:54px;font-weight:700;line-height:1">{l}</div><div style="font-size:15px;font-weight:700">{n}</div><div style="font-size:13px">Cada grupo vale {v}</div><div style="flex:1;border:2px dashed #111;border-radius:10px;min-height:2.3in"></div><div style="font-size:14px">Cantidad de grupos: ____</div></div>'
h2 = pagina(P1, 2, T1, 'Construyo números', 'C = centenas · D = decenas · U = unidades', f'''
<div class="tarj" style="font-size:20px">Mi número es: <span style="display:inline-block;width:2in;border-bottom:2.5px solid #111"></span></div>
<div style="display:flex;gap:10px">{cdu("C", "CENTENAS", 100)}{cdu("D", "DECENAS", 10)}{cdu("U", "UNIDADES", 1)}</div>
<div class="tarj" style="font-size:18px;line-height:1.8">Descompongo mi número:<br>______ centenas + ______ decenas + ______ unidades</div>
<div style="display:flex;gap:10px"><div class="tarj" style="flex:1;font-size:16px;text-align:center;font-weight:700">10 unidades = 1 decena</div><div class="tarj" style="flex:1;font-size:16px;text-align:center;font-weight:700">10 decenas = 1 centena</div></div>
<div class="tarj" style="font-size:18px">Anterior: ____________ &nbsp;&nbsp;&nbsp; Siguiente: ____________</div>''',
    M1, 'tiendita', inst='Forma un número con dinero, fichas o dibujos. Dibuja los grupos en cada columna.')
doc('p1-02-tablero-cdu', [h2])

def problema(n, texto, preg, op):
    return f'''<div class="tarj" style="padding:10px 14px"><div style="display:flex;gap:10px;align-items:baseline"><span class="pill" style="font-size:15px">{n}</span>
<div style="font-size:16px"><b>{texto}</b> {preg}</div></div>
<div style="display:grid;grid-template-columns:1fr 1.3fr 1fr;gap:8px;margin-top:8px">
<div style="border:2px solid #111;border-radius:10px;padding:6px;font-size:13px"><b>1. TOCO</b><br>Armo, junto o retiro con el dinero.<br>☐ Lo hice</div>
<div style="border:2px solid #111;border-radius:10px;padding:6px;font-size:13px"><b>2. DIBUJO</b> &nbsp;C = □ &nbsp; D = | &nbsp; U = ·<div style="height:.3in"></div></div>
<div style="border:2px solid #111;border-radius:10px;padding:6px;font-size:13px"><b>3. ESCRIBO</b><div style="font-size:20px;font-weight:700;margin-top:4px">{op} = ____</div><div style="margin-top:4px">Respuesta: Bs ____</div></div></div></div>'''
probs3 = [('En la caja hay Bs 124. Ana cobra Bs 53 más.', '¿Cuánto dinero hay ahora?', '124 + 53'),
          ('La tienda vende Bs 232 por la mañana y Bs 46 por la tarde.', '¿Cuánto reúne en total?', '232 + 46'),
          ('Luis tiene Bs 286 y gasta Bs 54 en la tienda.', '¿Cuánto dinero le queda?', '286 − 54'),
          ('En la caja hay Bs 375. Se usan Bs 142 para nuevos productos.', '¿Cuánto dinero queda en la caja?', '375 − 142')]
h3 = pagina(P1, 3, T1, 'Toco, dibujo y escribo', 'Grupo de apoyo · cuatro problemas sin canje',
    ''.join(problema(i, *p) for i, p in enumerate(probs3, 1)), M1, 'tiendita', inst='Usa dinero o fichas. Para dibujar: C = 100, D = 10 y U = 1.')
doc('p1-03-apoyo-sin-canje', [h3])

def columna(n, texto, preg, a, b, signo):
    celda = lambda t='': f'<div style="width:.4in;height:.4in;border:2px solid #111;display:flex;align-items:center;justify-content:center;font-size:19px;font-weight:700">{t}</div>'
    fila = lambda num, s='': '<div style="display:flex;gap:3px;align-items:center"><div style="width:.3in;font-size:22px;font-weight:700;text-align:center">' + s + '</div>' + ''.join(celda(c) for c in str(num)) + '</div>'
    return f'''<div class="tarj" style="display:flex;flex-direction:column;gap:8px;padding:8px 12px"><span class="pill" style="font-size:15px;align-self:flex-start">{n}</span>
<div style="flex:1;font-size:14.5px"><b>{texto}</b><br>{preg}<div style="margin-top:6px">Respuesta: Bs ______</div></div>
<div style="display:flex;flex-direction:column;gap:3px"><div style="display:flex;gap:3px;padding-left:.33in;font-size:12px;font-weight:700">{''.join(f'<div style="width:.4in;text-align:center">{l}</div>' for l in 'CDU')}</div>
<div style="display:flex;gap:3px;padding-left:.33in">{''.join('<div style="width:.4in;height:.22in;border:1.5px dashed #111"></div>' for _ in range(3))}</div>
{fila(a)}{fila(b, signo)}<div style="height:2.5px;background:#111;margin-left:.33in"></div>{fila('   ')}</div></div>'''
probs4 = [('Sofía tiene Bs 146 y recibe Bs 78 más para su compra.', '¿Cuánto dinero tiene ahora?', 146, '078', '+'),
          ('La tienda recibió Bs 168 el lunes y Bs 157 el martes.', '¿Cuánto recibió en los dos días?', 168, 157, '+'),
          ('Mateo tiene Bs 252. Compra materiales por Bs 128.', '¿Cuánto dinero le queda?', 252, 128, '−'),
          ('En la caja había Bs 341 y se pagaron Bs 176.', '¿Cuánto dinero quedó?', 341, 176, '−'),
          ('El curso reunió Bs 275 y luego recibió Bs 168 más.', '¿Cuánto dinero reunió en total?', 275, 168, '+')]
h4 = pagina(P1, 4, T1, 'Hago canjes y resuelvo', 'Grupo de consolidación · alineo centenas, decenas y unidades',
    '<div style="display:grid;grid-template-columns:repeat(3,1fr);grid-auto-rows:1fr;gap:10px;flex:1">' + ''.join(columna(i, *p) for i, p in enumerate(probs4, 1)) + '<div class="tarj" style="font-size:17px;display:flex;align-items:center">Al terminar, explica a tu pareja: ¿qué grupo cambiaste y por qué?</div></div>',
    M1, 'tiendita', inst='Anota los canjes en las casillas punteadas de arriba.')
doc('p1-04-problemas-con-canje', [h4])

PROD = [('Mochila', 125, None), ('Juego didáctico', 99, None), ('Estuche', 47, None), ('Cuaderno', 36, 'libro'),
        ('Colores', 28, 'paleta'), ('Pegamento', 17, None), ('Regla', 12, None), ('Lápiz', 5, 'lapiz')]
def producto(n, v, img):
    dib = f'<img src="file://{LIN}{img}.jpg" style="width:62px;height:62px;object-fit:contain">' if img else '<div style="width:62px;height:62px;border:2px dashed #111;border-radius:10px;font-size:10px;display:flex;align-items:center;justify-content:center;text-align:center">dibújalo</div>'
    return f'<div class="tarj" style="display:flex;flex-direction:column;align-items:center;gap:4px;padding:8px">{dib}<div style="font-size:14px;font-weight:700">{n}</div><div style="font-size:22px;font-weight:700;border:2.5px solid #111;border-radius:99px;padding:0 12px">Bs {v}</div></div>'
filas5 = ''.join('<tr><td style="border:2px solid #111;height:.42in"></td><td style="border:2px solid #111"></td></tr>' for _ in range(5))
h5 = pagina(P1, 5, T1, 'Mi compra con Bs 300', 'Grupo de profundización · elijo, calculo y reviso',
    f'''<div class="tarj" style="font-size:22px;font-weight:700;text-align:center">MI PRESUPUESTO: Bs 300</div>
<div style="display:grid;grid-template-columns:repeat(4,1fr);gap:8px">{''.join(producto(*p) for p in PROD)}</div>
<div class="tarj"><div class="leyenda">MI LISTA DE COMPRA · de 3 a 5 productos distintos, uno de cada uno</div>
<table style="width:100%;border-collapse:collapse;font-size:14px"><tr><th style="border:2px solid #111;padding:4px">PRODUCTO</th><th style="border:2px solid #111;width:1.6in">PRECIO (Bs)</th></tr>{filas5}</table>
<div style="font-size:17px;margin-top:10px;line-height:1.8">Total: Bs ________ &nbsp;&nbsp; Me queda: Bs 300 − ______ = ______<br>☐ Mi total no supera Bs 300. &nbsp;&nbsp; <b>Reto extra:</b> ¿puedes gastar exactamente Bs 300?</div></div>''',
    M1, 'tiendita')
doc('p1-05-reto-presupuesto', [h5])

est = [('1', 'BANCO DEL CURSO', 'Formamos números', ['Elige un número de 3 cifras.', 'Represéntalo en el tablero C-D-U.', 'Haz un canje de igual valor.'], 'Usa: dinero, fichas y Hoja 2.', 'Di: «10 unidades valen 1 decena».'),
       ('2', 'CAJA DE LA TIENDA', 'Cobramos y damos cambio', ['Elige y resuelve un problema.', 'Comprueba el resultado con dinero.', 'Explica tu operación a tu pareja.'], 'Usa: dinero y Hojas 3 y 4.', 'Revisa que el pago y el cambio sean correctos.'),
       ('3', 'COMPRA INTELIGENTE', 'Planificamos el gasto', ['Toma tu presupuesto de Bs 300.', 'Elige productos y suma sus precios.', 'Calcula cuánto dinero te queda.'], 'Usa: dinero y Hoja 5.', 'Comprueba: gasto + lo que queda = Bs 300.')]
cartel1 = lambda n, t, s, pasos, usa, ojo: f'''<div class="tarj corte" style="flex:1;display:flex;gap:16px;align-items:center">
<div style="width:1.1in;height:1.1in;border:4px solid #111;border-radius:50%;display:flex;align-items:center;justify-content:center;font-size:58px;font-weight:700;flex:none">{n}</div>
<div style="flex:1"><div style="font-size:26px;font-weight:700;line-height:1.05">{t}</div><div style="font-size:16px;font-weight:700;margin-bottom:4px">{s.upper()}</div>
{''.join(f'<div style="font-size:15px">{i}. {p}</div>' for i, p in enumerate(pasos, 1))}<div style="font-size:14px;margin-top:4px"><b>{usa}</b> {ojo}</div></div></div>'''
h6 = pagina(P1, 6, T1, 'Tres estaciones de juego', 'Recorta cada cartel y colócalo sobre una mesa',
    ''.join(cartel1(*e) for e in est), M1, 'tiendita', nombre=False, inst='Una estación por grupo: apoyo (1), consolidación (2) y profundización (3).')
doc('p1-06-carteles-estaciones', [h6])

h7 = pagina(P1, 7, T1, 'Observo los aprendizajes', 'Lista de cotejo · 35 estudiantes · una marca por criterio', curso_linea() +
    '<div class="leyenda">L = Logrado · EP = En proceso · NL = No logrado</div>' +
    registro(35, ['Valor posicional', 'Sin canje', 'Con canje', 'Presupuesto'], ['L', 'EP', 'NL']),
    M1, 'tiendita', nombre=False)
doc('p1-07-lista-cotejo', [h7], horizontal=True)

# El QR abre «La tiendita de doña Rosa» en el Espacio familia (dueño, 07-11-2026):
# la misma tiendita, ahora en el celular. img/qr-tiendita.svg sale de
# node -e "require('qrcode').toString('https://pdcfaster.com/familia?juego=tiendita',{type:'svg',margin:0})…"
QR_TIENDITA = open(IMG + 'qr-tiendita.svg', encoding='utf-8').read()
tira = f'''<div class="tarj corte" style="flex:1;display:flex;gap:12px;align-items:stretch">
<div style="flex:1;display:flex;flex-direction:column;justify-content:space-between;gap:4px">
<div style="font-size:19px;font-weight:700">¡Juguemos a la tiendita en familia!</div>
<div style="font-size:14px">Nombre: ________________________ &nbsp; Fecha: _________</div>
<div style="font-size:14px">En 10 minutos: dibujen colores de <b>Bs 28</b> y pegamento de <b>Bs 17</b>. Paguen con <b>Bs 50</b> de juguete. Calculen el total y el cambio.</div>
<div style="font-size:15px">Total: Bs ________ &nbsp;&nbsp; Cambio: Bs ________</div>
<div style="font-size:14px">Pregunten: «¿Cómo lo pensaste?» &nbsp; Firma familiar: ______________</div></div>
<div style="flex:none;width:1.35in;display:flex;flex-direction:column;align-items:center;justify-content:center;gap:3px;border-left:2px dashed #999;padding-left:10px">
<div style="width:1.15in;height:1.15in">{QR_TIENDITA.replace('<svg ', '<svg width="100%" height="100%" ')}</div>
<div style="font-size:11.5px;font-weight:700;text-align:center;line-height:1.15">Y en el celular:<br>La tiendita de doña Rosa</div></div></div>'''
h8 = pagina(P1, 8, T1, 'La tiendita llega a casa', 'Cuatro tiras iguales · entrega una a cada familia', tira * 4, M1, 'tiendita', nombre=False)
doc('p1-08-tiras-familias', [h8])
