#!/usr/bin/env python3
"""Redacta los objetivos de aprendizaje de BTH y CEA.

POR QUÉ EXISTEN: sin objetivo de aprendizaje la aplicación no deja descargar el
PDC. No son enunciados ministeriales —`notas` lo dice— sino redacción
pedagógica; lo que sí sale de la norma son los módulos que cada uno nombra,
leídos del catálogo.

QUÉ SE CORRIGIÓ. La primera redacción era una plantilla de una sola forma: los
tres trimestres de un mismo año salían idénticos salvo la lista de módulos —la
misma apertura, el mismo medio y el mismo cierre—, así que una maestra que
planificaba el año entero entregaba tres documentos diciendo casi lo mismo. Y el
medio hablaba de «la práctica en el taller» hasta en Contaduría.

Ahora varían:

  · El VERBO y el foco, según el trimestre: se empieza, se profundiza, se cierra.
  · El MEDIO, según dónde se aprende de verdad ese oficio: no es lo mismo el
    taller mecánico que el laboratorio, la cocina, la obra o el registro contable.
  · El PROPÓSITO, según el año o la etapa.

Sigue siendo redacción con estructura, no artesanal una por una: son 222
contextos. Pero cada objetivo nombra sus contenidos y ya no es clon de su vecino.

    python scripts/paquete-normativo/objetivos_aprendizaje.py
"""
import json
import re
import sys
from pathlib import Path

AQUI = Path(__file__).resolve().parent
sys.path.insert(0, str(AQUI.parent / 'contenidos-oficiales'))
from cargar import consultar  # noqa: E402

SALIDA = AQUI.parents[1] / 'supabase' / 'migrations' / '2026-08-30-objetivos-redaccion.sql'

# Qué pone en juego cada oficio, y a quién afecta. Es el criterio de los primeros
# que se redactaron: Mecánica habla de «la seguridad de quienes conducen».
VALORES = {
    'Gastronomía': 'la responsabilidad con la salud de quienes comen lo que preparamos',
    'Mecánica Automotriz': 'la responsabilidad con la seguridad de quienes conducen',
    'Contaduría General': 'la honestidad en el manejo de los recursos de la comunidad',
    'Sistemas Informáticos': 'la honestidad en el manejo de la información que nos confían',
    'Construcción Civil': 'la responsabilidad con la seguridad de quienes habitarán lo que construimos',
    'Carpintería en Madera y Metal': 'el cuidado de la madera y el metal que nos da la Madre Tierra',
    'Transformación de Alimentos': 'la responsabilidad con la inocuidad de los alimentos que llegan a la mesa',
    'Química Industrial': 'el cuidado de la vida y del medio ambiente en cada proceso del laboratorio',
    'Textiles y Confecciones': 'el respeto por los saberes textiles de nuestros pueblos y el trabajo bien hecho',
    'Mecánica Industrial': 'la responsabilidad con la seguridad de quienes operan las máquinas',
    'Electricidad Industrial': 'la responsabilidad con la seguridad de quienes usan lo que instalamos',
    'Electrónica': 'la precisión y el cuidado en cada circuito que armamos',
    'Electromecánica': 'la responsabilidad con las máquinas de las que depende el trabajo de otros',
    'Robótica': 'la creatividad puesta al servicio de las necesidades de nuestra comunidad',
    # Las 17 carreras técnicas de CEA que faltaban. Varias comparten oficio con
    # BTH y heredan su criterio; las propias de EPJA traen el suyo.
    'Entrenador de Prácticas Deportivas': 'el cuidado del cuerpo de quienes entrenamos y el juego limpio',
    'Fruticultura': 'el cuidado de la planta que dará fruto durante años',
    'Medicina Tradicional': 'el respeto por los saberes de nuestros abuelos y la salud de quien nos consulta',
    'Parvularia': 'la responsabilidad con los primeros años de vida de un niño',
    'Tecnología de la Información Digital': 'la honestidad en el manejo de la información que nos confían',
    'Textil y Confección': 'el respeto por los saberes textiles de nuestros pueblos y el trabajo bien hecho',
    'Turismo': 'el respeto por el patrimonio y por la gente que recibe al visitante',
    # Las 23 carreras que trae el documento oficial y el catálogo no tenía.
    'Administración de Empresas': 'la honestidad en el manejo de lo que la comunidad confía a una empresa',
    'Agroecología': 'el cuidado del suelo y de la biodiversidad que sostienen nuestra alimentación',
    'Agropecuaria': 'la responsabilidad con los cultivos y los animales de los que vive nuestra comunidad',
    'Arte y Artesanía': 'el valor de los saberes artesanales que heredamos de nuestros pueblos',
    'Belleza Integral': 'el cuidado y el respeto por el cuerpo de las personas que atendemos',
    'Canto': 'la voz como forma de decir quiénes somos y de dónde venimos',
    'Cerámica y Alfarería': 'el respeto por la arcilla y por los saberes alfareros de nuestros pueblos',
    'Comunicación': 'la responsabilidad con la verdad de lo que comunicamos',
    'Danza Folklórica': 'la memoria de nuestras danzas y de lo que cada una cuenta',
    'Diseño Gráfico': 'la honestidad de lo que decimos con imágenes',
    'Gestión Ambiental': 'el cuidado de la Madre Tierra y de la salud de nuestra comunidad',
    'Instrumento Musical: Cuerda': 'la disciplina y la escucha que exige tocar junto a otros',
    'Instrumento Musical: Percusión': 'la disciplina y la escucha que exige tocar junto a otros',
    'Instrumento Musical: Viento': 'la disciplina y la escucha que exige tocar junto a otros',
    'Mercadotecnia': 'la honestidad con la gente a la que ofrecemos un producto',
    'Salud y Primeros Auxilios': 'la responsabilidad con la vida de quien necesita ayuda',
    'Secretariado Ejecutivo': 'la discreción y el orden con la información que se nos confía',
    'Teatro': 'la voz propia para contar lo que le pasa a nuestro pueblo',
    'Tejidos y Telares': 'el respeto por los saberes textiles de nuestros pueblos y el trabajo bien hecho',
    'Traductor e Intérprete de Lengua Extranjera: Inglés':
        'el derecho a entender y a hacernos entender más allá de nuestra lengua',
    'Turismo y Hotelería': 'el respeto por el patrimonio y por la gente que recibe al visitante',
    'Veterinaria y Zootecnia': 'la responsabilidad con la salud de los animales de los que vive nuestra comunidad',
    'Viticultura y Enología': 'el cuidado de la vid y la responsabilidad con lo que producimos',
    # La ruta humanística de EPJA: aquí no hay oficio, hay vida cotidiana.
    'Comunicación y Lenguajes': 'el derecho a expresarnos y a ser escuchados en nuestra propia lengua',
    'Matemática': 'la confianza para resolver los cálculos de la vida diaria y del trabajo',
    'Ciencias Naturales': 'el cuidado de nuestra salud y de la Madre Tierra',
    'Ciencias Sociales': 'la memoria de nuestros pueblos y el ejercicio de nuestros derechos',
}

