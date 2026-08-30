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
            'Evaluamos qué aprendimos esta semana en el taller, cómo lo aprendimos —en qué parte del trabajo se nos hizo claro— y para qué nos sirve cuando el trabajo sea de un cliente real.',
            'Evaluamos qué aprendimos al buscar la falla, cómo llegamos al diagnóstico y para qué le sirve a la familia que confía su equipo en nuestras manos.',
            'Evaluamos qué aprendimos sobre la seguridad, cómo cuidamos la herramienta y al compañero, y para qué importa ese cuidado en el taller de nuestra zona.',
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
            'Evaluamos qué aprendimos en el ensayo, cómo lo aprendimos al registrar cada medición y para qué sirve un dato bien tomado cuando alguien decide a partir de él.',
            'Evaluamos qué aprendimos sobre el proceso, cómo interpretamos los resultados y para qué le sirve a la salud y a la producción de nuestra región.',
            'Evaluamos qué aprendimos sobre el manejo seguro de materiales, cómo lo pusimos en práctica y para qué protege eso al ambiente y a nosotros mismos.',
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
            'Evaluamos qué aprendimos en la preparación, cómo lo aprendimos al repetir la técnica y para qué nos sirve ante quien va a comer lo que hacemos.',
            'Evaluamos qué aprendimos sobre la higiene, cómo la sostuvimos durante todo el proceso y para qué es tan seria en la salud de las personas.',
            'Evaluamos qué aprendimos de nuestros productos regionales, cómo los trabajamos y para qué vale conservar la cocina de nuestras abuelas.',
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
            'Evaluamos qué aprendimos al construir la solución, cómo la fuimos corrigiendo y para qué le sirve a quien la va a usar.',
            'Evaluamos qué aprendimos buscando la falla, cómo la localizamos paso a paso y para qué nos sirve esa forma de pensar fuera del aula.',
            'Evaluamos qué aprendimos sobre el manejo de la información, cómo la cuidamos y para qué importa la confianza de quien nos la entrega.',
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
            'Evaluamos qué aprendimos del elemento constructivo, cómo lo entendimos al medirlo y dibujarlo, y para qué sirve en la seguridad de quienes habitarán la obra.',
            'Evaluamos qué aprendimos sobre los riesgos del oficio, cómo los prevenimos y para qué importa cada norma que a veces parece un estorbo.',
            'Evaluamos qué aprendimos al calcular el trabajo, cómo llegamos al costo y para qué le sirve a una familia que quiere construir con lo que tiene.',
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
            'Evaluamos qué aprendimos de la técnica, cómo la logramos al repetirla y para qué se nota en el acabado de la prenda.',
            'Evaluamos qué aprendimos al trazar y medir, cómo corregimos lo que no calzaba y para qué sirve la precisión en este oficio.',
            'Evaluamos qué aprendimos de los saberes textiles de nuestros pueblos, cómo los reconocimos y para qué queremos conservarlos.',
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
            'Evaluamos qué aprendimos al registrar, cómo entendimos el porqué de cada anotación y para qué le sirve a un emprendimiento saber dónde está parado.',
            'Evaluamos qué aprendimos al corregir errores, cómo los detectamos y para qué importa esa revisión cuando se maneja plata ajena.',
            'Evaluamos qué aprendimos sobre la honestidad en el manejo de recursos, cómo se sostiene en la práctica diaria y para qué la necesita nuestra comunidad.',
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
            'Evaluamos qué aprendimos esta semana, cómo lo aprendimos —qué nos ayudó y qué se nos hizo difícil— y para qué nos sirve en la vida y en el trabajo.',
            'Evaluamos qué aprendimos al escuchar a los demás, cómo cambió lo que pensábamos y para qué nos sirve al participar en nuestra comunidad.',
            'Evaluamos qué aprendimos de los saberes de nuestros mayores, cómo dialogan con lo que estudiamos y para qué vale sostener esa memoria.',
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



