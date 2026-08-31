#!/usr/bin/env python3
"""Extrae los contenidos de las carreras de BTH desde los Planes y Programas.

El PDF trae, por carrera y año de escolaridad, una tabla de TRES COLUMNAS —una
por trimestre— con sus módulos y el desglose de cada uno. Eso es justo lo que le
falta al catálogo: hoy la mayoría de módulos de BTH entra al PDC con su título y
nada más, y el maestro no ve qué contiene.

CINCO TRAMPAS DEL DOCUMENTO. Las dos primeras ya las documenta el LEEME de este
directorio; las otras tres aparecieron aquí:

1. El lomo va GIRADO. Si no se filtra por `upright` se cuela en cada página.
2. Las tres columnas se entremezclan si se extrae texto plano o con
   `extract_tables()`. Hay que ir por posición: una palabra pertenece a la
   columna donde EMPIEZA (su `x0`), nunca a la que la cruza.
3. Los cortes entre columnas NO se pueden estimar a ojo desde los encabezados.
   Medidos así daban 330 y 560, y con esos «ADMINISTRACIÓN» —que empieza en
   x≈300— caía en la columna anterior: salía «GEOGRAFÍA TURÍSTICA
   ADMINISTRACIÓN», dos módulos de trimestres distintos pegados en uno. Los
   bordes reales los dibuja la propia tabla y están en 289 y 515.
4. EL DOCUMENTO TIENE DOS FORMATOS DISTINTOS y hay que leer los dos. Cinco
   carreras (Gastronomía, Agropecuaria, Viticultura, Turismo, Mecánica
   Automotriz) titulan «4TO AÑO DE EDUCACIÓN…» y rotulan cada módulo con
   «MÓDULO n» y su desglose numerado. Las otras treinta y dos titulan «PERFIL DE
   SALIDA DEL CUARTO AÑO DE ESCOLARIDAD» y no escriben «MÓDULO» en ninguna
   parte: el módulo es la línea en mayúsculas y su desglose son las líneas con
   viñeta que le siguen.
5. Un módulo puede abrirse al final de una página y terminar en la siguiente,
   con su título incluido. Por eso cada gramática devuelve aparte lo que venía
   ANTES de su primer módulo: eso continúa el módulo que quedó abierto.

    python scripts/contenidos-oficiales/extraer_bth.py --carrera "TURISMO Y HOTELERÍA"
    python scripts/contenidos-oficiales/extraer_bth.py --todas
"""
import argparse
import csv
import re
import unicodedata
from pathlib import Path

import pdfplumber

REPO = Path(__file__).resolve().parents[2]
PDF = REPO / '_material-fuente/fuentes-oficiales-sep/06-bth/planes-programas-bth-2023.pdf'
DESTINO = Path(__file__).resolve().parent / 'salida-bth'

MARCA_CARRERA = 'OBJETIVO HOLISTICO DE LA CARRERA'
CORTES = (289, 515)   # respaldo si una página no trae las líneas de la tabla
NOTAS = 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'

# Los dos rótulos del año conviven en el mismo documento (trampa 4).
RE_ANIO = re.compile(
    r'\b(4TO|5TO|6TO|CUARTO|QUINTO|SEXTO)\s+ANO\s+DE\s+(EDUCACION|ESCOLARIDAD)')
ANIOS = {'4TO': '4°', 'CUARTO': '4°', '5TO': '5°', 'QUINTO': '5°',
         '6TO': '6°', 'SEXTO': '6°'}

