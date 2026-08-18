import pdfplumber, json, re
from collections import Counter
from comun import lineas, acumular

ANIOS = {'PRIMER':'1°','SEGUNDO':'2°','TERCER':'3°','CUARTO':'4°','QUINTO':'5°','SEXTO':'6°'}
TRIM  = {'primer trimestre':1,'segundo trimestre':2,'tercer trimestre':3}
# En Primaria la tabla trae dos columnas: perfil de salida y contenidos. La de
# contenidos empieza en la raya de x≈341 en todo el documento.
XA, XB, DESDE = 340, 745, 44

pdf = pdfplumber.open('primaria2023.pdf')
anio = area = trim = comp = None
venia = False
items = []
for i, p in enumerate(pdf.pages):
    if i < DESDE: continue
    ev = []
    for m in p.search(r'4\.\d+\.\s*(Primer|Segundo|Tercer|Cuarto|Quinto|Sexto)\s+año de escolaridad', regex=True):
        ev.append((m['top'], 'anio', ANIOS[re.search(r'4\.\d+\.\s*(\w+)', m['text']).group(1).upper()]))
    for m in p.search(r'ÁREA DE SABERES Y CONOCIMIENTOS?:\s*[^\n]+', regex=True):
        ev.append((m['top'], 'area', m['text'].split(':', 1)[1].strip().rstrip('.')))
    corte = min([m['top'] for m in p.search(r'PLAN DE LECTURA|Año de escolaridad', regex=True)] or [p.height])
    ev += [(t, 'linea', b) for t, b in lineas(p, XA, XB, 0, corte)]
    for _, tipo, val in sorted(ev, key=lambda e: e[0]):
        if tipo == 'anio': anio, trim, comp, venia = val, None, None, False; continue
        if tipo == 'area': area, trim, comp, venia = val, None, None, False; continue
        b = val
        if not b or b.upper() in ('CONTENIDOS', 'PERFIL DE SALIDA'): continue
        if b.lower() in TRIM: trim, comp, venia = TRIM[b.lower()], None, False; continue
        if not (anio and area and trim): continue
        comp, venia = acumular(items, {'anio': anio, 'area': area, 'trim': trim}, b, comp, i, venia)
items = [x for x in items if len(x['texto']) > 3]
json.dump(items, open('primaria_contenidos.json', 'w'), ensure_ascii=False)
pares = set((x['area'], x['anio']) for x in items)
c = Counter((x['anio'], x['area'], x['trim']) for x in items)
print('contenidos:', len(items), '| subtemas:', sum(len(x['subs']) for x in items),
      '| pares:', len(pares), '| combos:', len(c), 'de', len(pares) * 3)
