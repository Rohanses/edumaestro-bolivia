import pdfplumber, json, re
from collections import Counter
from comun import lineas, acumular
from rutas import PDF_PRIMARIA, intermedio

ANIOS = {'PRIMER':'1°','SEGUNDO':'2°','TERCER':'3°','CUARTO':'4°','QUINTO':'5°','SEXTO':'6°'}
TRIM  = {'primer trimestre':1,'segundo trimestre':2,'tercer trimestre':3}
# En Primaria la tabla trae dos columnas: perfil de salida y contenidos. El borde
# entre ambas NO está siempre en el mismo sitio —va de x≈341 a x≈360— y las rayas
# de la tabla no lo marcan de forma fiable. Lo que sí es estable son las viñetas:
# forman dos grupos, el del perfil a la izquierda y el de los contenidos a la
# derecha. El borde es el arranque del grupo derecho.
XA_POR_DEFECTO, XB, DESDE = 340, 745, 44
# La tabla de contenidos por año termina en la 105: de ahí en más el documento
# trae un anexo narrativo (componentes, habilidades) sin cabecera de área nueva
# que corte la atribución, y sus viñetas se colaban como si fueran de Técnica
# Tecnológica 6°.
HASTA = 106


def borde_de_contenidos(pagina):
    xs = sorted(w['x0'] for w in pagina.extract_words() if w['text'] == '•')
    if not xs: return None
    grupo = [xs[0]]
    for x in xs[1:]:
        if x - grupo[-1] > 40: grupo = [x]      # empieza un grupo más a la derecha
        else: grupo.append(x)
    return grupo[0] - 4

pdf = pdfplumber.open(PDF_PRIMARIA)
anio = area = trim = comp = None
venia = False
xa = XA_POR_DEFECTO
items = []
for i, p in enumerate(pdf.pages):
    if i < DESDE or i >= HASTA: continue
    ev = []
    for m in p.search(r'4\.\d+\.\s*(Primer|Segundo|Tercer|Cuarto|Quinto|Sexto)\s+año de escolaridad', regex=True):
        ev.append((m['top'], 'anio', ANIOS[re.search(r'4\.\d+\.\s*(\w+)', m['text']).group(1).upper()]))
    for m in p.search(r'ÁREA DE SABERES Y CONOCIMIENTOS?:\s*[^\n]+', regex=True):
        ev.append((m['top'], 'area', m['text'].split(':', 1)[1].strip().rstrip('.')))
    # el último ítem de contenidos de la última área a veces linda, en la misma
    # página, con el arranque de un anexo narrativo (sin cabecera de área que
    # lo corte) que se seguía leyendo como continuación de ese ítem
    corte = min([m['top'] for m in p.search(
        r'PLAN DE LECTURA|Año de escolaridad|CRITERIOS DE FORTALECIMIENTO', regex=True)] or [p.height])
    xa = borde_de_contenidos(p) or xa
    ev += [(t, 'linea', (b, x)) for t, b, x in lineas(p, xa, XB, 0, corte)]
    for _, tipo, val in sorted(ev, key=lambda e: e[0]):
        if tipo == 'anio': anio, trim, comp, venia = val, None, None, False; continue
        if tipo == 'area': area, trim, comp, venia = val, None, None, False; continue
        b, x_linea = val
        if not b or b.upper() in ('CONTENIDOS', 'PERFIL DE SALIDA'): continue
        if b.lower() in TRIM: trim, comp, venia = TRIM[b.lower()], None, False; continue
        if not (anio and area and trim): continue
        comp, venia = acumular(items, {'anio': anio, 'area': area, 'trim': trim}, b, comp, i,
                               venia, x_linea, xa + 4)
items = [x for x in items if len(x['texto']) > 3]
with intermedio('primaria_contenidos.json').open('w', encoding='utf-8') as archivo:
    json.dump(items, archivo, ensure_ascii=False)
pares = set((x['area'], x['anio']) for x in items)
c = Counter((x['anio'], x['area'], x['trim']) for x in items)
print('contenidos:', len(items), '| subtemas:', sum(len(x['subs']) for x in items),
      '| pares:', len(pares), '| combos:', len(c), 'de', len(pares) * 3)
