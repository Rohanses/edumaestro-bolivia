#!/usr/bin/env python3
"""Momentos formativos y criterios por ÁREA para BTH y CEA.

POR QUÉ ESTO Y NO 823 SECUENCIAS: `catalogoQueries.js` ya trae una red de
seguridad —`secuenciasSinteticasSinCatalogo`— que arma las semanas que falten
con los momentos y criterios de la ÁREA, sin necesidad de una secuencia por
contenido. Pero sólo entra si esa área tiene alguno cargado, y BTH y CEA tenían
CERO: por eso «Armar mi plan» les dejaba las semanas vacías.

Con tres variantes de cada momento por área, la red rota entre ellas y las
cuatro semanas del PDC salen distintas entre sí.

Los textos se escriben por FAMILIA DE OFICIO —no es lo mismo un taller mecánico
que un laboratorio, una cocina, una obra o un aula de cómputo— y se
particularizan con el nombre de la carrera. Son andamiaje editable, no
prescripción: el maestro los ajusta a lo suyo.

    python scripts/paquete-normativo/momentos_por_area.py
"""
import sys
from pathlib import Path

AQUI = Path(__file__).resolve().parent
sys.path.insert(0, str(AQUI.parent / 'contenidos-oficiales'))
from cargar import consultar  # noqa: E402  # noqa

SALIDA = AQUI.parents[1] / 'supabase' / 'migrations' / '2026-08-30-momentos-por-area.sql'

NOTAS = ('Andamiaje PDCFast 2026-08-30: actividades sugeridas y editables, '
         'no prescripcion ministerial.')

# ── Las familias, y qué áreas caen en cada una ───────────────────────────────
FAMILIA = {
    'taller': ['Mecánica Automotriz', 'Mecánica Industrial', 'Electromecánica',
               'Carpintería en Madera y Metal'],
    'laboratorio': ['Química Industrial', 'Transformación de Alimentos'],
    'cocina': ['Gastronomía'],
    'computo': ['Sistemas Informáticos', 'Robótica', 'Electrónica', 'Electricidad Industrial'],
    'obra': ['Construcción Civil'],
    'textil': ['Textiles y Confecciones'],
    'contable': ['Contaduría General'],
    'humanistica': ['Comunicación y Lenguajes', 'Matemática', 'Ciencias Naturales',
                    'Ciencias Sociales'],
}

