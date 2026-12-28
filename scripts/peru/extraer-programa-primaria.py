"""Extrae del Programa curricular de Educación Primaria (Minedu) el texto LITERAL
de estándares (descripción del nivel al final de cada ciclo) y desempeños por
grado de las 7 competencias de Comunicación y Matemática del piloto de Perú.

Uso: python3 -I scripts/peru/extraer-programa-primaria.py RUTA/programa-curricular-educacion-primaria.pdf
Salida: scripts/peru/cneb-primaria-literal.csv (lo lee generar-cneb.py)

POR QUÉ pdfplumber y por columnas: los desempeños vienen en dos columnas
(1.º | 2.º, 3.º | 4.º, 5.º | 6.º). En texto plano se entremezclan. Una palabra es
de la columna donde EMPIEZA (misma regla que scripts/contenidos-oficiales/).
Las llamadas a nota al pie van en letra más chica y se descartan por tamaño.
"""
import csv
import pathlib
import re
import sys

import pdfplumber

RAIZ = pathlib.Path(__file__).resolve().parents[2]
SALIDA = RAIZ / 'scripts/peru/cneb-primaria-literal.csv'

COMPETENCIAS = {
    'SE COMUNICA ORALMENTE EN SU LENGUA MATERNA': ('Comunicación', 'oral'),
    'LEE DIVERSOS TIPOS DE TEXTOS ESCRITOS EN SU LENGUA MATERNA': ('Comunicación', 'lee'),
    'ESCRIBE DIVERSOS TIPOS DE TEXTOS EN SU LENGUA MATERNA': ('Comunicación', 'escribe'),
    'RESUELVE PROBLEMAS DE CANTIDAD': ('Matemática', 'cantidad'),
    'RESUELVE PROBLEMAS DE REGULARIDAD, EQUIVALENCIA Y CAMBIO': ('Matemática', 'regularidad'),
    'RESUELVE PROBLEMAS DE FORMA, MOVIMIENTO Y LOCALIZACIÓN': ('Matemática', 'forma'),
    'RESUELVE PROBLEMAS DE GESTIÓN DE DATOS E INCERTIDUMBRE': ('Matemática', 'datos'),
}
GRADOS = {'PRIMER': 1, 'SEGUNDO': 2, 'TERCER': 3, 'CUARTO': 4, 'QUINTO': 5, 'SEXTO': 6}
CICLO = {1: 'III', 2: 'III', 3: 'IV', 4: 'IV', 5: 'V', 6: 'V'}
# Páginas del PDF de las 7 competencias (Comunicación 152-179, Matemática 236-272).
RANGOS = [(150, 180), (234, 273)]
TAM_TEXTO = 8.5  # el cuerpo va en 9 pt; las llamadas a nota, más chicas
OFFSET_IMPRESO = 2  # página impresa = página del PDF - 2


def limpiar(t):
    t = re.sub(r'(\w)- (\w)', r'\1\2', t)  # «pro- ceso» → «proceso» (corte de línea)
    t = re.sub(r'\s+', ' ', t).strip()
    t = re.sub(r'\s+([.,;:)])', r'\1', t)
    return t


def lineas(palabras):
    """Agrupa palabras en líneas por su altura; devuelve [(x0, texto)]."""
    filas = []
    for w in sorted(palabras, key=lambda w: (round(w['top']), w['x0'])):
        if filas and abs(filas[-1][0] - w['top']) < 3:
            filas[-1][2].append(w)
        else:
            filas.append([w['top'], w['x0'], [w]])
    out = []
    for top, _, ws in filas:
        ws = sorted(ws, key=lambda w: w['x0'])
        t = ' '.join(x['text'] for x in ws)
        if PIE.fullmatch(t):
            continue
        out.append((ws[0]['x0'], t, top))
    return out


# Pie y cabecera de página que caen dentro de la columna.
PIE = re.compile(r'\d{1,3}|Ministerio( de Educación)?|Currículo Nacional|cn')


def items_de_columna(lins):
    """Convierte las líneas de una columna en desempeños. Los sub-puntos (más a
    la derecha) se pegan al desempeño que los anuncia, separados por «;»."""
    items, intro, x_vineta = [], True, None
    for x0, t, _ in lins:
        if t.startswith('•'):
            cuerpo = t[1:].strip()
            if x_vineta is None:
                x_vineta = x0
            if x0 <= x_vineta + 4:
                items.append([cuerpo, []])
            elif items:
                items[-1][1].append(cuerpo)
            intro = False
            continue
        if intro:
            continue
        if not items:
            items.append(['', []])
        if items[-1][1]:
            items[-1][1][-1] += ' ' + t
        else:
            items[-1][0] += ' ' + t
    return items, intro


def unir(item):
    cabeza, subs = item
    cabeza = limpiar(cabeza)
    if not subs:
        return cabeza
    subs = [limpiar(s).rstrip('.') for s in subs]
    subs = [s[0].lower() + s[1:] if s[:1].isupper() and not s[:2].isupper() else s for s in subs]
    return limpiar(cabeza.rstrip(':') + ': ' + '; '.join(subs) + '.')


