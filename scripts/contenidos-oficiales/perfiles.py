"""Perfiles de salida POR AÑO, de los Planes y Programas 2023 al catálogo.

`cat_perfiles_salida` ya tenía un perfil por ÁREA (grado nulo), que es el del
egresado del nivel. Sirve como meta final, pero puesto en el PDC de un curso
concreto dice cosas falsas: el perfil de área de Matemática de Secundaria
menciona trigonometría, geometría analítica y matemática financiera, y una
maestra de 1° imprimía eso en el documento que entrega a su dirección aunque
en primero se vean números enteros, áreas y proporciones.

El PDF sí los trae por año. Este script los extrae y deja una migración; el
perfil por área se conserva como respaldo (`fetchPerfilSalida` cae a él si el
año no está).

    python3 scripts/contenidos-oficiales/perfiles.py

── Las dos maquetas ──────────────────────────────────────────────────
El perfil no está igual en los dos niveles, y por eso hay dos lectores:

- **Secundaria**: es una FRANJA a todo el ancho, entre el rótulo
  «PERFIL DE SALIDA DEL … AÑO» y el «CONTENIDOS DEL … AÑO» que le sigue.
- **Primaria**: es la COLUMNA IZQUIERDA de la misma tabla de contenidos. El
  borde no está en una x fija (va de 341 a 360) ni lo marcan las rayas: se
  deduce de las viñetas, que forman dos grupos. Es la misma heurística que
  usa primaria.py, pero quedándose con el grupo izquierdo en vez del derecho.
"""
import json
import re

import pdfplumber

from comun import lineas
from generar import AREA_PRIM  # Primaria rotula las áreas en MAYÚSCULAS
from rutas import PDF_PRIMARIA, PDF_SECUNDARIA, intermedio

ANIOS = {'PRIMER': '1°', 'SEGUNDO': '2°', 'TERCER': '3°',
         'CUARTO': '4°', 'QUINTO': '5°', 'SEXTO': '6°'}

AREAS_SEC = {'2.1': 'Biología-Geografía', '2.2': 'Física', '2.3': 'Química',
             '2.4': 'Matemática', '2.5': 'Técnica Tecnológica General',
             '2.6': 'Comunicación y Lenguajes', '2.7': 'Lengua Originaria',
             '2.8': 'Lengua Extranjera', '2.9': 'Ciencias Sociales',
             '2.10': 'Artes Plásticas y Visuales', '2.11': 'Educación Musical',
             '2.12': 'Educación Física y Deportes',
             '2.13': 'Cosmovisiones, Filosofía y Psicología',
             '2.14': 'Valores, Espiritualidades y Religiones'}

RX_PERFIL = r'PERFIL DE SALIDA DEL (PRIMER|SEGUNDO|TERCER|CUARTO|QUINTO|SEXTO) AÑO'
RX_CORTE = r'CONTENIDOS DEL (PRIMER|SEGUNDO|TERCER|CUARTO|QUINTO|SEXTO) AÑO|PLAN DE LECTURA|2\.\d+\.\s+[A-ZÁÉÍÓÚÑ]{4,}'


def limpiar(texto):
    """Junta el texto en viñetas de una línea cada una.

    El PDF parte palabras al cortar renglón («interrela- ciones»), pero el guion
    también aparece dentro del texto («causa- efecto»): sólo se pega cuando lo
    que sigue empieza en minúscula.

    Y deja glifos que no mapean a Unicode al final de algunas palabras
    («comunitaria�», «Tierra�»): son restos de la fuente del PDF, no
    parte del texto, así que se quitan.
    """
    t = ' '.join(texto.split())
    t = re.sub(r'([a-záéíóúñ]{2,})-\s+([a-záéíóúñ])', r'\1\2', t)
    t = t.replace('�', '')
    partes = [p.strip(' .;,') for p in re.split(r'\s*[•·]\s*', t) if p.strip(' .;,')]
    partes = [p for p in partes if len(p) > 20 and any(c.isalpha() for c in p)]
    return '\n'.join(f'• {p}' for p in partes)


