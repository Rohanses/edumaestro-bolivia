import pdfplumber, re, json, sys
ruta = r'C:\dev\edumaestro-bolivia\_material-fuente\fuentes-oficiales-sep\05-alternativa-epja\planes-programas-epja-2023.pdf'
AREAS = {'MATEMÁTICA': 'Matemática', 'CIENCIAS NATURALES': 'Ciencias Naturales',
         'COMUNICACIÓN Y LENGUAJES': 'Comunicación y Lenguajes', 'CIENCIAS SOCIALES': 'Ciencias Sociales'}
ETAPAS = {'Aprendizajes Aplicados': 'Aprendizajes Aplicados (3er. Año)',
          'Aprendizajes Complementarios': 'Aprendizajes Complementarios (4to. Año)',
          'Aprendizajes Especializados': 'Aprendizajes Especializados (5to. Año)'}
ROMANO = {'I': 1, 'II': 2}


def lineas_por_columna(p):
    words = [w for w in p.extract_words(extra_attrs=['upright']) if w['upright']]
    xs = sorted({round(l['x0']) for l in p.lines if abs(l['x0'] - l['x1']) < 1} |
                {round(r['x0']) for r in p.rects if r['width'] < 2})
    cols = {}
    for w in words:
        i = sum(1 for x in xs if x <= w['x0'])
        cols.setdefault(i, []).append(w)
    res = {}
    for i, ws in cols.items():
        ls = {}
        for w in sorted(ws, key=lambda w: (round(w['top']), w['x0'])):
            ls.setdefault(round(w['top'] / 3), []).append(w['text'])
        res[i] = [' '.join(ls[k]) for k in sorted(ls)]
    return res


def es_mayus(t):
    letras = [c for c in t if c.isalpha()]
    return letras and sum(c.isupper() for c in letras) / len(letras) > 0.8


datos = []
etapa = None
area_col = {}
estado_col = {}  # col -> dict(modulo, fase)
with pdfplumber.open(ruta) as pdf:
    for n in range(int(sys.argv[1]), int(sys.argv[2]) + 1):
        p = pdf.pages[n - 1]
        texto = p.extract_text() or ''
        m = re.search(r'\d\.\d+\. (Aprendizajes \w+)', texto)
        if m and m.group(1) in ETAPAS:
            etapa = ETAPAS[m.group(1)]
            area_col, estado_col = {}, {}
        if 'mapa de contenidos' not in texto.lower() and not estado_col:
            continue
        for col, ls in sorted(lineas_por_columna(p).items()):
            st = estado_col.setdefault(col, {'mod': None, 'fase': None})
            for l in ls:
                l = l.strip()
                if l in AREAS:
                    area_col[col] = AREAS[l]
                    st['mod'] = None
                    continue
                if l.startswith('BIBLIOGRAF'):
                    st['mod'] = None
                    st['fase'] = 'fin'
                    continue
                mm = re.fullmatch(r'MÓDULO( (I|II))?', l)
                if mm:
                    if mm.group(2):
                        st['mod'] = {'etapa': etapa, 'area': area_col.get(col), 'modulo': ROMANO[mm.group(2)],
                                     'titulo': '', 'unidades': []}
                        datos.append(st['mod'])
                        st['fase'] = 'titulo'
                    else:
                        st['mod'] = None
                        st['fase'] = 'emergente'
                    continue
                mod = st['mod']
                if not mod or st['fase'] in ('fin', 'emergente'):
                    continue
                if re.fullmatch(r'\d{1,3}', l):  # número de página
                    continue
                mu = re.match(r'^(\d+)\.\s*(?!\d)(.*)', l)
                ms = re.match(r'^(\d+\.\d+(?:\.\d+)?)\.?\s*(.*)', l)
                if ms:
                    nivel = ms.group(1).count('.')
                    if mod['unidades']:
                        u = mod['unidades'][-1]
                        if nivel == 1:
                            u['subtemas'].append(ms.group(2))
                        elif u['subtemas']:
                            u['subtemas'][-1] += (' ' if u['subtemas'][-1].endswith(':') else '; ') + ms.group(2)
                    st['fase'] = 'sub'
                elif mu and es_mayus(mu.group(2)):
                    mod['unidades'].append({'titulo': mu.group(2), 'subtemas': []})
                    st['fase'] = 'unidad'
                elif st['fase'] == 'titulo':
                    mod['titulo'] = (mod['titulo'] + ' ' + l).strip()
                elif st['fase'] == 'unidad' and es_mayus(l):
                    mod['unidades'][-1]['titulo'] += ' ' + l
                elif st['fase'] == 'sub' and mod['unidades'] and mod['unidades'][-1]['subtemas']:
                    mod['unidades'][-1]['subtemas'][-1] += ' ' + l
json.dump(datos, open(sys.argv[3], 'w', encoding='utf-8'), ensure_ascii=False, indent=1)
for d in datos:
    print(d['etapa'][:26], '|', d['area'], '| M', d['modulo'], '|', d['titulo'][:50], '|', len(d['unidades']),
          [u['titulo'][:22] for u in d['unidades']])

