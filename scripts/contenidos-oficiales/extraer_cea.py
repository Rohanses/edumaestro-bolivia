#!/usr/bin/env python3
"""Extrae los módulos de las carreras técnicas de CEA (EPJA).

Hermano de `extraer_bth.py`, con el que comparte la gramática y casi todas las
trampas —por eso importa de él en vez de duplicar—. Lo que cambia:

1. La tabla tiene CUATRO columnas, no tres, y no son trimestres sino los cuatro
   semestres de la carrera, que son exactamente las cuatro etapas que ya usa la
   aplicación: Técnico Básico · Técnico Auxiliar · Técnico Medio I · Medio II.
2. Cada carrera se reconoce por su encabezado «CARRERA: X».
3. Hay DOS tablas por carrera y sólo sirve la segunda. La de «4. ORGANIZACIÓN
   CURRICULAR» es la malla —los módulos con su carga horaria— y la de
   «5. CONTENIDOS MÍNIMOS» es la que trae el desglose. Leerlas juntas mezcla el
   nombre del módulo con el de la malla y parte los títulos.

El documento numera sus carreras hasta la 21 pero salta la 3: son 20, contadas
por el índice y por el encabezado de cada sección.

    python scripts/contenidos-oficiales/extraer_cea.py --carrera "GASTRONOMÍA"
    python scripts/contenidos-oficiales/extraer_cea.py --todas
"""
import argparse
import csv
import re
from pathlib import Path

import pdfplumber

from extraer_bth import (RE_MODULO, continuar, limpiar, modulos_numerados,  # noqa: F401
                         sin_tildes, texto_derecho)

REPO = Path(__file__).resolve().parents[2]
PDF = (REPO / '_material-fuente/fuentes-oficiales-sep/05-alternativa-epja'
       / 'planes-programas-tecnica-epja-2023.pdf')
DESTINO = Path(__file__).resolve().parent / 'salida-cea'

# Las cuatro columnas de la tabla son los cuatro semestres, y ésas son las
# etapas que ya usa la aplicación.
ETAPAS = ['Técnico Básico', 'Técnico Auxiliar', 'Técnico Medio I', 'Técnico Medio II']
MARGEN_IZQUIERDO = 115          # a la izquierda va la columna de rótulos «NIVEL»
CORTES = (275, 435, 595)        # respaldo si una página no dibuja sus líneas
NOTAS = 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'

RE_CARRERA = re.compile(r'^CARRERA:\s*(.+)$')
# El rótulo que abre la tabla buena es la SECCIÓN 5, y se reconoce por su número
# y su posición —a la izquierda de la tabla—, no por su texto: en Fruticultura
# el documento la titula «5. ORGANIZACIÓN CURRICULAR», repitiendo por error el
# título de la sección 4, y buscando «CONTENIDOS MÍNIMOS» esa carrera salía con
# cero módulos.
RE_SECCION_5 = re.compile(r'^5\.?\s+[A-ZÁÉÍÓÚÑ]')


def cortes_de(pagina):
    """Los tres bordes interiores de la tabla de cuatro columnas.

    NO se toman los tres primeros bordes verticales que aparezcan: la tabla
    dibuja además bordes internos de celda —en la página de Parvularia hay uno
    en 192— y quedarse con ésos partía la primera columna en dos, con lo que el
    título salía desordenado y su «MÓDULO I» se perdía. Se busca, para cada
    corte canónico, el borde real más cercano; si no hay ninguno cerca, vale el
    canónico. Todas las páginas del documento miden lo mismo."""
    xs = ({round(l['x0']) for l in pagina.lines if abs(l['x0'] - l['x1']) < 2}
          | {round(r['x0']) for r in pagina.rects if r['width'] < 3})
    cortes = []
    for canonico in CORTES:
        cerca = [x for x in xs if abs(x - canonico) <= 25]
        cortes.append(min(cerca, key=lambda x: abs(x - canonico)) if cerca else canonico)
    return tuple(cortes)


def altura_de_contenidos(pagina):
    """Altura del rótulo de la sección 5, o None si no está en esta página."""
    for l in pagina.filter(lambda o: o.get('upright', True)).extract_text_lines():
        if l['x0'] < MARGEN_IZQUIERDO and RE_SECCION_5.match(l['text'].strip()):
            return l['bottom']
    return None


