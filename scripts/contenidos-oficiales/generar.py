import json, re
from collections import OrderedDict
from rutas import intermedio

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
PERIODOS = {
    ('Primaria','Artes Plásticas y Visuales'):3, ('Primaria','Ciencias Naturales'):4,
    ('Primaria','Ciencias Sociales'):4, ('Primaria','Comunicación y Lenguajes'):4,
    ('Primaria','Educación Física y Deportes'):3, ('Primaria','Educación Musical'):3,
    ('Primaria','Lengua Originaria'):4, ('Primaria','Matemática'):5,
    ('Primaria','Técnica Tecnológica'):3, ('Primaria','Valores, Espiritualidades y Religiones'):3,
}
NOTAS = {'Primaria': 'Planes y Programas Primaria 2023 (RM 1040/2022)',
         'Secundaria': 'Planes y Programas Secundaria 2023 (RM 1040/2022)'}

def titulo_corto(texto, tope=110):
    """El título se lee en una lista, así que se recorta en frontera natural;
    la descripción guarda siempre el enunciado íntegro."""
    if len(texto) <= tope: return texto.rstrip(' .,;:')
    corte = max(texto.rfind(sep, 0, tope) for sep in (' ', ',', ';', ':', '('))
    return texto[:corte if corte > 40 else tope].rstrip(' .,;:(')

def sin_numero_de_pagina(texto, pag):
    """El PDF imprime el número de página dentro del marco de la tabla y la
    extracción lo pega al último contenido. Sólo se quita si el número coincide
    con la página donde está: hay títulos que terminan en número de verdad
    («Ampliando los números naturales hasta el 100»)."""
    m = re.search(r'\s+(\d{1,3})\s*\.?$', texto)
    if m and abs(int(m.group(1)) - (pag - 1)) <= 2:
        return texto[:m.start()].rstrip(' .,;:')
    return texto

# El número de página también se cuela EN MEDIO de un contenido, no sólo al final,
# cuando el salto de página parte la frase. Son dos casos en 3.686 y van a mano:
# una regla automática rompería los números que sí son del texto («carrera de
# rendimiento de 30 a 50 m»).
INCRUSTADOS = {
    'Letra “y” como elemento de enlace 46 Texto narrativo: lectura comprensiva y expresión oral':
        'Letra “y” como elemento de enlace Texto narrativo: lectura comprensiva y expresión oral',
    'Fase de exposición: uso del lenguaje formal 75 La comunicación':
        'Fase de exposición: uso del lenguaje formal La comunicación',
    # en la página 65 dos subviñetas comparten renglón con la de al lado y arrastran
    # su marca «ͳ» y una palabra suelta de la columna del perfil
    'La comunicación y ͳ La comunicación verbal y no verbal':
        'La comunicación: La comunicación verbal y no verbal',
    'Coherencia del artículo y el sustantivo los ͳ La coma y el punto a parte':
        'Coherencia del artículo y el sustantivo; La coma y el punto a parte',
}

def filas(archivo, nivel, mapa=None):
    with intermedio(archivo).open(encoding='utf-8') as origen:
        items = json.load(origen)
    grupos = OrderedDict()
    for x in items:
        area = mapa.get(x['area'], x['area']) if mapa else x['area']
        texto = sin_numero_de_pagina(' '.join(x['texto'].split()).strip(' .;,'), x['pag'])
        texto = INCRUSTADOS.get(texto, texto)
        if len(texto) < 6 or not any(c.isalpha() for c in texto): continue
        subs = [INCRUSTADOS.get(s, s) for s in
                (sin_numero_de_pagina(' '.join(s.split()), x['pag']).strip(' .;,') for s in x['subs'])]
        desc = texto if not subs else texto + ': ' + '; '.join(s for s in subs if s)
        grupos.setdefault((area, x['anio'], x['trim']), OrderedDict()).setdefault(
            titulo_corto(texto), desc)
    salida = []
    for (area, grado, trim), temas in grupos.items():
        n = len(temas)
        for i, (tit, desc) in enumerate(temas.items()):
            salida.append({
                'nivel': nivel, 'area': area, 'grado': grado, 'trimestre': trim,
                'titulo': tit, 'descripcion': desc,
                'semana': min(4, 1 + i * 4 // max(n, 1)),
                'periodos': PERIODOS.get((nivel, area), 6),
                'notas': NOTAS[nivel],
            })
    return salida

def sql(fs):
    q = lambda s: s.replace("'", "''")
    v = [f"  ('{f['nivel']}', '{q(f['area'])}', '{f['grado']}', {f['trimestre']}::smallint, "
         f"'{q(f['titulo'])}', '{q(f['descripcion'])}', {f['semana']}::smallint, "
         f"{f['periodos']}::smallint, '{q(f['notas'])}')" for f in fs]
    return ',\n'.join(v)

prim = filas('primaria_contenidos.json', 'Primaria', AREA_PRIM)
sec = filas('secundaria_contenidos.json', 'Secundaria')
with intermedio('filas.json').open('w', encoding='utf-8') as salida:
    json.dump(prim + sec, salida, ensure_ascii=False)
print('Primaria', len(prim), '| Secundaria', len(sec))
print('títulos >110:', sum(1 for f in prim + sec if len(f['titulo']) > 110))
print('áreas Primaria:', sorted(set(f['area'] for f in prim)))
print('áreas Secundaria:', sorted(set(f['area'] for f in sec)))
intermedio('valores_primaria.sql').write_text(sql(prim), encoding='utf-8')
intermedio('valores_secundaria.sql').write_text(sql(sec), encoding='utf-8')
