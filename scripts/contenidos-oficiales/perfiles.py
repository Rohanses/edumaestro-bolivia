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

from comun import AREA_PRIM, lineas
from ligaduras import reparar, sospechas
from rutas import MIGRACIONES, PDF_PRIMARIA, PDF_SECUNDARIA, intermedio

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


#: Rótulo de componente del área («NÚMEROS Y OPERACIONES», «MADRE TIERRA») al
#: final de una viñeta: en realidad encabeza la SIGUIENTE.
#: El `^` no sobra: sin él la búsqueda arranca en el primer espacio y se deja
#: fuera la primera palabra («EL CUERPO Y SALUD INTEGRAL» salía «CUERPO Y SALUD
#: INTEGRAL»). Y el resto del renglón tiene que venir detrás de un espacio o de
#: un punto, que es lo que evita partir «NyPIOs» por la mitad.
RX_ROTULO = re.compile(
    r'(?:^|(?<=[\s.;,]))((?:[A-ZÁÉÍÓÚÑ]+\s+)*[A-ZÁÉÍÓÚÑ]{2,})$')


def limpiar(texto, primaria=False):
    """Junta el texto en viñetas de una línea cada una.

    El PDF parte palabras al cortar renglón («interrela- ciones»), pero el guion
    también aparece dentro del texto («causa- efecto»): sólo se pega cuando lo
    que sigue empieza en minúscula.

    Y deja glifos que no mapean a Unicode al final de algunas palabras
    («comunitaria�», «Tierra�»): son restos de la fuente del PDF, no
    parte del texto, así que se quitan.

    Con `primaria` se hacen además las dos cosas que sólo hacen falta en ese
    nivel, porque es su PDF el que las trae: reparar las ligaduras que su fuente
    no mapea (`ligaduras.py`) y devolver los rótulos de componente en MAYÚSCULAS
    a la viñeta que encabezan, que si no quedan colgando de la anterior
    («…de su contexto. MADRE TIERRA»). Secundaria no pasa por aquí a propósito:
    su extracción ya está cargada y verificada, y no hay por qué moverla.
    """
    t = ' '.join(texto.split())
    t = re.sub(r'([a-záéíóúñ]{2,})-\s+([a-záéíóúñ])', r'\1\2', t)
    t = t.replace('�', '')
    if primaria:
        t = reparar(t)
    partes = [p.strip(' .;,') for p in re.split(r'\s*[•·]\s*', t) if p.strip(' .;,')]
    if primaria:
        return '\n'.join(_con_rotulos(partes))
    partes = [p for p in partes if len(p) > 20 and any(c.isalpha() for c in p)]
    return '\n'.join(f'• {p}' for p in partes)


def _con_rotulos(partes):
    """Saca el rótulo del final de cada viñeta y lo pone a encabezar la siguiente."""
    fuera, pendiente = [], None
    for p in partes:
        m = RX_ROTULO.search(p)
        rotulo = None
        # un rótulo de una sola palabra tiene que ser largo: «GEOMETRÍA» sí, y las
        # siglas de área con las que acaban algunas viñetas («LC», «LO») no
        if m and (' ' in m.group(1) or len(m.group(1)) >= 6):
            rotulo, p = m.group(1), p[:m.start()].rstrip(' .;,')
        if len(p) > 20 and any(c.isalpha() for c in p):
            if pendiente:
                fuera.append(pendiente)
                pendiente = None
            fuera.append(f'• {p}')
        if rotulo:
            pendiente = rotulo
    if pendiente:
        # el rótulo abría la página siguiente: se guarda para que su viñeta lo
        # encuentre delante cuando se junten los trozos del área
        fuera.append(pendiente)
    return fuera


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


#: Fila de cabecera de la tabla. Los rótulos de las celdas van todos a la misma
#: altura, así que `lineas()` los devuelve pegados en un solo renglón —y con el
#: primer rótulo de componente detrás—: se recorta hasta «PERFIL DE SALIDA» en
#: vez de tirar el renglón entero, que se llevaría por delante ese rótulo.
RX_CABECERA = re.compile(r'(?:CAMPO|ÁREA) DE SABERES.{0,160}?PERFIL DE SALIDA\s*')
RX_CABECERA_SUELTA = re.compile(r'(?:(?:CAMPO|ÁREA) DE SABERES Y CONOCIMIENTOS?:?|PERFIL DE SALIDA)\s*')