def bajo_encabezado(pagina, desde):
    """Baja el corte por debajo de la fila «1º SEM. · 2º SEM. …», si está aquí.

    Entre el rótulo de la sección y la primera fila de módulos va el encabezado
    de la tabla, que sin esto entraba como si fuera texto del primer módulo."""
    bordes = [w['bottom'] for w in pagina.extract_words()
              if w.get('upright', True) and w['top'] > desde
              and sin_tildes(w['text']).strip() in ('SEM.', 'SEM')]
    return max(bordes) + 1 if bordes else desde


def lineas_por_columna(pagina, desde=0):
    """{etapa: [línea, …]} según la columna donde EMPIEZA cada palabra."""
    cortes = cortes_de(pagina)
    pie = pagina.height - 60
    filas = {}
    for w in pagina.extract_words():
        if not w.get('upright', True) or w['x0'] < MARGEN_IZQUIERDO or w['top'] < desde:
            continue
        if w['top'] > pie and w['text'].strip().isdigit():
            continue                      # número de página
        col = sum(1 for x in cortes if w['x0'] >= x)
        filas.setdefault((col, round(w['top'] / 4)), []).append(w)
    salida = {c: [] for c in range(4)}
    for (col, _), ws in sorted(filas.items()):
        texto = limpiar(' '.join(w['text'] for w in sorted(ws, key=lambda w: w['x0'])))
        if texto and col < 4:
            salida[col].append(texto)
    return salida


def indice_de_carreras(pdf):
    """[(página, nombre)] de cada carrera, por su encabezado «CARRERA:»."""
    indice = []
    for i, p in enumerate(pdf.pages):
        for l in texto_derecho(p).splitlines():
            encontrado = RE_CARRERA.match(l.strip())
            if not encontrado:
                continue
            nombre = re.sub(r'\s+', ' ', encontrado.group(1)).strip(' .:')
            if nombre and (not indice or indice[-1][1] != nombre):
                indice.append((i, nombre))
            break
    return indice


def extraer(pdf, carrera, indice):
    ini = fin = None
    for n, (i, nombre) in enumerate(indice):
        if sin_tildes(nombre) == sin_tildes(carrera):
            ini = i
            fin = indice[n + 1][0] if n + 1 < len(indice) else len(pdf.pages)
    if ini is None:
        return []

    acumulado, empezado = {c: [] for c in range(4)}, False
    for i in range(ini, fin):
        pagina = pdf.pages[i]
        altura = altura_de_contenidos(pagina)
        if altura is not None:
            empezado = True             # aquí arranca la tabla que sirve
        elif not empezado:
            continue                    # todavía estamos en la malla curricular
        desde = bajo_encabezado(pagina, altura or 0)
        for col, lineas in lineas_por_columna(pagina, desde).items():
            previas, modulos = modulos_numerados(lineas)
            continuar(acumulado[col], previas)
            acumulado[col].extend((t, list(d)) for t, d in modulos)

    filas = []
    for col, lista in acumulado.items():
        vivos = []
        for titulo, desglose in lista:
            titulo = limpiar(titulo).upper()
            if not titulo:
                continue
            igual = next((v for v in vivos if v[0] == titulo), None)
            if igual:
                igual[1].extend(s for s in desglose if s not in igual[1])
            else:
                vivos.append((titulo, list(desglose)))
        for orden, (titulo, desglose) in enumerate(vivos, 1):
            filas.append({
                'nivel': 'CEA', 'area': carrera, 'grado': ETAPAS[col],
                'trimestre': (orden - 1) // 4 + 1,
                'semana_del_trimestre': (orden - 1) % 4 + 1,
                'titulo': titulo,
                'descripcion': '\n'.join('• ' + s for s in desglose),
                'notas': NOTAS,
            })
    return filas


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--carrera')
    ap.add_argument('--todas', action='store_true')
    args = ap.parse_args()

    DESTINO.mkdir(exist_ok=True)
    with pdfplumber.open(PDF) as pdf:
        indice = indice_de_carreras(pdf)
        objetivo = [n for _, n in indice] if args.todas else [args.carrera]

        total = []
        for c in objetivo:
            filas = extraer(pdf, c, indice)
            con = sum(1 for f in filas if f['descripcion'])
            etapas = len({f['grado'] for f in filas})
            print(f'{c:36} {len(filas):3} modulos - {con:3} con desglose - {etapas} etapas')
            total += filas

    destino = DESTINO / 'contenidos-cea-extraido.csv'
    with open(destino, 'w', encoding='utf-8-sig', newline='') as f:
        w = csv.DictWriter(f, fieldnames=list(total[0].keys()), delimiter=';')
        w.writeheader()
        w.writerows(total)
    print(f'\n{destino.relative_to(REPO)}: {len(total)} filas')


if __name__ == '__main__':
    main()