# ── Tres variantes de cada momento, por familia ──────────────────────────────
# {area} se reemplaza por el nombre de la carrera o el área.
MOMENTOS = {
    'taller': {
        'Práctica': [
            'Observamos en el taller una pieza o un equipo real del contenido de la semana, lo desarmamos con la herramienta adecuada y anotamos en la ficha lo que encontramos. Antes de empezar revisamos el equipo de protección y el orden del puesto de trabajo.',
            'Recibimos un caso traído por la comunidad —una pieza con falla, un equipo que no responde— y en equipos hacemos el diagnóstico, registrando qué revisamos y en qué orden.',
            'Repetimos la operación central del contenido hasta lograr la medida y el acabado que pide la especificación, comparando nuestro resultado con el del compañero.',
        ],
        'Teoría': [
            'Estudiamos el fundamento de lo que hicimos: cómo funciona, para qué sirve cada componente y qué dice la especificación técnica del fabricante. Construimos entre todos el vocabulario del oficio.',
            'Comparamos nuestro procedimiento con el que indica el manual y discutimos por qué el orden de los pasos importa y qué pasa cuando se altera.',
            'Analizamos las causas de las fallas más comunes en {area} y qué señales permiten anticiparlas antes de que el daño sea mayor.',
        ],
        'Valoración': [
            'Conversamos sobre qué pasa cuando el apuro le gana a la seguridad, y quién asume el costo de un trabajo mal hecho en la familia de un cliente.',
            'Reflexionamos sobre el cuidado de la herramienta y del equipo como bien común del curso: lo que se rompe hoy le falta al compañero mañana.',
            'Valoramos el trabajo del taller de nuestra zona y qué aporta {area} a la economía de la comunidad.',
        ],
        'Producción': [
            'Entregamos la pieza o el servicio terminado con su ficha de trabajo: qué se hizo, con qué herramienta y qué medidas se verificaron.',
            'Elaboramos una guía breve del procedimiento, con los pasos y las precauciones, para que sirva al curso que viene.',
            'Presentamos al curso el trabajo terminado explicando las decisiones técnicas que tomamos y por qué.',
        ],
    },
    'laboratorio': {
        'Práctica': [
            'Preparamos el material y los reactivos del ensayo, revisamos el equipo de protección y ejecutamos el procedimiento anotando cada medición en la bitácora, con su unidad.',
            'Tomamos una muestra del contexto —agua, un alimento, un producto local— y le aplicamos el análisis correspondiente al contenido de la semana.',
            'Repetimos el ensayo variando una condición y registramos qué cambia en el resultado.',
        ],
        'Teoría': [
            'Estudiamos el fundamento del proceso: qué ocurre, qué variables intervienen y cómo se interpreta lo que medimos.',
            'Revisamos las normas de seguridad e higiene del laboratorio y las hojas de seguridad de lo que manipulamos.',
            'Comparamos nuestros resultados con los valores de referencia y discutimos a qué se deben las diferencias.',
        ],
        'Valoración': [
            'Reflexionamos sobre el impacto ambiental de los procesos que estudiamos y sobre el manejo responsable de los residuos.',
            'Conversamos sobre por qué un dato mal registrado puede llevar a una decisión equivocada, y qué significa la honestidad en el trabajo técnico.',
            'Valoramos el aporte de {area} a la salud y a la producción de nuestra región.',
        ],
        'Producción': [
            'Elaboramos el informe del ensayo con el procedimiento, los datos y la conclusión, en el formato que se usa en el rubro.',
            'Preparamos una ficha técnica del producto o del proceso trabajado, apta para mostrarla fuera del aula.',
            'Presentamos los resultados al curso, defendiendo la interpretación con los datos registrados.',
        ],
    },
    'cocina': {
        'Práctica': [
            'Preparamos la estación de trabajo, verificamos la higiene y elaboramos la receta del contenido de la semana siguiendo el orden y los tiempos.',
            'Trabajamos con productos de nuestra región y adaptamos la preparación a lo que ofrece el mercado local.',
            'Repetimos la técnica hasta lograr el punto y la presentación esperados, probando y corrigiendo el sazón.',
        ],
        'Teoría': [
            'Estudiamos la técnica: qué le ocurre al alimento, por qué ese orden de pasos y qué determina el resultado.',
            'Revisamos las reglas de inocuidad que aplican a lo que preparamos: temperaturas, conservación y contaminación cruzada.',
            'Conocemos el origen y la historia del plato o de la preparación, y su lugar en la cocina boliviana.',
        ],
        'Valoración': [
            'Conversamos sobre nuestra responsabilidad con la salud de quien come lo que preparamos, y qué está en juego cuando se descuida la higiene.',
            'Reflexionamos sobre el aprovechamiento del producto y el desperdicio de alimentos en la cocina.',
            'Valoramos los saberes culinarios de nuestras abuelas y qué de eso queremos conservar.',
        ],
        'Producción': [
            'Servimos la preparación terminada con su ficha de receta: ingredientes, cantidades, procedimiento y costo.',
            'Armamos un recetario del curso con las preparaciones logradas y sus fotografías.',
            'Ofrecemos una degustación a la comunidad educativa y recogemos sus comentarios.',
        ],
    },
    'computo': {
        'Práctica': [
            'Frente al equipo, resolvemos un problema real del contenido de la semana: lo armamos, lo programamos o lo conectamos, y probamos que funcione.',
            'Partimos de una necesidad concreta de la unidad educativa o del barrio y construimos una primera versión que la atienda.',
            'Buscamos la falla en un montaje o en un código que no funciona, midiendo y descartando por partes.',
        ],
        'Teoría': [
            'Estudiamos el fundamento de lo que hicimos: cómo funciona por dentro y por qué esa solución y no otra.',
            'Revisamos la documentación y la simbología propias de {area}, y aprendemos a leerlas.',
            'Comparamos alternativas de solución y discutimos ventajas, costos y límites de cada una.',
        ],
        'Valoración': [
            'Conversamos sobre el uso responsable de la información y de los datos de otras personas.',
            'Reflexionamos sobre para qué sirve la tecnología en nuestra comunidad y a quién deja fuera cuando no está disponible.',
            'Valoramos el trabajo en equipo: lo que uno resuelve solo, el equipo lo sostiene en el tiempo.',
        ],
        'Producción': [
            'Entregamos el montaje o el programa funcionando, con la documentación mínima para que otro pueda usarlo.',
            'Presentamos la solución al curso mostrando qué problema resuelve y cómo se comprueba que funciona.',
            'Publicamos o instalamos el trabajo donde de verdad se use, y recogemos la opinión de quien lo usa.',
        ],
    },
    'obra': {
        'Práctica': [
            'Salimos a observar una obra o un elemento constructivo del contexto y levantamos croquis y medidas del contenido de la semana.',
            'Ejecutamos en el taller o en el patio la operación constructiva estudiada, respetando las normas de seguridad.',
            'Interpretamos un plano real y ubicamos en él los elementos que estamos estudiando.',
        ],
        'Teoría': [
            'Estudiamos el fundamento: qué función cumple ese elemento, qué esfuerzos soporta y qué materiales lo componen.',
            'Revisamos la simbología y las convenciones del dibujo técnico que necesitamos para representarlo.',
            'Calculamos las cantidades y los costos que implica lo que proyectamos.',
        ],
        'Valoración': [
            'Conversamos sobre la responsabilidad de quien construye con la seguridad de las familias que van a habitar la obra.',
            'Reflexionamos sobre los riesgos laborales en la construcción y sobre lo que cuesta un accidente.',
            'Valoramos el impacto ambiental de los materiales que elegimos y las alternativas de nuestra región.',
        ],
        'Producción': [
            'Entregamos el plano o el elemento constructivo terminado, con sus medidas y su memoria de cálculo.',
            'Elaboramos el presupuesto del trabajo con precios del mercado local.',
            'Presentamos el proyecto al curso explicando las decisiones técnicas y su costo.',
        ],
    },
    'textil': {
        'Práctica': [
            'En el taller preparamos la máquina y el material, y ejecutamos la técnica del contenido de la semana sobre una muestra.',
            'Tomamos medidas reales a un compañero o a un familiar y trazamos el patrón correspondiente.',
            'Repetimos la operación hasta lograr el acabado que pide la prenda, revisando costura y terminación.',
        ],
        'Teoría': [
            'Estudiamos las fibras y los materiales con los que trabajamos: qué los distingue y para qué sirve cada uno.',
            'Revisamos el trazo y el patronaje que sostiene lo que confeccionamos, y por qué cada medida importa.',
            'Conocemos los saberes textiles de nuestros pueblos y su técnica, iconografía y significado.',
        ],
        'Valoración': [
            'Conversamos sobre el valor del trabajo bien hecho y sobre lo que cuesta una prenda cuando se hace con prisa.',
            'Reflexionamos sobre el aprovechamiento del material y los residuos del taller de confección.',
            'Valoramos el textil boliviano y lo que aporta a la identidad y a la economía de nuestras familias.',
        ],
        'Producción': [
            'Entregamos la prenda o la muestra terminada con su ficha técnica: material, medidas y proceso.',
            'Armamos un muestrario del curso con las técnicas logradas durante el trimestre.',
            'Presentamos nuestras prendas a la comunidad educativa y recogemos sus comentarios.',
        ],
    },
    'contable': {
        'Práctica': [
            'Trabajamos con documentos reales del comercio —facturas, recibos, notas— y registramos las operaciones del contenido de la semana.',
            'Partimos del caso de un emprendimiento de nuestra comunidad y llevamos sus registros durante la semana.',
            'Revisamos registros con errores y los corregimos, explicando en qué consistía la falla.',
        ],
        'Teoría': [
            'Estudiamos el fundamento del registro: qué representa cada cuenta y por qué la operación se anota así.',
            'Revisamos la normativa vigente que aplica a lo que estamos registrando.',
            'Analizamos qué información entrega un estado financiero y qué decisiones permite tomar.',
        ],
        'Valoración': [
            'Conversamos sobre la honestidad en el manejo de recursos que son de otras personas o de la comunidad.',
            'Reflexionamos sobre las consecuencias de un registro mal llevado para un emprendimiento familiar.',
            'Valoramos el aporte de una contabilidad clara a la sostenibilidad de las iniciativas de nuestro entorno.',
        ],
        'Producción': [
            'Entregamos los registros del período debidamente organizados y respaldados con sus documentos.',
            'Elaboramos el estado financiero correspondiente y lo explicamos en lenguaje sencillo.',
            'Presentamos al curso el caso trabajado con sus conclusiones y recomendaciones.',
        ],
    },
    'humanistica': {
        'Práctica': [
            'Partimos de una situación de nuestra vida diaria relacionada con el contenido de la semana, la conversamos en grupo y recogemos lo que ya sabemos por experiencia.',
            'Salimos a la comunidad —la feria, el barrio, la familia— a observar o preguntar sobre lo que estamos estudiando, y traemos lo recogido al aula.',
            'Trabajamos en equipos un caso real y buscamos entre todos una forma de resolverlo con lo que sabemos.',
        ],
        'Teoría': [
            'Ordenamos lo aprendido con el aporte de {area}: los conceptos, las palabras y los procedimientos que nos permiten explicarlo.',
            'Leemos y comentamos textos y materiales sobre el tema, contrastándolos con lo que trajimos de nuestra experiencia.',
            'Comparamos lo que dicen los saberes de nuestros pueblos con lo que aportan los conocimientos universales.',
        ],
        'Valoración': [
            'Conversamos sobre para qué nos sirve esto en la vida y en el trabajo, y qué cambia en nosotros al aprenderlo.',
            'Reflexionamos sobre cómo lo aprendido nos ayuda a ejercer nuestros derechos y a participar en la comunidad.',
            'Valoramos el saber de nuestros mayores sobre este tema y lo que aporta a nuestra formación.',
        ],
        'Producción': [
            'Elaboramos un producto concreto —un texto, un cálculo aplicado, un registro, una propuesta— que muestre lo aprendido.',
            'Compartimos con la familia o la comunidad lo que trabajamos, en el formato que mejor llegue.',
            'Presentamos al grupo nuestro trabajo y recogemos aportes para mejorarlo.',
        ],
    },
}

