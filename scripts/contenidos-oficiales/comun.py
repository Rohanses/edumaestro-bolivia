"""Utilidades para leer las tablas de contenidos de los Planes y Programas 2023.

El PDF pone los contenidos en columnas; recortar la página con crop() arrastra
palabras de la columna vecina, así que una palabra se asigna a la columna donde
EMPIEZA (su x0), no donde cae su caja.
"""
import re

#: Primaria rotula las áreas en MAYÚSCULAS, con y sin tilde. Vive aquí y no en
#: generar.py porque ese módulo hace su trabajo al importarse: `perfiles.py` sólo
#: quiere el diccionario y acababa exigiendo los JSON intermedios del pipeline.
AREA_PRIM = {
    'ARTES PLÁSTICAS Y VISUALES': 'Artes Plásticas y Visuales',
    'ARTES PLASTICAS Y VISUALES': 'Artes Plásticas y Visuales',
    'CIENCIAS NATURALES': 'Ciencias Naturales',
    'CIENCIAS SOCIALES': 'Ciencias Sociales',
    'COMUNICACIÓN Y LENGUAJES': 'Comunicación y Lenguajes',
    'EDUCACIÓN FÍSICA Y DEPORTES': 'Educación Física y Deportes',
    'EDUCACIÓN MUSICAL': 'Educación Musical',
    'MATEMÁTICA': 'Matemática',
    'TÉCNICA TECNOLÓGICA': 'Técnica Tecnológica',
    'VALORES ESPIRITUALIDADES Y RELIGIONES': 'Valores, Espiritualidades y Religiones',
}


#: El lomo del PDF («Educación Primaria Comunitaria Vocacional» de canto) cae
#: dentro del marco de la tabla. Se filtraba por nombre, pero la lista no basta:
#: el texto va girado y pdfplumber ordena sus letras por posición, así que
#: «avitcudorP» sale a veces como «avticudorP» y se colaba —hay cuatro perfiles
#: de Secundaria ya cargados que lo llevan impreso—. Lo que no falla es que va
#: girado: `upright` es False. La lista se queda de red por si alguna palabra del
#: lomo llegara derecha.
LOMO = {'nóicacudE','airamirP','airatinumoC','lanoicacoV','airadnuceS','avitcudorP',
        'senalP','samargorP','oidutsE'}

def lineas(page, xa, xb, y0, y1):
    palabras = [w for w in page.extract_words()
                if xa <= w['x0'] < xb and y0 <= w['top'] < y1
                and w['upright'] and w['text'] not in LOMO]
    palabras.sort(key=lambda w: (round(w['top'] / 4), w['x0']))
    fuera, actual, tope = [], [], None
    for w in palabras:
        if tope is None or abs(w['top'] - tope) <= 4:
            actual.append(w); tope = w['top'] if tope is None else tope
        else:
            fuera.append((tope, _limpiar_renglon(actual))); actual, tope = [w], w['top']
    if actual: fuera.append((tope, _limpiar_renglon(actual)))
    limpias = [(t, re.sub(r'\s+\d{1,3}$', '', ' '.join(s.split())).strip(), x)
               for t, (s, x) in fuera if s]
    return limpias


def _limpiar_renglon(palabras):  # devuelve (texto, x0 del primer término)
    """Quita de un renglón lo que en realidad es de la columna vecina.

    El borde entre columnas no es limpio: hay líneas del perfil de salida que se
    pasan unos puntos y caen dentro de la ventana de los contenidos. Se reconocen
    por dos formas: quedan ANTES de la viñeta del contenido («de • La alimentación»)
    o quedan sueltas al final, separadas por el hueco entre columnas («…mujeres. su»).
    Una viñeta siempre abre renglón, así que nada legítimo la precede.
    """
    # un renglón de una sola palabra corta no es un contenido ni una continuación:
    # es una palabra suelta de la columna vecina («…climático.» y aparte «y»)
    if len(palabras) == 1 and len(palabras[0]['text']) <= 3: return '', 0
    ultima = max((i for i, w in enumerate(palabras) if w['text'] == '•'), default=0)
    palabras = palabras[ultima:]
    while len(palabras) > 1 and len(palabras[-1]['text']) <= 3 \
            and palabras[-1]['x0'] - palabras[-2]['x1'] > 25:
        palabras = palabras[:-1]
    return ' '.join(w['text'] for w in palabras), palabras[0]['x0']

