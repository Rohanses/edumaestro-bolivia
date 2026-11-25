# ------------------------------------------------------------------ La tiendita · versión casa
# Prueba del dueño (25-11-2026): el pack del maestro llevado a los papás. El pack del aula es
# para 30 niños (estaciones, grupos, lista de cotejo, línea del PDC) y a un papá lo confunde;
# aquí queda una guía en sus palabras y solo las hojas que sirven con un niño en la mesa.
# Usa el estilo y los dibujos del pack 1 (mismo billete, mismos problemas con otra historia).
# Uso: python3 familia_tiendita.py  (PACK_COLOR=1 para la versión a colores) → html-familia*/
import os
D = os.path.dirname(os.path.abspath(__file__))
_base = open(D + '/generar.py').read().split('# ------------------------------------------------------------------ PACK 2')[0]
exec(_base)
exec(open(D + '/pack1.py').read())  # billete(), moneda(), problema(), columna(), producto(), PROD

OUT = D + ('/html-familia-color' if COLOR else '/html-familia')
os.makedirs(OUT, exist_ok=True)

PF = 'PARA LA FAMILIA &nbsp;/&nbsp; LA TIENDITA'
MF = 'MATEMÁTICA · 3.º DE PRIMARIA &nbsp;·&nbsp; Dinero de juego, sin valor comercial'
TF = 6

def casa(html):
    # El dinero y el pie dicen «de mi casa» y «Espacio familia», no «del curso» ni «Packs didácticos».
    return (html.replace('>DEL CURSO<', '>DE MI CASA<').replace('TIENDITA DEL CURSO', 'TIENDITA DE MI CASA')
            .replace('Packs didácticos · pdcfaster.com', 'Espacio familia · pdcfaster.com'))

def hoja(n, titulo, sub, cuerpo, nombre=True, inst=''):
    return casa(pagina(PF, n, TF, titulo, sub, cuerpo, MF, 'tiendita', nombre=nombre, inst=inst))

# ---- Guía para papá y mamá
pasos = [('Preparamos', '3 min', 'Recorten juntos los billetes y monedas (hoja 1). Elijan 5 cosas de la cocina y pónganles precio con las etiquetas (hoja 2).'),
         ('Jugamos', '10 min', 'Usted atiende la tiendita y su hijo compra. Después cambian: él vende y usted compra.'),
         ('Revisamos', '2 min', 'Antes de pagar, que diga cuánto le van a devolver. Luego cuenten juntos el cambio.')]
pasos_html = ''.join(f'''<div class="tarj" style="padding:6px 12px;display:flex;gap:12px;align-items:center">
<div style="width:.42in;height:.42in;border:3px solid #111;border-radius:50%;display:flex;align-items:center;justify-content:center;font-size:22px;font-weight:700;flex:none">{i}</div>
<div style="flex:1"><div style="display:flex;justify-content:space-between;align-items:center;font-size:17px;font-weight:700"><span>{t}</span><span class="pill" style="font-size:13px">{m}</span></div>
<div style="font-size:14px;line-height:1.3;margin-top:1px">{d}</div></div></div>''' for i, (t, m, d) in enumerate(pasos, 1))
niveles = [('dotted', 'Si le cuesta', 'Sumas y restas donde no hay que cambiar billetes. Que use siempre el dinero de papel. Hoja 3.'),
           ('dashed', 'Si le sale bien', 'Cuentas donde hay que cambiar 10 monedas por un billete. El dinero, solo para comprobar. Hoja 4.'),
           ('solid', 'Si quiere un reto', 'Una lista de compras con Bs 300 sin pasarse. Hoja 5.')]
niveles_html = ''.join(f'<div style="border:3px {e} #111;border-radius:14px;padding:9px 11px;font-size:14px;line-height:1.35"><b style="display:block;font-size:16px">{t}</b>{d}</div>' for e, t, d in niveles)
ayuda = [('Pregunte', '«¿Cómo lo pensaste?» vale más que decirle si está bien o mal.'),
         ('Espere', 'Cuente hasta 10 antes de ayudar. Equivocarse con billetes de papel no cuesta nada.'),
         ('Felicite el esfuerzo', '«Contaste con cuidado» en vez de «qué inteligente».'),
         ('Paren a tiempo', 'Mejor 15 minutos con ganas que una hora con llanto.')]