def de_secundaria():
    """Franja entre el rótulo del perfil y el corte siguiente."""
    salida = {}
    with pdfplumber.open(PDF_SECUNDARIA) as pdf:
        area = None
        for p in pdf.pages:
            marcas = []
            for m in p.search(r'2\.\d+\.\s+[A-ZÁÉÍÓÚÑ]{4,}', regex=True):
                cod = re.match(r'(2\.\d+)', m['text']).group(1)
                if cod in AREAS_SEC:
                    marcas.append((m['top'], 'area', AREAS_SEC[cod]))
            for m in p.search(RX_PERFIL, regex=True):
                anio = ANIOS[re.search(r'DEL (\w+) AÑO', m['text']).group(1)]
                marcas.append((m['top'], 'perfil', anio))
            for m in p.search(RX_CORTE, regex=True):
                marcas.append((m['top'], 'corte', ''))
            marcas.sort()
            for k, (y, tipo, val) in enumerate(marcas):
                if tipo == 'area':
                    area = val
                elif tipo == 'perfil' and area:
                    fin = marcas[k + 1][0] if k + 1 < len(marcas) else p.height
                    crudo = ' '.join(s for _, s, _ in lineas(p, 0, 800, y + 8, fin))
                    txt = limpiar(crudo)
                    if txt:
                        salida.setdefault(('Secundaria', area, val), []).append(txt)
    return salida


def borde_contenidos(pagina):
    """Dónde arrancan las viñetas de la derecha: ahí acaba la columna del perfil."""
    xs = sorted(w['x0'] for w in pagina.extract_words() if w['text'] == '•')
    if not xs:
        return None
    grupo = [xs[0]]
    for x in xs[1:]:
        if x - grupo[-1] > 40:
            grupo = [x]
        else:
            grupo.append(x)
    return grupo[0] - 4


def de_primaria():
    """Columna izquierda de la tabla de contenidos.

    Primaria no rotula el perfil por año: el año sale de «4.x. Primer año de
    escolaridad» y el área de «ÁREA DE SABERES Y CONOCIMIENTOS: …», igual que
    en primaria.py. El perfil es todo lo que queda a la IZQUIERDA del borde que
    marcan las viñetas de contenidos.
    """
    DESDE, HASTA, XA_MIN = 44, 106, 44
    salida = {}
    with pdfplumber.open(PDF_PRIMARIA) as pdf:
        area = anio = None
        for i, p in enumerate(pdf.pages):
            if i < DESDE or i >= HASTA:
                continue
            ev = []
            for m in p.search(r'4\.\d+\.\s*(Primer|Segundo|Tercer|Cuarto|Quinto|Sexto)\s+año de escolaridad', regex=True):
                ev.append((m['top'], 'anio',
                           ANIOS[re.search(r'4\.\d+\.\s*(\w+)', m['text']).group(1).upper()]))
            for m in p.search(r'ÁREA DE SABERES Y CONOCIMIENTOS?:\s*\S[^\r\n]*', regex=True):
                bruto = m['text'].split(':', 1)[1].strip().rstrip('.')
                ev.append((m['top'], 'area', AREA_PRIM.get(bruto, bruto)))
            ev.sort()
            for _, tipo, val in ev:
                if tipo == 'anio':
                    anio = val
                else:
                    area = val
            if not (area and anio):
                continue
            borde = borde_contenidos(p)
            if not borde or borde < 150:      # sin dos grupos de viñetas no hay columna
                continue
            corte = min([m['top'] for m in p.search(
                r'PLAN DE LECTURA|CRITERIOS DE FORTALECIMIENTO', regex=True)] or [p.height])
            crudo = ' '.join(s for _, s, _ in lineas(p, XA_MIN, borde, 0, corte))
            txt = limpiar(crudo)
            if txt:
                salida.setdefault(('Primaria', area, anio), []).append(txt)
    return salida


if __name__ == '__main__':
    todo = {}
    todo.update(de_secundaria())
    todo.update(de_primaria())

    filas = []
    for (nivel, area, grado), trozos in sorted(todo.items()):
        # Un mismo perfil puede quedar partido entre dos páginas.
        texto = '\n'.join(dict.fromkeys('\n'.join(trozos).split('\n')))
        filas.append({'nivel': nivel, 'area': area, 'grado': grado, 'texto': texto})

    intermedio('perfiles_por_anio.json').write_text(
        json.dumps(filas, ensure_ascii=False, indent=1), encoding='utf-8')

    print(f'perfiles extraídos: {len(filas)}')
    for nivel in ('Primaria', 'Secundaria'):
        del_nivel = [f for f in filas if f['nivel'] == nivel]
        areas = sorted({f['area'] for f in del_nivel})
        print(f"  {nivel}: {len(del_nivel)} filas, {len(areas)} áreas")
        cortos = [f for f in del_nivel if len(f['texto']) < 120]
        if cortos:
            print(f'    ⚠ {len(cortos)} sospechosamente cortos:',
                  ', '.join(f"{f['area']} {f['grado']}" for f in cortos[:5]))