# El punto es OBLIGATORIO: sin él, «6 AÑOS» del título «CRECIMIENTO DEL NIÑO
# HASTA LOS 6 AÑOS» se leía como un contenido numerado y partía el título.
RE_SUBINCISO = re.compile(r'^\d+(\.\d+)*\.\s+\S')
# «MÓDULO» seguido de su número, con dos puntos opcionales —el documento escribe
# «MÓDULO: 9» una sola vez, en Agropecuaria, y sin admitirlos ese módulo se
# perdía—. La palabra suelta no sirve para reconocer la gramática: «MÓDULO DE
# ELASTICIDAD» es un contenido real de Construcción Civil, y bastaba para que esa
# carrera se leyera con la gramática equivocada y saliera vacía.
RE_MODULO = re.compile(r'^M[OÓ]DULO:?\s+([IVXL]+|\d+)', re.I)
RE_NOMBRE = re.compile(r'^[A-ZÁÉÍÓÚÑ][A-ZÁÉÍÓÚÑ 0-9,:\-]+$')
# Cabeceras que se cuelan como si fueran modulos cuando una pagina cierra un año
# arriba y abre el siguiente abajo: la franja de arriba arrastra el titulo del
# documento, el objetivo de la carrera o el perfil de salida.
RE_BASURA = re.compile(
    r'PLANES Y PROGRAMAS|OBJETIVO HOL|PERFIL DE SALIDA|^CONTENIDOS|TRIMESTRE$')
# Las viñetas son de fuente simbólica (Wingdings/Symbol), no el bullet Unicode.
VINETAS = '•'


def sin_tildes(t):
    return ''.join(c for c in unicodedata.normalize('NFKD', t)
                   if not unicodedata.combining(c)).upper()


def limpiar(t):
    """Normaliza espacios y unifica las viñetas en «•».

    La viñeta NO se borra: en la mayor parte del documento es el único indicio
    de dónde empieza cada contenido. Sin ella, «Responsabilidades y derechos del
    trabajador y / empleador» se leería como dos contenidos distintos."""
    return re.sub(r'\s+', ' ', re.sub('[' + VINETAS + ']', '•', t)).strip()


def texto_derecho(pagina):
    return pagina.filter(lambda o: o.get('upright', True)).extract_text() or ''


def cortes_de(pagina):
    """Bordes verticales reales de la tabla de esta página."""
    xs = sorted({round(l['x0']) for l in pagina.lines if abs(l['x0'] - l['x1']) < 2}
                | {round(r['x0']) for r in pagina.rects if r['width'] < 3})
    agrupados = []
    for x in [x for x in xs if 200 < x < 620]:
        if not agrupados or x - agrupados[-1] > 20:
            agrupados.append(x)
    return tuple(agrupados[:2]) if len(agrupados) >= 2 else CORTES


def tope_tabla(pagina, bajo=0, sobre=None):
    """Altura de la fila «PRIMER/SEGUNDO/TERCER TRIMESTRE» que haya entre `bajo`
    y `sobre`, o 0 si no hay ninguna —que es el caso de una franja cuya tabla
    viene abierta de la página anterior y por tanto no repite el encabezado.

    Todo lo que va por encima es el objetivo holístico y el perfil de salida:
    párrafos a ancho completo que, troceados por columnas, ensucian la tabla con
    frases partidas por la mitad. Se toma el borde INFERIOR de la palabra, no el
    superior más un margen: con 14 pt de margen se recortaba también la primera
    fila de contenido —que empieza 12 pt más abajo— y cada página perdía su
    primer módulo."""
    bordes = [w['bottom'] for w in pagina.extract_words()
              if w.get('upright', True) and 'TRIMESTRE' in sin_tildes(w['text'])
              and w['bottom'] > bajo and (sobre is None or w['bottom'] < sobre)]
    return min(bordes) + 1 if bordes else 0


def rotulos_de_anio(pagina):
    """[(altura, año)] de los rótulos de año de escolaridad de esta página.

    Se necesita la ALTURA, no sólo el año: una misma página puede cerrar un año
    y abrir el siguiente —en Agropecuaria, 5° arriba y 6° a media página—, y
    dando la página entera al último año leído se perdían los módulos de arriba
    junto con el recorte de cabecera."""
    marcas = []
    for l in pagina.filter(lambda o: o.get('upright', True)).extract_text_lines():
        encontrado = RE_ANIO.search(sin_tildes(l['text']))
        if encontrado:
            marcas.append((l['top'], ANIOS[encontrado.group(1)]))
    return sorted(marcas)