# ── Recursos por familia ─────────────────────────────────────────────────────
# `fetchMaterialesArea` EXCLUYE el tipo «texto» a propósito: la columna Recursos
# del PDC lista lo que se usa en la mano, no bibliografía. Por eso aquí no hay
# ningún 'texto'.
RECURSOS = {
    'taller': [
        ('material', 'Juego de herramientas del taller'),
        ('material', 'Equipo de protección personal (guantes, lentes, mandil)'),
        ('material', 'Instrumentos de medición: calibrador y micrómetro'),
        ('digital', 'Manual del fabricante y especificaciones técnicas'),
        ('material', 'Ficha de registro de trabajo del estudiante'),
    ],
    'laboratorio': [
        ('material', 'Material de vidrio y equipo básico de laboratorio'),
        ('material', 'Equipo de protección personal y campana de extracción'),
        ('material', 'Balanza y material de medición volumétrica'),
        ('digital', 'Hojas de seguridad de los reactivos utilizados'),
        ('material', 'Bitácora de laboratorio del estudiante'),
    ],
    'cocina': [
        ('material', 'Menaje y utensilios de cocina del taller'),
        ('material', 'Insumos frescos del mercado local'),
        ('material', 'Termómetro de cocina y balanza'),
        ('material', 'Indumentaria de cocina y elementos de higiene'),
        ('digital', 'Fichas de receta y costeo'),
    ],
    'computo': [
        ('material', 'Equipos de cómputo del laboratorio'),
        ('material', 'Componentes, cables y conectores para el montaje'),
        ('material', 'Multímetro e instrumentos de medición'),
        ('digital', 'Entorno de programación y simulador'),
        ('digital', 'Documentación técnica y esquemas de la especialidad'),
    ],
    'obra': [
        ('material', 'Instrumentos de medición: cinta, nivel y plomada'),
        ('material', 'Muestras de materiales de construcción'),
        ('digital', 'Planos de obra para lectura e interpretación'),
        ('material', 'Equipo de protección personal para obra'),
        ('digital', 'Planilla de cómputos métricos y precios locales'),
    ],
    'textil': [
        ('material', 'Máquinas de coser del taller'),
        ('material', 'Telas, hilos y avíos de confección'),
        ('material', 'Instrumentos de trazo: cinta métrica, reglas y tizas'),
        ('digital', 'Moldes y patrones base'),
        ('material', 'Muestrario de fibras y tejidos'),
    ],
    'contable': [
        ('material', 'Documentos comerciales reales: facturas, recibos y notas'),
        ('material', 'Libros y formularios contables'),
        ('digital', 'Planilla electrónica para registros y estados financieros'),
        ('digital', 'Plan de cuentas y normativa tributaria vigente'),
        ('material', 'Calculadora'),
    ],
    'humanistica': [
        ('material', 'Materiales del entorno y objetos de la comunidad'),
        ('material', 'Papelógrafos, tarjetas y material de escritura'),
        ('digital', 'Mapas, imágenes y material audiovisual del tema'),
        ('material', 'Testimonios y relatos recogidos en la comunidad'),
        ('material', 'Material concreto para el trabajo en grupo'),
    ],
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

    momentos, criterios, recursos, sin_familia = [], [], [], set()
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
        for tipo, titulo in RECURSOS[fam]:
            recursos.append(
                f"  ({q(fila['nivel'])}, {q(fila['area'])}, {q(tipo)}, {q(titulo)}, {q(NOTAS)})")
        for dim, lista in CRITERIOS[fam].items():
            for c in lista:
                criterios.append(
                    f"  ({q(fila['nivel'])}, {q(fila['area'])}, {q(dim)}, {q(c)}, {q(NOTAS)})")

    cuerpo_m = ',\n'.join(momentos)
    cuerpo_c = ',\n'.join(criterios)
    cuerpo_r = ',\n'.join(recursos)
    SALIDA.write_text(f"""-- Momentos, criterios y recursos POR ÁREA para BTH y CEA.
--
-- `catalogoQueries.js` ya tiene la red de seguridad —`secuenciasSinteticasSin-
-- Catalogo`— que arma las semanas que falten con los momentos y criterios del
-- ÁREA, y `fetchMaterialesArea` que les cuelga los recursos. Pero sólo entran si
-- el área tiene alguno, y BTH y CEA tenían CERO: por eso «Armar mi plan» dejaba
-- las semanas en blanco y sin recursos.
--
-- Tres variantes de cada momento por área, para que la red rote y las cuatro
-- semanas no salgan iguales. Escritos por FAMILIA DE OFICIO: no es lo mismo un
-- taller mecánico que un laboratorio, una cocina, una obra, un aula de cómputo o
-- la conversación de un curso de personas adultas.
--
-- LA VALORACIÓN ES METACOGNITIVA, y no es un detalle de estilo: el validador de
-- coherencia exige que alguna semana responda «¿qué aprendí?, ¿cómo lo aprendí?»
-- y la primera versión de estos textos no lo hacía, así que todo PDC de BTH
-- salía con un error. Siguen la forma del PDC real: qué / cómo / para qué.
--
-- LOS RECURSOS NO LLEVAN TIPO «texto» a propósito: `fetchMaterialesArea` los
-- excluye, porque esa columna lista lo que se usa en la mano, no bibliografía.
--
-- DECIDIR no lleva criterio: en el PDC va a la autoevaluación.
--
-- Los momentos se reemplazan (la Valoración cambió); sólo los de este andamiaje,
-- identificados por sus `notas`. Criterios y recursos son idempotentes.
DELETE FROM public.cat_momentos_formativos
 WHERE nivel IN ('BTH','CEA') AND notas LIKE 'Andamiaje PDCFast%';

INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, notas)
SELECT v.*
FROM (VALUES
{cuerpo_m}
) AS v(nivel, area, momento, texto, notas);

INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, notas)
SELECT v.*
FROM (VALUES
{cuerpo_c}
) AS v(nivel, area, dimension, texto, notas)
WHERE NOT EXISTS (
  SELECT 1 FROM public.cat_criterios_evaluacion c
   WHERE c.nivel = v.nivel AND c.area = v.area AND c.dimension = v.dimension
     AND c.texto = v.texto);

INSERT INTO public.cat_recursos_didacticos (nivel, area, tipo, titulo, notas)
SELECT v.*
FROM (VALUES
{cuerpo_r}
) AS v(nivel, area, tipo, titulo, notas)
WHERE NOT EXISTS (
  SELECT 1 FROM public.cat_recursos_didacticos r
   WHERE r.nivel = v.nivel AND r.area = v.area AND r.titulo = v.titulo);
""", encoding='utf-8')

    print(f'{SALIDA.name}: {len(momentos)} momentos, {len(criterios)} criterios '
          f'y {len(recursos)} recursos para {len(areas) - len(sin_familia)} áreas')
    if sin_familia:
        print(f'  ⚠ sin familia asignada: {sorted(sin_familia)}')


if __name__ == '__main__':
    main()
