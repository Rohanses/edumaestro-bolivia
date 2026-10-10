import pdfplumber, json, re
from collections import Counter
from comun import lineas, acumular, columnas
from rutas import PDF_SECUNDARIA, intermedio

ANIOS = {'PRIMER':'1°','SEGUNDO':'2°','TERCER':'3°','CUARTO':'4°','QUINTO':'5°','SEXTO':'6°'}
ORDEN = ['1°','2°','3°','4°','5°','6°']
AREAS = {'2.1':'Biología-Geografía','2.2':'Física','2.3':'Química','2.4':'Matemática',
         '2.5':'Técnica Tecnológica General','2.6':'Comunicación y Lenguajes',
         '2.7':'Lengua Originaria','2.8':'Lengua Extranjera','2.9':'Ciencias Sociales',
         '2.10':'Artes Plásticas y Visuales','2.11':'Educación Musical',
         '2.12':'Educación Física y Deportes','2.13':'Cosmovisiones, Filosofía y Psicología',
         '2.14':'Valores, Espiritualidades y Religiones'}

pdf = pdfplumber.open(PDF_SECUNDARIA)
items, vistos = [], {}
area = anio = None; xs = None; abierto = False; colgado = None
for i, p in enumerate(pdf.pages):
    marcas = []
    for m in p.search(r'2\.\d+\.\s+[A-ZÁÉÍÓÚÑ]{4,}', regex=True):
        cod = re.match(r'(2\.\d+)', m['text']).group(1)
        if cod in AREAS: marcas.append((m['top'], 'area', AREAS[cod]))
    for m in p.search(r'CONTENIDOS DEL (PRIMER|SEGUNDO|TERCER|CUARTO|QUINTO|SEXTO) AÑO', regex=True):
        marcas.append((m['top'], 'anio', ANIOS[re.search(r'DEL (\w+) AÑO', m['text']).group(1)]))
    for m in p.search(r'PERFIL DE SALIDA', regex=True):
        marcas.append((m['top'], 'perfil', ''))
    # el plan de lectura va al final de cada área y no es contenido del PDC
    for m in p.search(r'PLAN DE LECTURA|Año de escolaridad', regex=True):
        marcas.append((m['top'], 'corte', ''))
    marcas.sort()
    trims = sorted((c['top'], c['x0'], c['x1']) for c in p.search(r'(PRIMER|SEGUNDO|TERCER) TRIMESTRE', regex=True))
    verticales = sorted(set(round(e['x0'], 1) for e in p.edges if e['orientation'] == 'v'))

    regiones, usados = [], set()
    if colgado and len(trims) >= 3 and trims[0][0] < 120:          # cabecera al pie de la página anterior
        xs = columnas(trims[:3], verticales)
        anio = colgado
        regiones.append((trims[0][0] + 6, next((y for y, _, _ in marcas if y > trims[0][0] + 5), p.height), area, anio, xs))
        usados.add(trims[0][0])
    elif abierto and (not marcas or marcas[0][0] > 40):            # tabla que sigue en esta página
        regiones.append((0, marcas[0][0] if marcas else p.height, area, anio, xs))
    abierto = False; colgado = None
    area_al_empezar = area
    for k, (y, tipo, val) in enumerate(marcas):
        fin = marcas[k+1][0] if k+1 < len(marcas) else p.height
        if tipo == 'area': area = val; vistos.setdefault(val, [])
        elif tipo == 'anio':
            cols = [t for t in trims if y < t[0] < fin][:3]
            if len(cols) < 3:
                if k + 1 == len(marcas): colgado = val
                continue
            xs = columnas(cols, verticales)
            anio = val
            regiones.append((max(c[0] for c in cols) + 6, fin, area, anio, xs))
            usados.add(cols[0][0])
            if fin >= p.height: abierto = True
    for y0 in sorted(set(t[0] for t in trims) - usados):           # tabla sin cabecera: el año va por orden
        cols = [t for t in trims if t[0] == y0][:3]
        # el área es la del epígrafe que queda ENCIMA de la tabla, no la última de la
        # página: Lengua Originaria 3° no trae cabecera y debajo empieza Lengua Extranjera
        area_tabla = next((v for y, tipo, v in reversed(marcas) if tipo == 'area' and y < y0), area_al_empezar)
        previos = (vistos.get(area_tabla) or []) + [a for _, _, ar, a, _ in regiones if ar == area_tabla]
        if len(cols) < 3 or not previos: continue
        siguiente = ORDEN[min(ORDEN.index(previos[-1]) + 1, 5)]
        if siguiente in previos: continue
        xs = columnas(cols, verticales)
        regiones.append((y0 + 6, next((y for y, _, _ in marcas if y > y0 + 5), p.height), area_tabla, siguiente, xs))
        if area_tabla == area: anio = siguiente

    for desde, hasta, area_r, an, cols in regiones:
        if not (area_r and an and cols): continue
        vistos.setdefault(area_r, [])
        if an not in vistos[area_r]: vistos[area_r].append(an)
        for t, (xa, xb) in enumerate(zip(cols[:3], cols[1:]), start=1):
            clave = {'anio': an, 'area': area_r, 'trim': t}
            comp, venia = None, False
            renglones = [(b, x) for _, b, x in lineas(p, xa, xb, desde, min(hasta, p.height))
                         if b and not re.fullmatch(r'(PRIMER|SEGUNDO|TERCER) TRIMESTRE', b)]
            vinetas = [x for b, x in renglones if b[0] == '•']
            x_vineta = min(vinetas) if vinetas else None
            for b, x in renglones:
                comp, venia = acumular(items, clave, b, comp, i, venia, x, x_vineta)
items = [x for x in items if len(x['texto']) > 3]
with intermedio('secundaria_contenidos.json').open('w', encoding='utf-8') as archivo:
    json.dump(items, archivo, ensure_ascii=False)
pares = set((x['area'], x['anio']) for x in items)
print('contenidos:', len(items), '| subtemas:', sum(len(x['subs']) for x in items), '| pares:', len(pares))
for a in AREAS.values():
    print(f'{a[:34]:36s}', ''.join(g if (a, g) in pares else ' · ' for g in ORDEN))