# Dónde se aprende cada oficio. Decir «el taller» en Contaduría o en Ciencias
# Sociales era lo que delataba que esto salía de una plantilla.
MEDIOS = {
    'Mecánica Automotriz': 'el trabajo en el taller con la herramienta y el equipo de protección',
    'Mecánica Industrial': 'el trabajo en el taller con la herramienta y el equipo de protección',
    'Electromecánica': 'el trabajo en el taller con la herramienta y el equipo de protección',
    'Carpintería en Madera y Metal': 'el trabajo en el taller y el cuidado de la máquina que usamos',
    'Química Industrial': 'la práctica en el laboratorio y el registro riguroso de cada medición',
    'Transformación de Alimentos': 'la práctica en planta cuidando la inocuidad en cada paso',
    'Gastronomía': 'la práctica en la cocina cuidando la higiene en cada preparación',
    'Sistemas Informáticos': 'la práctica frente al equipo y la resolución de problemas reales',
    'Robótica': 'el armado, la programación y la prueba de lo que construimos',
    'Electrónica': 'el montaje de circuitos y la medición con instrumentos',
    'Electricidad Industrial': 'la instalación guiada y la lectura de esquemas eléctricos',
    'Construcción Civil': 'el trabajo en obra y la lectura de planos',
    'Textiles y Confecciones': 'la práctica en el taller de confección y el diseño de nuestras prendas',
    'Contaduría General': 'el registro de operaciones reales y el manejo de documentos del comercio',
    'Entrenador de Prácticas Deportivas': 'la sesión de entrenamiento y la observación de cada deportista',
    'Fruticultura': 'el trabajo en el huerto y el seguimiento de la planta a lo largo del año',
    'Medicina Tradicional': 'la práctica con las plantas y la conversación con los médicos tradicionales',
    'Parvularia': 'la práctica con niñas y niños y la observación cuidadosa de su desarrollo',
    'Tecnología de la Información Digital': 'la práctica frente al equipo y la resolución de problemas reales',
    'Textil y Confección': 'la práctica en el taller de confección y el diseño de nuestras prendas',
    'Turismo': 'la atención al visitante y el reconocimiento de nuestro propio territorio',
    'Administración de Empresas': 'el análisis de casos y la gestión de emprendimientos de nuestro entorno',
    'Agroecología': 'el trabajo en la parcela y la observación de los ciclos de la Madre Tierra',
    'Agropecuaria': 'el trabajo en la parcela, el establo y el taller de maquinaria',
    'Arte y Artesanía': 'el trabajo con las manos y con los materiales de nuestra región',
    'Belleza Integral': 'la práctica en el salón cuidando la higiene y la bioseguridad',
    'Canto': 'el ensayo constante y la interpretación ante nuestra comunidad',
    'Cerámica y Alfarería': 'el modelado, el torno y la cocción de nuestras propias piezas',
    'Comunicación': 'la producción de mensajes y la lectura crítica de los medios',
    'Danza Folklórica': 'el ensayo del movimiento y la presentación en las fiestas de nuestro pueblo',
    'Diseño Gráfico': 'el trabajo frente al equipo y la crítica de nuestras propias piezas',
    'Gestión Ambiental': 'el diagnóstico del entorno y los proyectos ambientales de nuestra zona',
    'Instrumento Musical: Cuerda': 'el estudio del instrumento y el ensayo en conjunto',
    'Instrumento Musical: Percusión': 'el estudio del instrumento y el ensayo en conjunto',
    'Instrumento Musical: Viento': 'el estudio del instrumento y el ensayo en conjunto',
    'Mercadotecnia': 'el estudio del mercado y la promoción de emprendimientos de nuestra comunidad',
    'Salud y Primeros Auxilios': 'la práctica de los procedimientos y la atención cuidadosa de cada caso',
    'Secretariado Ejecutivo': 'el manejo de documentos y la atención a las personas',
    'Teatro': 'el ensayo, la improvisación y la puesta en escena',
    'Tejidos y Telares': 'el trabajo en el telar y el diseño de nuestros propios tejidos',
    'Traductor e Intérprete de Lengua Extranjera: Inglés':
        'la práctica constante de la escucha, la conversación y la traducción',
    'Turismo y Hotelería': 'la atención al visitante y el reconocimiento de nuestro propio territorio',
    'Veterinaria y Zootecnia': 'la práctica en el establo y la observación clínica de cada animal',
    'Viticultura y Enología': 'el trabajo en el viñedo y la práctica en la bodega',
    'Comunicación y Lenguajes': 'el diálogo, la lectura compartida y la escritura de nuestras historias',
    'Matemática': 'la resolución de situaciones de la casa, la feria y el trabajo',
    'Ciencias Naturales': 'la observación de nuestro entorno y los saberes de la comunidad',
    'Ciencias Sociales': 'la conversación con nuestros mayores y la lectura crítica de la realidad',
}