def unir(previo, nuevo):
    """Un guion AL FINAL de la línea corta una palabra («mou-» + «se»); el guion del
    texto («causa- efecto») va en medio y se conserva."""
    if previo.endswith('-') and nuevo[:1].islower():
        return previo[:-1] + nuevo
    return previo + ' ' + nuevo

SUB = ('-', 'ͳ', '–', '—', '‐', '*')

def acumular(items, clave, texto, comp, pag, venia_comp=False, x=None, x_vineta=None):
    """Clasifica una línea: viñeta = contenido nuevo, subviñeta = subtema,
    MAYÚSCULAS = componente del área, y cualquier otra = continuación.

    Con una excepción que cambia el sentido de la jerarquía: en varias áreas
    (Comunicación de 4° a 6° de Primaria, y de Secundaria) el TEMA va SIN viñeta
    y las viñetas que le siguen son sus subtemas. Se reconoce por la sangría: el
    encabezado arranca a la izquierda de donde arrancan las viñetas. Sin esto, el
    encabezado se pegaba al final del tema anterior («Dubitativas Taller
    ortográfico: …») y sus subtemas quedaban sueltos como temas de una palabra
    («Concepto», «Estructura»).

    Devuelve (componente, si_esta_linea_era_componente): los títulos de componente
    ocupan varias líneas y hay que volver a juntarlos."""
    b = texto
    letras = [c for c in b if c.isalpha()]
    # la continuación de una viñeta va sangrada, a la derecha de donde arranca la
    # viñeta; el encabezado de tema arranca a su misma altura (o un poco antes)
    encabezado = (x is not None and x_vineta is not None and x <= x_vineta + 3
                  and len(b) > 3 and b[0] not in SUB and b[0] != '•')
    if b[0] == '•':
        nuevo = b.lstrip('•').strip()
        # si el último ítem es un encabezado de tema, esta viñeta es subtema suyo
        if items and _mismo(items[-1], clave) and items[-1].get('encabezado'):
            items[-1]['subs'].append(nuevo)
        else:
            items.append({**clave, 'comp': comp, 'texto': nuevo, 'subs': [], 'pag': pag})
    elif b[0] in SUB and len(b) > 2:
        if items and _mismo(items[-1], clave): items[-1]['subs'].append(b[1:].strip())
    elif letras and all(c.isupper() for c in letras):
        return (unir(comp, b) if venia_comp and comp else b), True
    elif encabezado:
        # un encabezado largo ocupa dos renglones y el segundo no va sangrado: se
        # reconoce porque el primero quedó a media frase y el segundo abre en
        # minúscula («…inferencial y crítico, y» + «escritura»). Dos encabezados
        # seguidos de verdad abren en mayúscula («Lengua Originaria (LO)»)
        previo = items[-1] if items and _mismo(items[-1], clave) else None
        if (previo and previo.get('encabezado') and not previo['subs']
                and previo['texto'][-1] not in '.:)' and b[:1].islower()):
            previo['texto'] = unir(previo['texto'], b)
        else:
            items.append({**clave, 'comp': comp, 'texto': b, 'subs': [], 'pag': pag,
                          'encabezado': True})
    elif items and _mismo(items[-1], clave) and len(items[-1]['texto']) < 220:
        # el tope evita que un anexo suelto («plan de lectura») se pegue al último contenido
        if items[-1]['subs']: items[-1]['subs'][-1] = unir(items[-1]['subs'][-1], b)
        else: items[-1]['texto'] = unir(items[-1]['texto'], b)
    return comp, False

def _mismo(item, clave):
    return all(item[k] == v for k, v in clave.items())


def columnas(cabeceras, verticales):
    """Límites de las tres columnas de trimestre. Los rótulos van centrados, así que
    el corte real es la raya vertical que cae en el hueco entre dos rótulos."""
    def raya(desde, hasta, x_por_defecto):
        candidatas = [v for v in verticales if desde < v < hasta]
        return candidatas[len(candidatas) // 2] if candidatas else x_por_defecto
    (_, x0a, x1a), (_, x0b, x1b), (_, x0c, x1c) = cabeceras
    # la raya de la izquierda es la del borde de la tabla; las intermedias que a veces
    # aparecen cerca del rótulo cortarían las viñetas de la primera columna
    izq = min([v for v in verticales if v >= 40] or [x0a - 75])
    der = min([v for v in verticales if v >= x1c and v < 780] or [x1c + 80])
    return [izq, raya(x1a, x0b, (x1a + x0b) / 2), raya(x1b, x0c, (x1b + x0c) / 2), der]