ayuda_html = ''.join(f'<div style="font-size:13.5px;line-height:1.3;margin:2px 0"><b>{t}.</b> {d}</div>' for t, d in ayuda)
hojas_lista = ['Mi dinero para jugar', 'Nuestra tiendita: etiquetas y lista', 'Sumo y resto sin cambiar billetes', 'Sumo y resto cambiando billetes', 'Reto: mi compra con Bs 300', 'Nuestro avance']
guia = hoja(0, 'La tiendita en casa', 'Guía para papá y mamá · 3.º de Primaria (sirve de 2.º a 4.º) · 15 minutos', f'''
<div class="tarj" style="font-size:16px;line-height:1.35;padding:8px 14px"><b>Para qué:</b> para que su hijo sume y reste hasta tres cifras jugando a comprar y vender, lo mismo que ve en 3.º de Primaria.</div>
<div class="tarj" style="font-size:14px;line-height:1.35;padding:6px 14px"><b>Necesitan:</b> tijera, lápiz, un sobre para guardar el dinero y 5 cosas de la cocina (arroz, fideo, pan, una fruta, una taza).</div>
<div class="leyenda" style="font-size:16px;margin:2px 0 -4px">Cómo jugarlo · 15 minutos</div>
{pasos_html}
<div class="leyenda" style="font-size:16px;margin:2px 0 -4px">Elija según cómo le va</div>
<div style="display:grid;grid-template-columns:repeat(3,1fr);gap:8px">{niveles_html}</div>
<div style="display:grid;grid-template-columns:1.25fr 1fr;gap:10px;flex:1;min-height:0">
<div class="tarj"><div class="leyenda">LO QUE MÁS AYUDA</div>{ayuda_html}</div>
<div class="tarj"><div class="leyenda">HOJAS PARA IMPRIMIR</div><ol style="margin:0;padding-left:20px">{''.join(f'<li style="font-size:13.5px;margin:1px 0">{h}</li>' for h in hojas_lista)}</ol>
<div style="font-size:12px;margin-top:4px;line-height:1.25">¿Sin impresora? Hagan los billetes a mano en papel: el juego es el mismo.</div></div></div>''', nombre=False)
guia = guia.replace(' · HOJA 0</span>', ' · GUÍA</span>').replace('<b>Hoja 0 de 6</b>', '<b>Guía</b>')

# ---- Hoja 1: dinero (las dos partes del pack del aula, con «de mi casa»)
d1 = hoja(1, 'Mi dinero para jugar', 'Billetes para recortar · Parte 1 de 2',
    '<div style="display:grid;grid-template-columns:1fr 1fr;gap:8px 10px;flex:1;grid-auto-rows:1fr;min-height:0">' + ''.join(billete(v) for v in [10, 10, 20, 20, 50, 50, 100, 100, 200, 200]) + '</div>',
    nombre=False, inst='Recorten por las líneas punteadas. Pinten los billetes y guarden todo en un sobre.')
d2 = hoja(1, 'Mi dinero para jugar', 'Monedas para recortar · Parte 2 de 2',
    '<div style="display:grid;grid-template-columns:repeat(5,1fr);gap:12px;flex:1">' + ''.join(moneda(v) for v in [1] * 10 + [2] * 5 + [5] * 5) + '</div>',
    nombre=False, inst='Diez monedas de Bs 1 valen lo mismo que un billete de Bs 10. ¡Pruébenlo!')

# ---- Hoja 2: etiquetas de precio + lista de la tiendita (lo nuevo de la versión casa)
etiqueta = '''<div class="tarj corte" style="display:flex;flex-direction:column;align-items:center;gap:4px;padding:8px">
<div style="width:100%;flex:1;min-height:.75in;border:2px dashed #111;border-radius:10px;font-size:11px;display:flex;align-items:center;justify-content:center">dibújalo</div>
<div style="font-size:13px;width:100%;border-bottom:2px solid #111;height:20px"></div>
<div style="font-size:22px;font-weight:700;border:2.5px solid #111;border-radius:99px;padding:0 12px">Bs ____</div></div>'''
fila_compra = '<tr>' + '<td style="border:2px solid #111;height:.42in"></td>' * 5 + '</tr>'
h2 = hoja(2, 'Nuestra tiendita', 'Etiquetas de precio y lista de ventas', f'''
<div style="display:grid;grid-template-columns:repeat(4,1fr);gap:8px">{etiqueta * 8}</div>
<div class="tarj"><div class="leyenda">LO QUE VENDIMOS HOY</div>
<table style="width:100%;border-collapse:collapse;font-size:14px;text-align:center"><tr>{''.join(f'<th style="border:2px solid #111;padding:4px">{t}</th>' for t in ['¿Qué compró?', 'Precio', 'Pagó con', 'Cambio', '¿Lo contamos? ✓'])}</tr>{fila_compra * 5}</table>
<div style="font-size:15px;margin-top:8px">Cambio = lo que pagó − el precio. &nbsp; Ejemplo: pagó Bs 50 por pan de Bs 17 → cambio Bs 33.</div></div>''',
    inst='Recorten las etiquetas, dibujen o escriban el producto y pónganle precio. Péguenlas en las cosas de la cocina.')

# ---- Hojas 3 a 5: los problemas del pack con historias de casa
probs3 = [('Mamá tiene Bs 124 en la alcancía. Le pagan Bs 53 más.', '¿Cuánto dinero tiene ahora?', '124 + 53'),
          ('En la tiendita vendimos Bs 232 en la mañana y Bs 46 en la tarde.', '¿Cuánto vendimos en total?', '232 + 46'),
          ('Luis tiene Bs 286 y gasta Bs 54 en el mercado.', '¿Cuánto dinero le queda?', '286 − 54'),
          ('La abuela tiene Bs 375 y paga Bs 142 de la luz.', '¿Cuánto le queda?', '375 − 142')]