def lineas_por_columna(pagina, desde=0, hasta=None):
    """{trimestre: [línea, …]} respetando la columna donde empieza cada palabra."""
    a, b = cortes_de(pagina)
    pie = pagina.height - 70
    filas = {}
    for w in pagina.extract_words():
        if not w.get('upright', True) or w['top'] < desde:
            continue
        if hasta is not None and w['top'] >= hasta:
            continue
        # El número de página se pegaba al final del último contenido de la
        # columna («Introducción a la administración 109 109»). Va solo y es
        # numérico, así que basta descartar cifras sueltas del pie.
        if w['top'] > pie and w['text'].strip().isdigit():
            continue
        col = 1 if w['x0'] < a else (2 if w['x0'] < b else 3)
        filas.setdefault((col, round(w['top'] / 4)), []).append(w)  # 4 pt de holgura
    salida = {1: [], 2: [], 3: []}
    for (col, _), ws in sorted(filas.items()):
        texto = limpiar(' '.join(w['text'] for w in sorted(ws, key=lambda w: w['x0'])))
        if texto:
            salida[col].append(texto)
    return salida


def indice_de_carreras(pdf):
    """[(página_inicial, nombre)] de cada carrera, en orden del documento.

    El nombre es la última línea en mayúsculas antes de «OBJETIVO HOLÍSTICO DE
    LA CARRERA» —no siempre la inmediata: a veces arrastra viñetas de contenidos
    de la página anterior—. Se descarta la portada, que trae esa misma marca
    precedida del título del documento y no es ninguna carrera."""
    indice = []
    for i, p in enumerate(pdf.pages):
        lineas = [l.strip() for l in texto_derecho(p).splitlines() if l.strip()]
        for j, l in enumerate(lineas):
            if MARCA_CARRERA not in sin_tildes(l):
                continue
            for k in range(j - 1, max(-1, j - 6), -1):
                c = lineas[k].strip(' .:')
                if RE_NOMBRE.match(c) and 4 < len(c) < 60 \
                        and not c.startswith('PLANES Y PROGRAMAS'):
                    indice.append((i, c))
                    break
            break
    return indice


def paginas_de_carrera(indice, carrera, total):
    """Rango [inicio, fin) de la carrera dentro del documento."""
    for n, (i, nombre) in enumerate(indice):
        if sin_tildes(nombre) == sin_tildes(carrera):
            return i, (indice[n + 1][0] if n + 1 < len(indice) else total)
    return None, None


def es_titulo(t):
    letras = [c for c in t if c.isalpha()]
    return len(letras) >= 4 and all(c.isupper() for c in letras)


def abre_contenido(texto, con_vineta):
    return con_vineta or bool(RE_SUBINCISO.match(texto))


def modulos_numerados(lineas):
    """Gramática de las cinco carreras que rotulan «MÓDULO n».

    El título puede ocupar VARIAS líneas —va desde el «MÓDULO n» hasta el primer
    subinciso—. Tomar sólo la línea siguiente dejaba títulos partidos («DE
    MODALIDAD DE GRADUACIÓN», sin su «TALLER»)."""
    modulos, previas, titulo, desglose, dentro = [], [], [], [], False

    def cerrar():
        # Se guarda aunque el título esté vacío: un «MÓDULO 15» puede quedar al
        # pie de la columna con su título ya en la página siguiente.
        if dentro:
            modulos.append((' '.join(titulo), list(desglose)))

    for l in lineas:
        if RE_MODULO.match(l):
            cerrar()
            titulo, desglose, dentro = [], [], True
            continue
        if not dentro:
            previas.append(l)
            continue
        if RE_SUBINCISO.match(l):
            desglose.append(l)
        elif desglose:
            desglose[-1] += ' ' + l      # el contenido sigue en la línea de abajo
        else:
            titulo.append(l)
    cerrar()
    return previas, modulos


def modulos_con_vineta(lineas):
    """Gramática de las otras treinta y dos carreras: no escriben «MÓDULO» en
    ninguna parte. El módulo es la línea en mayúsculas; su desglose son las
    líneas con viñeta que le siguen, y una línea sin viñeta continúa la
    anterior."""
    modulos, previas = [], []

    for l in lineas:
        con_vineta = l.startswith('•')
        texto = l.lstrip('• ').strip()
        if not texto:
            continue
        if not con_vineta and es_titulo(texto):
            # Dos líneas de título seguidas son un solo título largo.
            if modulos and not modulos[-1][1] and es_titulo(modulos[-1][0]):
                modulos[-1] = (modulos[-1][0] + ' ' + texto, modulos[-1][1])
            else:
                modulos.append((texto, []))
            continue
        if not modulos:
            previas.append(l)
            continue
        desglose = modulos[-1][1]
        if abre_contenido(texto, con_vineta) or not desglose:
            desglose.append(texto)
        else:
            desglose[-1] = (desglose[-1] + ' ' + texto).strip()
    return previas, modulos


