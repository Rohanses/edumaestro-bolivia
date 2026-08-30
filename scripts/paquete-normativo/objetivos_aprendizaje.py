#!/usr/bin/env python3
"""Genera los objetivos de aprendizaje que faltan en las carreras de BTH.

POR QUÉ: sin objetivo de aprendizaje la aplicación NO deja descargar el PDC —lo
exige antes de generar el documento—. Las tres carreras originales tenían sus 27
(3 años × 3 trimestres cada una); las seis que se cargaron después tenían CERO,
así que un maestro de Química Industrial armaba su plan y se topaba con un muro.

No son enunciados ministeriales y no se presentan como tales: son redacción
pedagógica, igual que los 27 que ya existían, y lo dice su `notas`. Lo que sí
sale de la norma son los MÓDULOS que se nombran en cada uno, que se leen de la
base.

Se replica exactamente el patrón de los existentes:

    Fortalecemos {valor de la carrera}, mientras reconocemos y aplicamos los
    saberes de {hasta tres módulos reales del trimestre}[, entre otros del
    trimestre], a través de {medios}, para {propósito del año}.

    python scripts/paquete-normativo/objetivos_aprendizaje.py
"""
import json
import re
import sys
from pathlib import Path

AQUI = Path(__file__).resolve().parent
sys.path.insert(0, str(AQUI.parent / 'contenidos-oficiales'))
from cargar import consultar  # noqa: E402

DESTINO = {
    'CEAhum': AQUI.parents[1] / 'supabase' / 'migrations' / '2026-08-30-cea-humanistica-objetivos.sql',
    'BTH': AQUI.parents[1] / 'supabase' / 'migrations' / '2026-08-30-bth-objetivos-aprendizaje.sql',
    'CEA': AQUI.parents[1] / 'supabase' / 'migrations' / '2026-08-30-cea-objetivos-aprendizaje.sql',
}

# Qué pone en juego cada oficio, y a quién afecta. Es el criterio de los tres que
# ya existían: Mecánica habla de «la seguridad de quienes conducen» y Gastronomía
# de «la salud de quienes comen lo que preparamos». Cada valor se ancló al perfil
# de egreso oficial de su carrera.
VALORES = {
    'Sistemas Informáticos':
        'la honestidad en el manejo de la información que nos confían',
    'Construcción Civil':
        'la responsabilidad con la seguridad de quienes habitarán lo que construimos',
    'Carpintería en Madera y Metal':
        'el cuidado de la madera y el metal que nos da la Madre Tierra',
    'Transformación de Alimentos':
        'la responsabilidad con la inocuidad de los alimentos que llegan a la mesa',
    'Química Industrial':
        'el cuidado de la vida y del medio ambiente en cada proceso del laboratorio',
    'Textiles y Confecciones':
        'el respeto por los saberes textiles de nuestros pueblos y el trabajo bien hecho',
    'Mecánica Industrial':
        'la responsabilidad con la seguridad de quienes operan las máquinas',
    'Electricidad Industrial':
        'la responsabilidad con la seguridad de quienes usan lo que instalamos',
    'Electrónica':
        'la precisión y el cuidado en cada circuito que armamos',
    'Electromecánica':
        'la responsabilidad con las máquinas de las que depende el trabajo de otros',
    'Robótica':
        'la creatividad puesta al servicio de las necesidades de nuestra comunidad',
}

# Las tres carreras de CEA son las mismas de BTH, así que comparten el valor: el
# oficio pone en juego lo mismo tenga quien lo estudie 16 o 40 años.
VALORES_CEA = {
    'Gastronomía': 'la responsabilidad con la salud de quienes comen lo que preparamos',
    'Mecánica Automotriz': 'la responsabilidad con la seguridad de quienes conducen',
    'Contaduría General': 'la honestidad en el manejo de los recursos de la comunidad',
}

# Lo que pone en juego cada área humanística en la vida de una persona joven o
# adulta que vuelve a estudiar. No hay oficio ni taller aquí, así que ni el valor
# ni los medios pueden ser los de una carrera técnica.
VALORES_CEA_HUMANISTICA = {
    'Comunicación y Lenguajes':
        'el derecho a expresarnos y a ser escuchados en nuestra propia lengua',
    'Matemática':
        'la confianza para resolver los cálculos de la vida diaria y del trabajo',
    'Ciencias Naturales':
        'el cuidado de nuestra salud y de la Madre Tierra',
    'Ciencias Sociales':
        'la memoria de nuestros pueblos y el ejercicio de nuestros derechos',
}

MEDIOS = ('a través de la práctica en el taller, el estudio de las especificaciones '
          'técnicas y la reflexión sobre nuestro trabajo')

MEDIOS_HUMANISTICA = ('a través del diálogo de saberes, la lectura de nuestra realidad '
                      'y la puesta en práctica en la familia y la comunidad')