# Cómo entra cada trimestre. Antes los tres decían lo mismo.
TRIMESTRE = {
    1: ('Asumimos', 'conociendo'),
    2: ('Desarrollamos', 'profundizando en'),
    3: ('Consolidamos', 'aplicando'),
}

PROPOSITO = {
    '4°': 'para iniciarnos con seguridad en el oficio.',
    '5°': 'para ganar destreza en los procesos de la especialidad.',
    '6°': 'para emprender proyectos productivos en nuestra comunidad.',
    'Técnico Básico': 'para iniciarnos con seguridad en el oficio.',
    'Técnico Auxiliar': 'para trabajar con mayor profundidad y precisión en la especialidad.',
    'Técnico Medio I': 'para especializarnos según los estándares de calidad del oficio.',
    'Técnico Medio II': 'para gestionar con autonomía nuestros emprendimientos comunitarios.',
    'Aprendizajes Elementales (1er. Año)': 'para asentar las bases que nos abren otras puertas.',
    'Aprendizajes Avanzados (2do. Año)': 'para desenvolvernos con autonomía en la vida diaria.',
    'Aprendizajes Aplicados (3er. Año)': 'para aplicar lo aprendido en la vida y en el trabajo.',
    'Aprendizajes Complementarios (4to. Año)': 'para leer nuestra realidad con criterio propio.',
    'Aprendizajes Especializados (5to. Año)':
        'para articular nuestros saberes con la especialidad que elegimos.',
}