# ── Criterios por familia: SER 2 · SABER 3 · HACER 3 ─────────────────────────
# DECIDIR no lleva criterio en el PDC: va a la autoevaluación.
CRITERIOS = {
    'taller': {
        'SER': ['Asume el cuidado propio y del compañero en el trabajo de taller',
                'Manifiesta responsabilidad en el uso y la devolución de la herramienta'],
        'SABER': ['Explica el funcionamiento de los componentes trabajados en el trimestre',
                  'Interpreta las especificaciones técnicas del fabricante',
                  'Identifica las fallas más frecuentes y sus causas'],
        'HACER': ['Aplica el equipo de protección antes de iniciar cada práctica',
                  'Ejecuta la operación respetando el procedimiento y las medidas',
                  'Entrega el trabajo terminado con su ficha de registro'],
    },
    'laboratorio': {
        'SER': ['Asume con rigor el registro de cada medición que realiza',
                'Manifiesta cuidado con su seguridad y la del grupo en el laboratorio'],
        'SABER': ['Explica el fundamento del proceso estudiado en el trimestre',
                  'Interpreta los resultados obtenidos frente a los valores de referencia',
                  'Reconoce los riesgos de los materiales que manipula'],
        'HACER': ['Ejecuta el ensayo siguiendo el procedimiento establecido',
                  'Registra los datos con su unidad y de forma legible',
                  'Elabora el informe con procedimiento, datos y conclusión'],
    },
    'cocina': {
        'SER': ['Asume la responsabilidad con la salud de quien consume lo que prepara',
                'Manifiesta orden e higiene permanentes en su estación de trabajo'],
        'SABER': ['Explica la técnica culinaria trabajada y sus fundamentos',
                  'Reconoce las reglas de inocuidad que aplican a cada preparación',
                  'Identifica los productos de la región aptos para la preparación'],
        'HACER': ['Aplica las normas de higiene antes y durante la elaboración',
                  'Elabora la preparación respetando el procedimiento y los tiempos',
                  'Presenta el producto terminado con su ficha de receta y costo'],
    },
    'computo': {
        'SER': ['Asume el uso responsable de la información y los datos de otras personas',
                'Manifiesta perseverancia ante los errores y las fallas'],
        'SABER': ['Explica el funcionamiento de la solución que construyó',
                  'Interpreta la documentación y la simbología de la especialidad',
                  'Compara alternativas de solución y sus límites'],
        'HACER': ['Construye el montaje o el programa hasta dejarlo funcionando',
                  'Diagnostica fallas midiendo y descartando por partes',
                  'Documenta su trabajo para que otra persona pueda usarlo'],
    },
    'obra': {
        'SER': ['Asume la responsabilidad con la seguridad de quienes habitarán la obra',
                'Manifiesta prolijidad y orden en el trazo y en el trabajo'],
        'SABER': ['Explica la función de los elementos constructivos estudiados',
                  'Interpreta planos y simbología del dibujo técnico',
                  'Reconoce los riesgos laborales propios de la construcción'],
        'HACER': ['Levanta croquis y medidas de un elemento real del contexto',
                  'Ejecuta la operación constructiva respetando las normas de seguridad',
                  'Calcula cantidades y costos con precios del mercado local'],
    },
    'textil': {
        'SER': ['Asume el valor del trabajo bien hecho en cada terminación',
                'Manifiesta cuidado con el material y aprovecha los retazos'],
        'SABER': ['Explica las características de las fibras y materiales que utiliza',
                  'Interpreta el patrón y las medidas de la prenda',
                  'Reconoce los saberes textiles de nuestros pueblos'],
        'HACER': ['Prepara y opera la máquina respetando las normas de seguridad',
                  'Traza el patrón a partir de medidas reales',
                  'Entrega la prenda terminada con su ficha técnica'],
    },
    'contable': {
        'SER': ['Asume la honestidad en el manejo de recursos que son de otros',
                'Manifiesta orden y respaldo documental en todo registro'],
        'SABER': ['Explica qué representa cada cuenta utilizada',
                  'Interpreta la normativa vigente aplicable a la operación',
                  'Reconoce qué información entrega cada estado financiero'],
        'HACER': ['Registra las operaciones a partir de documentos reales',
                  'Detecta y corrige errores en registros existentes',
                  'Elabora el estado financiero del período trabajado'],
    },
    'humanistica': {
        'SER': ['Asume con respeto la palabra y la experiencia de sus compañeros',
                'Manifiesta constancia en su proceso de aprendizaje'],
        'SABER': ['Explica con sus palabras los conceptos trabajados en el trimestre',
                  'Relaciona lo aprendido con situaciones de su vida y su trabajo',
                  'Reconoce el aporte de los saberes de su comunidad al tema'],
        'HACER': ['Aplica lo aprendido a una situación concreta de su entorno',
                  'Elabora un producto que evidencia lo trabajado',
                  'Comparte y sustenta su trabajo ante el grupo'],
    },
}