# El propósito sube con la etapa. En CEA sigue la gradación de los perfiles de
# egreso por nivel de los Lineamientos EPJA: básico → integral → especializado, y
# ejecutar → implementar → gestionar.
PROPOSITO = {
    '4°': 'para iniciarnos con seguridad en el oficio.',
    '5°': 'para ganar destreza en los procesos de la especialidad.',
    '6°': 'para emprender proyectos productivos en nuestra comunidad.',
    'Técnico Básico': 'para iniciarnos con seguridad en el oficio.',
    'Técnico Auxiliar':
        'para trabajar con mayor profundidad y precisión en la especialidad.',
    'Técnico Medio I':
        'para especializarnos según los estándares de calidad del oficio.',
    'Técnico Medio II':
        'para gestionar con autonomía nuestros propios emprendimientos comunitarios.',
    # La ruta humanística de EPJA, según su gradación por año.
    'Aprendizajes Elementales (1er. Año)':
        'para asentar las bases que nos abren otras puertas.',
    'Aprendizajes Avanzados (2do. Año)':
        'para desenvolvernos con autonomía en la vida diaria.',
    'Aprendizajes Aplicados (3er. Año)':
        'para aplicar lo aprendido en la vida y en el trabajo.',
    'Aprendizajes Complementarios (4to. Año)':
        'para leer nuestra realidad con criterio propio.',
    'Aprendizajes Especializados (5to. Año)':
        'para articular nuestros saberes con la especialidad que elegimos.',
}

NOTAS = ('Redaccion PDCFast 2026-08-30 para BTH: desarrollo pedagogico, '
         'no enunciado ministerial.')


# Los títulos del catálogo están TODOS en mayúsculas, así que no hay forma de
# distinguir una sigla de una palabra por su caja. Se resuelve con dos listas
# explícitas, que es lo predecible: lo que SIEMPRE va en mayúscula (siglas y
# números romanos, que distinguen «Motores a gasolina I» de «II») y lo que
# SIEMPRE va en minúscula (las palabras de enlace).
SIGLAS = {'ISO', 'GNV', 'APPCC', 'HACCP', 'BPM', 'TIC', 'TICS', 'PYMES', 'SQL',
          'OSI', 'TCP', 'IP', 'PC', 'I', 'II', 'III', 'IV', 'V', 'VI'}
ENLACES = {'Y', 'O', 'U', 'E', 'DE', 'DEL', 'LA', 'EL', 'LOS', 'LAS', 'EN', 'A',
           'AL', 'CON', 'POR', 'PARA', 'SIN', 'SOBRE', 'ENTRE', 'SU', 'SUS',
           'UN', 'UNA', 'UNOS', 'UNAS'}


def bonito(titulo):
    """«SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001» → «Sistemas de gestión ambiental
    ISO 14001»."""
    palabras = []
    for i, p in enumerate(titulo.split()):
        limpia = p.strip('.,()').upper()
        if limpia in SIGLAS or any(c.isdigit() for c in p):
            palabras.append(p)
        elif i == 0:
            palabras.append(p.capitalize())
        elif limpia in ENLACES:
            palabras.append(p.lower())
        else:
            palabras.append(p.lower())
    return ' '.join(palabras)


def q(v):
    return "'" + str(v).replace("'", "''") + "'"


def generar(nivel, valores_carrera, medios=MEDIOS, sufijo=''):
    ok, texto = consultar(f"""
        SELECT area, grado, trimestre,
               json_agg(titulo ORDER BY semana_sugerida, titulo) AS modulos
          FROM public.cat_contenidos
         WHERE nivel = '{nivel}'
         GROUP BY area, grado, trimestre
         ORDER BY area, grado, trimestre""")
    if not ok:
        print(f'ERROR: {texto}')
        sys.exit(1)

    valores = []
    for fila in json.loads(texto):
        valor = valores_carrera.get(fila['area'])
        if not valor:  # las tres originales ya tienen los suyos
            continue
        modulos = [bonito(m) for m in fila['modulos']]
        listado = ', '.join(modulos[:3])
        if len(modulos) > 3:
            listado += ', entre otros del trimestre'
        frase = (f'Fortalecemos {valor}, mientras reconocemos y aplicamos los saberes de '
                 f'{listado}, {medios}, {PROPOSITO[fila["grado"]]}')
        valores.append(f"  ('{nivel}', {q(fila['area'])}, {q(fila['grado'])}, "
                       f"{fila['trimestre']}, {q(frase)}, {q(NOTAS)})")

    sql = f"""-- Objetivos de aprendizaje de {nivel} que faltaban.
--
-- Sin objetivo de aprendizaje la aplicación NO deja descargar el PDC. Las tres
-- carreras originales tenían sus 27; las seis cargadas después tenían cero, así
-- que el maestro armaba su plan y se topaba con un muro justo al final.
--
-- NO son enunciados ministeriales y `notas` lo dice. Son redacción pedagógica con
-- el mismo patrón y el mismo criterio que los 27 que ya existían: cada carrera
-- nombra a quién afecta su oficio, y el propósito cambia con el año. Lo que sí
-- sale de la norma son los módulos citados, leídos del catálogo.
--
-- Idempotente: WHERE NOT EXISTS por nivel+área+grado+trimestre.
INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, texto, notas)
SELECT v.*
FROM (VALUES
{',{}'.format(chr(10)).join(valores)}
) AS v(nivel, area, grado, trimestre, texto, notas)
WHERE NOT EXISTS (
  SELECT 1 FROM public.cat_objetivos_aprendizaje o
   WHERE o.nivel = v.nivel AND o.area = v.area AND o.grado = v.grado
     AND o.trimestre = v.trimestre);
"""
    destino = DESTINO[nivel + sufijo]
    destino.write_text(sql, encoding='utf-8')
    print(f'{destino.name}: {len(valores)} objetivos para {len(valores_carrera)} carreras')
    if valores:
        muestra = re.search(r"'(Fortalecemos[^']+)'", valores[-1])
        print(f'   {muestra.group(1)[:160]}...')


def main():
    generar('BTH', VALORES)
    generar('CEA', VALORES_CEA)
    generar('CEA', VALORES_CEA_HUMANISTICA, MEDIOS_HUMANISTICA, sufijo='hum')


if __name__ == '__main__':
    main()