NOTAS = ('Redaccion PDCFast 2026-08-30: desarrollo pedagogico, no enunciado ministerial. '
         'Los contenidos que cita si son los del catalogo oficial.')

SIGLAS = {'ISO', 'GNV', 'APPCC', 'HACCP', 'BPM', 'TIC', 'TICS', 'PYMES', 'SQL',
          'OSI', 'TCP', 'IP', 'PC', 'I', 'II', 'III', 'IV', 'V', 'VI'}


def bonito(titulo):
    """«SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001» → «Sistemas de gestión ambiental
    ISO 14001». Los títulos del catálogo están todos en mayúsculas, así que las
    siglas y los romanos van en lista explícita: bajarlos los vuelve ilegibles y
    «II» dejaría de distinguirse de «I»."""
    palabras = []
    for i, p in enumerate(titulo.split()):
        limpia = p.strip('.,()').upper()
        if limpia in SIGLAS or any(c.isdigit() for c in p):
            palabras.append(p)
        else:
            palabras.append(p.capitalize() if i == 0 else p.lower())
    return ' '.join(palabras)


def q(v):
    return "'" + str(v).replace("'", "''") + "'"


def redactar(area, grado, trimestre, modulos):
    verbo, gerundio = TRIMESTRE[int(trimestre)]
    listado = ', '.join(bonito(m) for m in modulos[:3])
    if len(modulos) > 3:
        listado += ', entre otros del trimestre'
    return (f'{verbo} {VALORES[area]}, {gerundio} {listado}, '
            f'mediante {MEDIOS[area]}, {PROPOSITO[grado]}')


def main():
    ok, texto = consultar("""
        SELECT nivel, area, grado, trimestre,
               json_agg(titulo ORDER BY semana_sugerida, titulo) AS modulos
          FROM public.cat_contenidos
         WHERE nivel IN ('BTH', 'CEA')
         GROUP BY nivel, area, grado, trimestre
         ORDER BY nivel, area, grado, trimestre""")
    if not ok:
        print(f'ERROR: {texto}')
        sys.exit(1)

    valores, saltados = [], set()
    for f in json.loads(texto):
        if f['area'] not in VALORES or f['grado'] not in PROPOSITO:
            saltados.add(f['area'])
            continue
        frase = redactar(f['area'], f['grado'], f['trimestre'], f['modulos'])
        valores.append(f"  ({q(f['nivel'])}, {q(f['area'])}, {q(f['grado'])}, "
                       f"{f['trimestre']}, {q(frase)})")

    cuerpo = ',\n'.join(valores)
    SALIDA.write_text(f"""-- Reescritura de los objetivos de aprendizaje de BTH y CEA.
--
-- La redacción anterior era una plantilla de una sola forma: los tres trimestres
-- de un mismo año salían idénticos salvo la lista de módulos —misma apertura,
-- mismo medio, mismo cierre—, así que una maestra que planificaba el año entero
-- entregaba tres documentos diciendo casi lo mismo. Y el medio hablaba de «la
-- práctica en el taller» hasta en Contaduría y en Ciencias Sociales.
--
-- Ahora varían el verbo y el foco según el trimestre (se empieza, se profundiza,
-- se cierra) y el medio según dónde se aprende de verdad ese oficio: el taller,
-- el laboratorio, la cocina, la obra, el registro contable o la conversación con
-- nuestros mayores.
--
-- Es UPDATE y no INSERT: los objetivos ya existen y lo que cambia es su texto.
UPDATE public.cat_objetivos_aprendizaje AS o
   SET texto = v.texto, notas = {q(NOTAS)}
FROM (VALUES
{cuerpo}
) AS v(nivel, area, grado, trimestre, texto)
WHERE o.nivel = v.nivel AND o.area = v.area AND o.grado = v.grado
  AND o.trimestre = v.trimestre;
""", encoding='utf-8')

    print(f'{SALIDA.name}: {len(valores)} objetivos reescritos')
    if saltados:
        print(f'  sin redacción definida (se dejan como están): {sorted(saltados)}')
    for m in re.findall(r"'((?:Asumimos|Desarrollamos|Consolidamos)[^']+)'", cuerpo)[:3]:
        print(f'\n  {m}')


if __name__ == '__main__':
    main()