def q(v):
    return "'" + str(v).replace("'", "''") + "'"


def main():
    ok, texto = consultar("""
        SELECT DISTINCT nivel, area FROM public.cat_contenidos
         WHERE nivel IN ('BTH', 'CEA') ORDER BY nivel, area""")
    if not ok:
        print(f'ERROR: {texto}')
        sys.exit(1)

    import json
    areas = json.loads(texto)
    familia_de = {a: f for f, lista in FAMILIA.items() for a in lista}

    momentos, criterios, sin_familia = [], [], set()
    for fila in areas:
        fam = familia_de.get(fila['area'])
        if not fam:
            sin_familia.add(fila['area'])
            continue
        for tipo, variantes in MOMENTOS[fam].items():
            for v in variantes:
                momentos.append(
                    f"  ({q(fila['nivel'])}, {q(fila['area'])}, {q(tipo)}, "
                    f"{q(v.replace('{area}', fila['area']))}, {q(NOTAS)})")
        for dim, lista in CRITERIOS[fam].items():
            for c in lista:
                criterios.append(
                    f"  ({q(fila['nivel'])}, {q(fila['area'])}, {q(dim)}, {q(c)}, {q(NOTAS)})")

    cuerpo_m = ',\n'.join(momentos)
    cuerpo_c = ',\n'.join(criterios)
    SALIDA.write_text(f"""-- Momentos formativos y criterios POR ÁREA para BTH y CEA.
--
-- `catalogoQueries.js` ya tiene la red de seguridad —`secuenciasSinteticasSin-
-- Catalogo`— que arma las semanas que falten con los momentos y criterios del
-- ÁREA, sin necesidad de una secuencia por contenido. Pero sólo entra si esa
-- área tiene alguno, y BTH y CEA tenían CERO: por eso «Armar mi plan» les dejaba
-- las semanas en blanco.
--
-- Tres variantes de cada momento por área, para que la red rote entre ellas y
-- las cuatro semanas no salgan iguales.
--
-- Los textos se escribieron por FAMILIA DE OFICIO: no es lo mismo un taller
-- mecánico que un laboratorio, una cocina, una obra, un aula de cómputo o la
-- conversación de un curso de personas adultas. Son andamiaje editable y `notas`
-- lo dice; no son prescripción ministerial.
--
-- DECIDIR no lleva criterio: en el PDC va a la autoevaluación.
--
-- Idempotente: no duplica si ya hay momentos de esa área.
INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, notas)
SELECT v.*
FROM (VALUES
{cuerpo_m}
) AS v(nivel, area, momento, texto, notas)
WHERE NOT EXISTS (
  SELECT 1 FROM public.cat_momentos_formativos m
   WHERE m.nivel = v.nivel AND m.area = v.area AND m.momento = v.momento
     AND m.texto = v.texto);

INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, notas)
SELECT v.*
FROM (VALUES
{cuerpo_c}
) AS v(nivel, area, dimension, texto, notas)
WHERE NOT EXISTS (
  SELECT 1 FROM public.cat_criterios_evaluacion c
   WHERE c.nivel = v.nivel AND c.area = v.area AND c.dimension = v.dimension
     AND c.texto = v.texto);
""", encoding='utf-8')

    print(f'{SALIDA.name}: {len(momentos)} momentos y {len(criterios)} criterios '
          f'para {len(areas) - len(sin_familia)} áreas')
    if sin_familia:
        print(f'  ⚠ sin familia asignada: {sorted(sin_familia)}')


if __name__ == '__main__':
    main()