def modulos_de_columna(lineas, numerada):
    """La gramática se decide UNA VEZ POR CARRERA, no por columna: en las páginas
    de continuación no se repite «MÓDULO», y decidiéndolo por columna Turismo
    pasaba de sus 14 módulos reales a 44 trozos."""
    return modulos_numerados(lineas) if numerada else modulos_con_vineta(lineas)


def continuar(lista, previas):
    """Vuelca en el último módulo abierto lo que traía la página siguiente."""
    if not previas or not lista:
        return
    titulo, desglose = lista[-1]
    for l in previas:
        con_vineta = l.startswith('•')
        texto = l.lstrip('• ').strip()
        if not texto:
            continue
        nuevo = abre_contenido(texto, con_vineta)
        if not titulo and not nuevo:
            titulo = (titulo + ' ' + texto).strip()
        elif nuevo or not desglose:
            desglose.append(texto)
        else:
            desglose[-1] = (desglose[-1] + ' ' + texto).strip()
    lista[-1] = (titulo, desglose)


def extraer(pdf, carrera, indice):
    ini, fin = paginas_de_carrera(indice, carrera, len(pdf.pages))
    if ini is None:
        return []

    paginas = [pdf.pages[i] for i in range(ini, fin)]
    numerada = any(RE_MODULO.match(l.strip())
                   for p in paginas for l in texto_derecho(p).splitlines())

    anio, acumulado = None, {}
    for pagina in paginas:
        # Franjas de la página: (año, desde, hasta). Normalmente una sola.
        franjas, alto = [], 0
        for altura, nuevo in rotulos_de_anio(pagina):
            if nuevo == anio:
                continue                       # el rótulo se repite en la misma página
            if anio:   # lo de arriba cierra el año anterior; si no repite
                       # encabezado es porque su tabla viene de la página previa
                franjas.append((anio, tope_tabla(pagina, alto, altura), altura))
            anio, alto = nuevo, altura
        if anio is None:
            continue
        franjas.append((anio, tope_tabla(pagina, alto), None))

        for ese_anio, desde, hasta in franjas:
            for trimestre, lineas in lineas_por_columna(pagina, desde, hasta).items():
                previas, modulos = modulos_de_columna(lineas, numerada)
                lista = acumulado.setdefault((ese_anio, trimestre), [])
                continuar(lista, previas)
                lista.extend((t, list(d)) for t, d in modulos)

    filas = []
    for (anio, trimestre), lista in sorted(acumulado.items()):
        vivos = []
        for titulo, desglose in lista:
            titulo = limpiar(titulo).upper()
            if not titulo or RE_BASURA.search(titulo):
                continue
            # El mismo modulo puede volver a abrirse al pasar de pagina; se
            # unen sus desgloses en vez de dejar dos filas iguales.
            igual = next((v for v in vivos if v[0] == titulo), None)
            if igual:
                igual[1].extend(s for s in desglose if s not in igual[1])
            else:
                vivos.append((titulo, list(desglose)))
        for orden, (titulo, desglose) in enumerate(vivos, 1):
            filas.append({
                'nivel': 'BTH', 'area': carrera, 'grado': anio, 'trimestre': trimestre,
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
            print(f'{c:44} {len(filas):3} modulos - {con:3} con desglose')
            total += filas

    destino = DESTINO / 'contenidos-bth-extraido.csv'
    with open(destino, 'w', encoding='utf-8-sig', newline='') as f:
        w = csv.DictWriter(f, fieldnames=list(total[0].keys()), delimiter=';')
        w.writeheader()
        w.writerows(total)
    print(f'\n{destino.relative_to(REPO)}: {len(total)} filas')


if __name__ == '__main__':
    main()
