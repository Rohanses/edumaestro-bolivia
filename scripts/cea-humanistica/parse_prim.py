import pdfplumber, re, json, sys
ruta = r'C:\dev\edumaestro-bolivia\_material-fuente\fuentes-oficiales-sep\05-alternativa-epja\planes-programas-epja-2023.pdf'
AREAS = [('COMUNICACIÓN', 'Comunicación y Lenguajes'), ('MATEMÁTICA', 'Matemática'),
         ('NATURALES', 'Ciencias Naturales'), ('SOCIALES', 'Ciencias Sociales')]
datos = []
with pdfplumber.open(ruta) as pdf:
    for n in range(16, 20):
        p = pdf.pages[n - 1]
        words = [w for w in p.extract_words(extra_attrs=['upright']) if w['upright']]
        xs = sorted({round(l['x0']) for l in p.lines if abs(l['x0'] - l['x1']) < 1} |
                    {round(r['x0']) for r in p.rects if r['width'] < 2})
        ys = sorted({round(l['top']) for l in p.lines if abs(l['top'] - l['bottom']) < 1} |
                    {round(r['top']) for r in p.rects if r['height'] < 2})
        col = lambda w: sum(1 for x in xs if x <= w['x0'])
        banda = lambda t: sum(1 for y in ys if y <= t)
        # filas de área: dónde está su rótulo en la columna 3
        filas = {}
        for w in words:
            if col(w) == 3:
                for clave, area in AREAS:
                    if w['text'].startswith(clave) and area not in filas.values():
                        filas[banda(w['top'])] = area
        cols = {}
        for w in words:
            cols.setdefault(col(w), []).append(w)
        for c, ws in sorted(cols.items()):
            texto = ' '.join(w['text'] for w in ws)
            m = re.search(r'FUNDAMENTAL (\d+)', texto)
            if not m or c < 4:
                continue
            mif = {'mif': int(m.group(1)), 'pagina': n, 'titulo': '', 'horas': None, 'unidades': [], 'areas': {}}
            ls = {}
            for w in sorted(ws, key=lambda w: (round(w['top']), w['x0'])):
                ls.setdefault((banda(w['top']), round(w['top'] / 3)), []).append(w['text'])
            for (b, _), palabras in sorted(ls.items()):
                l = ' '.join(palabras)
                if b in filas:
                    mif['areas'].setdefault(filas[b], []).append(l)
                else:
                    mif.setdefault('resto', []).append(l)
            datos.append(mif)
json.dump(datos, open(sys.argv[1], 'w', encoding='utf-8'), ensure_ascii=False, indent=1)
for d in datos:
    print('MIF', d['mif'], 'p', d['pagina'])
    print('  RESTO:', ' / '.join(d.get('resto', [])))
    for a, ls in d['areas'].items():
        print('  ', a, ':', ' / '.join(ls))
