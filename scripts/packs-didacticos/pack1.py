# ------------------------------------------------------------------ PACK 1 · La tiendita del curso
# Rehecho en el estilo «Para colorear» a partir de las 8 hojas del dueño (mismos textos y números).
# Se ejecuta desde generar.py: usa pagina(), doc(), registro(), curso_linea() y LIN.
P1 = 'PACK 1 &nbsp;/&nbsp; LA TIENDITA DEL CURSO'
M1 = 'MATEMÁTICA · PRIMARIA 3.º &nbsp;·&nbsp; Dinero didáctico, sin valor comercial'
T1 = 8

PALABRAS = {10: 'DIEZ', 20: 'VEINTE', 50: 'CINCUENTA', 100: 'CIEN', 200: 'DOSCIENTOS'}
def billete(v):
    return f'''<div class="tarj corte" style="display:flex;align-items:center;gap:12px;padding:10px 14px;border-radius:10px">
<div style="width:70px;height:70px;border:3px solid #111;border-radius:50%;display:flex;align-items:center;justify-content:center;font-size:26px;font-weight:700;flex:none">{v}</div>
<div style="flex:1"><div style="font-size:11px;font-weight:700;letter-spacing:.08em">TIENDITA DEL CURSO</div>
<div style="font-size:38px;font-weight:700;line-height:1">Bs {v}</div><div style="font-size:12px;font-weight:700">{PALABRAS[v]} BOLIVIANOS</div></div>
<div style="width:26px;align-self:stretch;border-left:2.5px solid #111;background:linear-gradient(135deg,#111 25%,transparent 25%) 0 0/10px 10px,linear-gradient(225deg,#111 25%,transparent 25%) 0 0/10px 10px"></div></div>'''
def moneda(v):
    return f'<div style="width:1.15in;height:1.15in;border:2.5px dashed #111;border-radius:50%;display:flex;flex-direction:column;align-items:center;justify-content:center;margin:auto"><div style="font-size:30px;font-weight:700;line-height:1">{v}</div><div style="font-size:11px;font-weight:700">Bs</div></div>'
h1a = pagina(P1, 1, T1, 'Mi dinero para jugar', 'Billetes recortables · Parte 1 de 2',
    '<div style="display:grid;grid-template-columns:1fr 1fr;gap:10px;flex:1;grid-auto-rows:1fr">' + ''.join(billete(v) for v in [10, 10, 20, 20, 50, 50, 100, 100, 200, 200]) + '</div>',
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

tira = '''<div class="tarj corte" style="flex:1;display:flex;flex-direction:column;justify-content:space-between;gap:4px">
<div style="font-size:19px;font-weight:700">¡Juguemos a la tiendita en familia!</div>
<div style="font-size:14px">Nombre: ______________________________ &nbsp; Fecha: ___________</div>
<div style="font-size:14px">En 10 minutos: dibujen colores de <b>Bs 28</b> y pegamento de <b>Bs 17</b>. Paguen con <b>Bs 50</b> de juguete. Calculen el total y el cambio.</div>
<div style="font-size:15px">Total: Bs ________ &nbsp;&nbsp; Cambio: Bs ________</div>
<div style="font-size:14px">Pregunten: «¿Cómo lo pensaste?» &nbsp;&nbsp; Firma familiar: __________________</div></div>'''
h8 = pagina(P1, 8, T1, 'La tiendita llega a casa', 'Cuatro tiras iguales · entrega una a cada familia', tira * 4, M1, 'tiendita', nombre=False)
doc('p1-08-tiras-familias', [h8])