def main(ruta):
    filas = []
    comp = None
    pendiente = {}  # grado → último desempeño (para continuar en la página siguiente)
    with pdfplumber.open(ruta) as pdf:
        for a, b in RANGOS:
            for n in range(a, b + 1):
                p = pdf.pages[n - 1]
                # Del texto por palabras: extract_text() duplica letras en los títulos en negrita.
                # Algunos títulos vienen dos veces superpuestos: se quitan las palabras repetidas.
                pal, vistos = [], set()
                for w in p.extract_words(extra_attrs=['size']):
                    clave = (w['text'], round(w['x0']), round(w['top']))
                    if clave not in vistos:
                        vistos.add(clave)
                        pal.append(w['text'])
                texto = ' '.join(pal)
                m = re.search(r'COMPETENCIA\s+[“"](.+?)[”"]', texto)
                if m:
                    nombre = re.sub(r'\s+', ' ', m.group(1)).strip().upper()
                    if nombre in COMPETENCIAS:
                        comp = COMPETENCIAS[nombre]
                        pendiente = {}
                    else:
                        comp = None
                if comp is None:
                    continue
                area, cid = comp
                ws = []
                for w in p.extract_words(extra_attrs=['size', 'upright']):
                    if not (w['upright'] and w['size'] >= TAM_TEXTO):
                        continue
                    # Texto superpuesto dos veces (negritas falsas): misma palabra casi en el mismo sitio.
                    if any(v['text'] == w['text'] and abs(v['x0'] - w['x0']) < 4 and abs(v['top'] - w['top']) < 4
                           for v in ws):
                        continue
                    ws.append(w)
                # Estándar: «Descripción del nivel … esperado al final del ciclo X»
                mc = re.search(r'esperado al final del ciclo (III|IV|V)\b', texto)
                if mc and 'Descripción del nivel' in texto:
                    cab = [w for w in ws if w['text'] == 'Descripción']
                    if cab:
                        top, x_ini = cab[0]['top'], cab[0]['x0'] - 5
                        cuerpo = [w for w in ws if w['top'] > top + 5 and w['x0'] >= x_ini]
                        lins = lineas(cuerpo)
                        # El párrafo termina en el primer salto grande entre líneas.
                        par, prev = [], None
                        for _, t, tp in lins:
                            if (prev is not None and tp - prev > 20) or t.startswith('DESEMPEÑOS'):
                                break
                            par.append(t)
                            prev = tp
                        filas.append([area, cid, 'estandar', mc.group(1), '', limpiar(' '.join(par)),
                                      n - OFFSET_IMPRESO, 'literal'])
                cabs = [w for w in ws if w['text'] == 'DESEMPEÑOS']
                grados = []
                for c in cabs:
                    sig = [w for w in ws if abs(w['top'] - c['top']) < 3 and w['x0'] > c['x0']]
                    sig = sorted(sig, key=lambda w: w['x0'])
                    nombres = [w['text'] for w in sig[:3]]
                    if len(nombres) >= 2 and nombres[0] == 'DE' and nombres[1] in GRADOS:
                        grados.append((c['x0'], c['top'], GRADOS[nombres[1]]))
                if len(grados) != 2:
                    continue
                grados.sort()
                (xa, top, ga), (xb, _, gb) = grados
                # El corte es la viñeta de la columna derecha (o 15 pt antes de su título).
                vin = [w['x0'] for w in ws if w['text'] == '•' and xa + 100 < w['x0'] < xb + 20]
                corte = min(vin) - 1 if vin else xb - 15
                fin = xb + (xb - xa) - 5  # más allá empiezan las notas al pie
                for g, x_min, x_max in ((ga, 0, corte), (gb, corte, fin)):
                    col = [w for w in ws if w['top'] > top + 8 and x_min <= w['x0'] < x_max
                           and w['top'] < p.height - 40]
                    items, sin_vinetas = items_de_columna(lineas(col))
                    if items and items[0][0] == '' and g in pendiente:
                        # continúa el desempeño de la página anterior
                        prev = pendiente[g]
                        if items[0][1]:
                            prev[1].extend(items[0][1])
                        items = items[1:]
                    for it in items:
                        fila = [area, cid, 'desempeno', CICLO[g], str(g), it, n - OFFSET_IMPRESO, 'literal']
                        filas.append(fila)
                        pendiente[g] = it
    salida = []
    for f in filas:
        if f[2] == 'desempeno':
            f = f[:5] + [unir(f[5])] + f[6:]
        if f[5]:
            salida.append(f)
    with SALIDA.open('w', encoding='utf-8', newline='') as fh:
        w = csv.writer(fh)
        w.writerow(['area', 'competencia_id', 'tipo', 'ciclo', 'grado', 'texto', 'pagina_impresa', 'estado'])
        w.writerows(salida)
    from collections import Counter
    c = Counter((f[1], f[2], f[4] or f[3]) for f in salida)
    for k in sorted(c):
        print(k, c[k])
    print(len(salida), 'filas →', SALIDA)


if __name__ == '__main__':
    main(sys.argv[1])