#: Una marca no se lee a sí misma, y la franja que abre empieza bajo su renglón.
SALTO_MARCA = 8
#: Por debajo de esto no cabe una viñeta: es el hueco entre dos marcas seguidas.
FRANJA_MINIMA = 12


def de_primaria():
    """Columna izquierda de la tabla de contenidos.

    Primaria no rotula el perfil por año: el año sale de «4.x. Primer año de
    escolaridad» y el área de «ÁREA DE SABERES Y CONOCIMIENTOS: …», igual que
    en primaria.py. El perfil es todo lo que queda a la IZQUIERDA del borde que
    marcan las viñetas de contenidos.

    Y una página NO es de un área sola. El epígrafe de la siguiente aparece a
    media página, debajo del último logro de la anterior —lo mismo que ya avisa
    el LÉEME para los contenidos—, así que quedarse con la última marca y leer
    la página entera le colgaba a «Matemática 1°» el perfil de Ciencias
    Naturales, y de paso perdía diez de las 54 combinaciones porque el área que
    quedaba arriba no llegaba a guardarse nunca. Cada marca abre una franja y
    cierra la de encima: lo que está por arriba es de lo que venía, no de lo que
    empieza.
    """
    DESDE, HASTA, XA_MIN = 44, 106, 44
    salida = {}
    with pdfplumber.open(PDF_PRIMARIA) as pdf:
        area = anio = None
        for i, p in enumerate(pdf.pages):
            if i < DESDE or i >= HASTA:
                continue
            borde = borde_contenidos(p)
            if not borde or borde < 150:      # sin dos grupos de viñetas no hay columna
                continue
            corte = min([m['top'] for m in p.search(
                r'PLAN DE LECTURA|CRITERIOS DE FORTALECIMIENTO', regex=True)] or [p.height])
            ev = []
            for m in p.search(r'4\.\d+\.\s*(Primer|Segundo|Tercer|Cuarto|Quinto|Sexto)\s+año de escolaridad', regex=True):
                ev.append((m['top'], 'anio',
                           ANIOS[re.search(r'4\.\d+\.\s*(\w+)', m['text']).group(1).upper()]))
            for m in p.search(r'ÁREA DE SABERES Y CONOCIMIENTOS?:\s*\S[^\r\n]*', regex=True):
                bruto = m['text'].split(':', 1)[1].strip().rstrip('.')
                ev.append((m['top'], 'area', AREA_PRIM.get(bruto, bruto)))
            ev.sort()

            desde = 0.0
            for top, tipo, val in ev + [(corte, 'fin', None)]:
                fin = min(top, corte)
                if area and anio and fin - desde > FRANJA_MINIMA:
                    txt = _franja(p, XA_MIN, borde, desde, fin)
                    if txt:
                        salida.setdefault(('Primaria', area, anio), []).append(txt)
                if top >= corte:
                    break
                if tipo == 'anio':
                    anio = val
                else:
                    area = val
                desde = top + SALTO_MARCA
    return salida


def _franja(pagina, xa, xb, y0, y1):
    """Texto de la columna del perfil entre dos alturas, ya limpio."""
    crudo = ' '.join(s for _, s, _ in lineas(pagina, xa, xb, y0, y1))
    crudo = RX_CABECERA_SUELTA.sub('', RX_CABECERA.sub('', crudo))
    return limpiar(crudo, primaria=True)


MIGRACION_PRIM = '2026-08-25-perfiles-salida-por-anio-primaria.sql'

CABECERA_SQL = """-- Perfiles de salida POR AÑO de Primaria (Planes y Programas 2023, RM 1040/2022).
-- Extraídos con scripts/contenidos-oficiales/perfiles.py — no editar a mano.
--
-- POR QUÉ: Secundaria ya tiene los suyos; Primaria seguía cayendo al perfil por
-- ÁREA, que es el del egresado del NIVEL. En el PDC de un curso concreto eso
-- promete a la maestra de 1° lo que su curso no da.
--
-- Aquí sí sale la rejilla completa —9 áreas × 6 años— porque en Primaria la
-- norma no deja huecos: no hay área que empiece en 3°, como pasa en Secundaria
-- con Física y Química. Si faltan casillas es que falló la lectura del PDF.
--
-- El perfil por área NO se borra: `fetchPerfilSalida` lo sigue usando de
-- respaldo.
--
-- Idempotente: WHERE NOT EXISTS. Para REEMPLAZAR un texto ya cargado hay que
-- borrar antes esa fila; se eligió no pisar para que una reejecución no revierta
-- una corrección hecha a mano en el panel.

INSERT INTO public.cat_perfiles_salida
  (nivel, area, grado, texto)
SELECT v.nivel, v.area, v.grado, v.texto
FROM (VALUES
"""