h3 = hoja(3, 'Sin cambiar billetes', 'Si le cuesta · toco, dibujo y escribo',
    ''.join(problema(i, *p) for i, p in enumerate(probs3, 1)), inst='Primero armen cada compra con los billetes. Para dibujar: C = 100, D = 10 y U = 1.')
probs4 = [('Sofía tiene Bs 146 y su tía le regala Bs 78.', '¿Cuánto dinero tiene ahora?', 146, '078', '+'),
          ('Papá ganó Bs 168 el lunes y Bs 157 el martes.', '¿Cuánto ganó en los dos días?', 168, 157, '+'),
          ('Mateo tiene Bs 252 y compra zapatos de Bs 128.', '¿Cuánto dinero le queda?', 252, 128, '−'),
          ('En la alcancía había Bs 341 y sacamos Bs 176.', '¿Cuánto quedó?', 341, 176, '−'),
          ('Para la fiesta juntamos Bs 275 y luego Bs 168 más.', '¿Cuánto juntamos en total?', 275, 168, '+')]
h4 = hoja(4, 'Cambiando billetes', 'Si le sale bien · cada número en su columna: C, D y U',
    '<div style="display:grid;grid-template-columns:repeat(3,1fr);grid-auto-rows:1fr;gap:10px;flex:1">' + ''.join(columna(i, *p) for i, p in enumerate(probs4, 1)) + '<div class="tarj" style="font-size:17px;display:flex;align-items:center">Al terminar, explica a tu mamá o papá: ¿qué cambiaste y por qué?</div></div>',
    inst='Cuando cambien 10 de una columna por 1 de la siguiente, anótenlo en las casillas punteadas de arriba.')
filas5 = ''.join('<tr><td style="border:2px solid #111;height:.42in"></td><td style="border:2px solid #111"></td></tr>' for _ in range(5))
h5 = hoja(5, 'Reto: mi compra con Bs 300', 'Si quiere un reto · elijo, calculo y reviso', f'''<div class="tarj" style="font-size:22px;font-weight:700;text-align:center">MI PRESUPUESTO: Bs 300</div>
<div style="display:grid;grid-template-columns:repeat(4,1fr);gap:8px">{''.join(producto(*p) for p in PROD)}</div>
<div class="tarj"><div class="leyenda">MI LISTA DE COMPRA · de 3 a 5 cosas distintas, una de cada una</div>
<table style="width:100%;border-collapse:collapse;font-size:14px"><tr><th style="border:2px solid #111;padding:4px">PRODUCTO</th><th style="border:2px solid #111;width:1.6in">PRECIO (Bs)</th></tr>{filas5}</table>
<div style="font-size:17px;margin-top:10px;line-height:1.8">Total: Bs ________ &nbsp;&nbsp; Me queda: Bs 300 − ______ = ______<br>☐ No me pasé de Bs 300. &nbsp;&nbsp; <b>Reto extra:</b> ¿puedes gastar justo Bs 300?</div></div>''')

# ---- Hoja 6: avance en casa, con la misma escalera del Espacio familia (🌱 → 🌿 → ⭐)
dia = lambda i: f'''<div class="tarj" style="display:flex;align-items:center;gap:12px;padding:7px 12px">
<div style="font-size:20px;font-weight:700;width:.45in">{i}</div><div style="font-size:14px;flex:1">Fecha: ________ &nbsp; Jugamos a: ______________________</div>
<div style="display:flex;gap:14px;font-size:13px;text-align:center">{''.join(f'<div><div style="width:.32in;height:.32in;border:2.5px solid #111;border-radius:50%;margin:0 auto"></div>{t}</div>' for t in ['Le costó', 'Va bien', '¡Solo!'])}</div></div>'''
h6 = hoja(6, 'Nuestro avance', 'Ocho días de tiendita · marquen cómo le fue', ''.join(dia(i) for i in range(1, 9)) +
    '<div class="tarj" style="font-size:16px;line-height:1.5">Cuando marque «¡Solo!» tres veces seguidas, ya suma y resta con dinero. En la app pueden seguir con <b>La tiendita de doña Rosa</b>.</div>',
    nombre=True, inst='Pinten un círculo cada día que jueguen. No es un examen: es para ver cuánto avanza.')

doc('tiendita-00-guia', [guia])
doc('tiendita-01-dinero', [d1, d2])
doc('tiendita-02-nuestra-tiendita', [h2])
doc('tiendita-03-sin-cambio', [h3])
doc('tiendita-04-con-cambio', [h4])
doc('tiendita-05-reto-300', [h5])
doc('tiendita-06-avance', [h6])
print('familia ok', OUT)
