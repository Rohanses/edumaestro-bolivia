import json, re, sys
s = sys.argv[1]
sec = json.load(open(s + r'\sec.json', encoding='utf-8'))
prim = json.load(open(s + r'\prim.json', encoding='utf-8'))
salida = sys.argv[2]

CONECTORES = {'el', 'la', 'de', 'y', 'del', 'los', 'las', 'en', 'para', 'a', 'con', 'e', 'o'}


def juntar(lineas):
    res = []
    for l in lineas:
        l = re.sub(r'\s+', ' ', l).strip()
        if not l:
            continue
        prev = res[-1] if res else ''
        cont = res and (l[0].islower() or l[0] == '(' or prev.endswith((',', '(', '-', '/')) or
                        prev.split(' ')[-1].lower() in CONECTORES or prev.count('(') > prev.count(')'))
        if cont:
            res[-1] = prev + ' ' + l
        else:
            res.append(l)
    return res


def limpiar(t):
    t = re.sub(r'\s+', ' ', t).strip().replace('AMINOACÍDOS', 'AMINOÁCIDOS')
    t = t.replace('“', '«').replace('”', '»').replace('"', '')
    return t


# ── Secundaria ──
modsec = {}
for m in sec:
    if m['titulo'].startswith('EMERGENTE') or not m['unidades']:
        continue
    modsec.setdefault(m['etapa'], {}).setdefault(m['area'], []).append({
        'n': m['modulo'],
        'titulo': limpiar(m['titulo']),
        'unidades': [{'titulo': limpiar(u['titulo']).rstrip('.'),
                      'subtemas': [limpiar(x).replace('.;', ';').rstrip('.') for x in u['subtemas']]}
                     for u in m['unidades']],
    })

# Erratas del PDF que el catálogo ya trae corregidas.
ERRATAS = {'Tipos de actuación': 'Tipos de acentuación', 'Limites departamentales': 'Límites departamentales'}


def contenidos(ls):
    res = []
    for x in juntar(ls):
        x = limpiar(x).replace('«', '').replace('»', '').rstrip(':.').strip()
        if x.startswith('Relación'):
            x = 'Relación: mayor, igual, menor'
        for mal, bien in ERRATAS.items():
            x = x.replace(mal, bien)
        x = x.replace('artículo,etc.', 'artículo, etc.').replace('j, g , h', 'j, g, h')
        if x not in res:
            res.append(x)
    return res


# ── Primaria ──
ETAPA = {1: 'Aprendizajes Elementales (1er. Año)', 2: 'Aprendizajes Avanzados (2do. Año)'}
AMBITO = {(1, 1): 'La vida en familia', (1, 2): 'La vida en comunidad', (2, 1): 'La vida en el país', (2, 2): 'La vida en el cosmos'}
EMERGENTES = {(1, 1): [40], (1, 2): [60, 40], (2, 1): [60, 60], (2, 2): [60, 60]}
mifs = []
for d in prim:
    resto = d['resto']
    texto = ' '.join(resto)
    m = re.search(r'FUNDAMENTAL %d (.*?)\((\d+) Hrs' % d['mif'], texto)
    titulo = limpiar(m.group(1)).strip(' «»-')
    horas = int(m.group(2))
    uts = re.findall(r'Unidad [Tt]emática \d+: (.*?)(?= Unidad [Tt]emática| PRODUCTO)', texto)
    n = d['mif']
    etapa = 1 if n <= 6 else 2
    sem = 1 if ((n - 1) % 6) < 3 else 2
    mifs.append({
        'n': n,
        'etapa': ETAPA[etapa],
        'semestre': sem,
        'ambito': AMBITO[(etapa, sem)],
        'titulo': titulo,
        'horas': horas,
        'unidades': [limpiar(u).rstrip('.') for u in uts],
        'contenidos': {a: contenidos(ls) for a, ls in d['areas'].items()},
    })

emerg = {ETAPA[e]: {str(sm): v for (ee, sm), v in EMERGENTES.items() if ee == e} for e in (1, 2)}

with open(salida, 'w', encoding='utf-8', newline='\n') as f:
    f.write('''/**
 * Módulos de la formación HUMANÍSTICA de EPJA, transcritos de los Planes y
 * Programas de Educación de Personas Jóvenes y Adultas 2023 (RM 1040/2022),
 * pp. 13-19 (primaria) y 28-40 (secundaria). Se leyeron con pdfplumber por
 * columna y fila de la tabla (06-10-2026); no editar a mano sin el PDF delante.
 *
 * - Secundaria (Aplicados, Complementarios, Especializados): cada área tiene un
 *   Módulo I y, casi siempre, un Módulo II; donde el PDF no trae el II, ese
 *   lugar es un módulo EMERGENTE que define el centro.
 * - Primaria (Elementales, Avanzados): 12 Módulos Integrados Fundamentales
 *   (MIF), 3 por semestre, que integran las cuatro áreas alrededor de un tema
 *   generador; más 1 o 2 emergentes por semestre (hasta 400 h).
 */

''')
    f.write('export const MODULOS_SECUNDARIA_EPJA = ' + json.dumps(modsec, ensure_ascii=False, indent=2) + '\n\n')
    f.write('export const MIF_PRIMARIA_EPJA = ' + json.dumps(mifs, ensure_ascii=False, indent=2) + '\n\n')
    f.write('/** Horas de los módulos emergentes de cada semestre de la etapa. */\n')
    f.write('export const EMERGENTES_PRIMARIA_EPJA = ' + json.dumps(emerg, ensure_ascii=False, indent=2) + '\n')

for m in mifs:
    print(m['n'], m['titulo'], m['horas'], m['unidades'])
    for a, c in m['contenidos'].items():
        print('   ', a, c)