PIE_SQL = """
) AS v(nivel, area, grado, texto)
WHERE NOT EXISTS (
  SELECT 1 FROM public.cat_perfiles_salida p
   WHERE p.nivel = v.nivel AND p.area = v.area AND COALESCE(p.grado, '') = v.grado
);
"""


def escribir_migracion(filas):
    """Deja la migración de Primaria lista para `cargar.py`.

    Sólo Primaria: la de Secundaria ya está aplicada y volver a generarla la
    haría divergir de lo que hay en la base.
    """
    prim = [f for f in filas if f['nivel'] == 'Primaria']
    if not prim:
        return None

    def cita(t):
        return "'" + t.replace("'", "''") + "'"

    valores = ',\n'.join(
        '  (%s, %s, %s, %s)' % (cita(f['nivel']), cita(f['area']),
                                cita(f['grado']), cita(f['texto']))
        for f in prim)
    destino = MIGRACIONES / MIGRACION_PRIM
    destino.write_text(CABECERA_SQL + valores + PIE_SQL, encoding='utf-8')
    return destino


#: Las nueve áreas de Primaria por los seis años: la rejilla tiene que salir
#: completa. A diferencia de Secundaria aquí la norma no deja huecos —no hay un
#: área que empiece en 3°—, así que cualquier casilla vacía es un fallo de
#: lectura, no un área que no exista.
AREAS_PRIM = 9
ANIOS_PRIM = 6


def _rejilla(filas, nivel):
    """Qué áreas y años salieron, para ver de un vistazo si falta alguna casilla."""
    del_nivel = [f for f in filas if f['nivel'] == nivel]
    areas = sorted({f['area'] for f in del_nivel})
    print(f"  {nivel}: {len(del_nivel)} filas, {len(areas)} áreas")
    for a in areas:
        grados = sorted(f['grado'] for f in del_nivel if f['area'] == a)
        print(f"    {a:42s} {' '.join(grados)}")
    cortos = [f for f in del_nivel if len(f['texto']) < 120]
    if cortos:
        print(f'    ⚠ {len(cortos)} sospechosamente cortos:',
              ', '.join(f"{f['area']} {f['grado']}" for f in cortos[:5]))
    return del_nivel


if __name__ == '__main__':
    antes = intermedio('perfiles_por_anio.json')
    previas = {(f['area'], f['grado']): f['texto']
               for f in json.loads(antes.read_text(encoding='utf-8'))
               if f['nivel'] == 'Secundaria'} if antes.exists() else {}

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

    if previas:
        movidas = [f"{f['area']} {f['grado']}" for f in filas
                   if f['nivel'] == 'Secundaria'
                   and previas.get((f['area'], f['grado']), f['texto']) != f['texto']]
        if movidas:
            # Secundaria ya está cargada. Si la copia del PDF que se tiene delante
            # no es la de entonces, su texto cambia y el JSON deja de coincidir con
            # lo que hay en la base: hay que mirar los cambios uno a uno y decidir,
            # porque la migración de Secundaria es un INSERT y no los va a aplicar.
            print(f'  ⚠ Secundaria: {len(movidas)} perfiles distintos de la corrida anterior')
            print('    ', ', '.join(movidas[:8]))

    print(f'perfiles extraídos: {len(filas)}')
    for nivel in ('Primaria', 'Secundaria'):
        _rejilla(filas, nivel)

    prim = [f for f in filas if f['nivel'] == 'Primaria']
    if len(prim) != AREAS_PRIM * ANIOS_PRIM:
        print(f'  ⚠ Primaria: {len(prim)} de {AREAS_PRIM * ANIOS_PRIM} casillas. '
              'La rejilla de arriba dice cuáles faltan.')

    destino = escribir_migracion(filas)
    if destino:
        print(f'  migración escrita: {destino.name} '
              f'({destino.stat().st_size // 1024} KB)')

    # Las ligaduras que `ligaduras.py` no supo reparar salen aquí en pares: hay
    # algún falso positivo (el corpus tampoco es un diccionario), pero es la
    # lista corta que hay que mirar antes de escribir la migración.
    pendientes = sospechas(' '.join(f['texto'] for f in prim).replace('\n', ' '))
    print(f'  ligaduras sin resolver (revisar): {len(pendientes)}')
    for x in pendientes[:20]:
        print('    ·', x)
