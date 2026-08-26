#!/usr/bin/env python3
"""Genera el desarrollo pedagógico de BTH: momentos, criterios y objetivos.

QUE ES Y QUE NO ES: los Planes y Programas de BTH dan los MODULOS —«Motores a
gasolina I», «Reposteria II»—, no como se trabajan en el aula. Eso ultimo se
redacta, igual que se redacto en su dia para Secundaria. Este archivo tiene esa
redaccion a la vista para que se pueda revisar y corregir, en vez de esconderla
dentro de un SQL de 100 filas.

Todo lo que sale de aqui va marcado en `notas` como redaccion de la aplicacion,
NUNCA como enunciado ministerial: es lo que permite distinguirlo y revertirlo.

Los momentos van por CARRERA y no por año porque `cat_momentos_formativos` no
tiene columna de grado y el fallback (`secuenciasSinteticasSinCatalogo`) filtra
por nivel+area. Se cargan varias variantes de cada momento para que las cuatro
semanas del PDC no salgan con el mismo texto: el fallback las rota.

Los objetivos de aprendizaje SI son por año y trimestre, y se construyen con los
titulos de los modulos oficiales de ese trimestre, leidos del CSV.

Uso:
    python scripts/contenidos-oficiales/bth_desarrollo.py <carpeta_csv> <salida.sql>
"""
import csv
import io
import re
import os
import sys

NOTA = 'Redaccion PDCFast 2026-08-26 para BTH: desarrollo pedagogico, no enunciado ministerial.'

# ── Momentos del proceso formativo, por carrera ──────────────────────────────
# Cuatro variantes de cada momento: el PDC tiene cuatro semanas y el fallback
# rota, asi que con cuatro no se repite ninguna dentro del mismo plan.
MOMENTOS = {
    'Gastronomía': {
        'Práctica': [
            'Recorremos el mercado de la zona identificando los productos de temporada, sus precios y su procedencia, y registramos cuáles se usan en la preparación que vamos a trabajar.',
            'Reconocemos en el taller de cocina los utensilios, equipos y áreas de trabajo, y practicamos su uso aplicando las normas de higiene y seguridad antes de encender una hornalla.',
            'Elaboramos la preparación paso a paso siguiendo la receta estándar, controlando tiempos, temperaturas y porciones, y anotamos lo que ocurre en cada etapa.',
            'Visitamos o entrevistamos a una cocinera o cocinero de la comunidad para conocer cómo prepara este alimento y qué saberes le enseñaron sus mayores.',
        ],
        'Teoría': [
            'Estudiamos la ficha técnica de la preparación: ingredientes, gramajes, rendimiento y costo, y comparamos lo que dice con lo que nos salió en el taller.',
            'Analizamos las normas de inocuidad alimentaria que corresponden a este proceso y qué riesgo concreto previene cada una.',
            'Revisamos el origen histórico y cultural del producto o la técnica, y su lugar en la gastronomía de nuestra región.',
            'Comparamos las técnicas culinarias aplicadas, identificando en qué cambia el resultado según el método, el corte o la cocción elegida.',
        ],
        'Valoración': [
            'Reflexionamos sobre la relación entre lo que cocinamos y la salud de quienes lo comen, y nos preguntamos qué aprendimos esta semana y cómo lo aprendimos.',
            'Valoramos los saberes alimentarios de nuestras abuelas y abuelos, y revisamos qué aprendimos de ellos que no estaba en el recetario.',
            'Analizamos el desperdicio que generamos en el taller y nos preguntamos qué aprendimos sobre el aprovechamiento de la materia prima.',
            'Dialogamos sobre el trabajo en equipo en la cocina y cada quien dice qué aprendió de sus compañeros y qué le costó más.',
        ],
        'Producción': [
            'Presentamos la preparación terminada aplicando criterios de montaje y porcionado, y la evaluamos con una ficha de degustación.',
            'Elaboramos el recetario del módulo con las fichas técnicas trabajadas, su costo y sus recomendaciones de conservación.',
            'Organizamos un servicio para la comunidad educativa aplicando lo aprendido, con su carta y su cálculo de insumos.',
            'Proponemos una variante del producto usando insumos de nuestra región y calculamos su precio de venta.',
        ],
    },
    'Mecánica Automotriz': {
        'Práctica': [
            'Reconocemos en el taller las herramientas, instrumentos y equipos que exige el trabajo del módulo, y practicamos su uso y su resguardo aplicando las normas de seguridad industrial.',
            'Identificamos sobre el vehículo o la maqueta los componentes del sistema que vamos a estudiar, siguiendo el recorrido de sus partes.',
            'Realizamos el desmontaje y montaje de las piezas siguiendo la secuencia del manual del fabricante y registramos las medidas obtenidas.',
            'Diagnosticamos una falla real o simulada, anotando los síntomas observados antes de proponer una causa.',
        ],
        'Teoría': [
            'Estudiamos el principio de funcionamiento del sistema y las magnitudes que lo describen, apoyándonos en esquemas y en el manual técnico.',
            'Interpretamos las especificaciones del fabricante: tolerancias, torques y valores de referencia, y por qué salirse de ellos daña el conjunto.',
            'Analizamos los cálculos matemáticos y los principios físicos o químicos que explican lo que observamos en el taller.',
            'Comparamos las tecnologías empleadas en distintos modelos de vehículo y qué problema vino a resolver cada una.',
        ],
        'Valoración': [
            'Reflexionamos sobre la responsabilidad del mecánico —un trabajo mal hecho pone en riesgo la vida de quien conduce— y nos preguntamos qué aprendimos esta semana y cómo lo aprendimos.',
            'Analizamos el impacto ambiental de los residuos del taller —aceites, refrigerantes, filtros— y revisamos qué aprendimos sobre su disposición correcta.',
            'Valoramos el orden y el cuidado de la herramienta como parte del oficio, y cada quien dice qué aprendió al respecto durante el trabajo.',
            'Dialogamos sobre la honestidad al informar al cliente lo que su vehículo necesita, y nos preguntamos qué aprendimos del caso que atendimos.',
        ],
        'Producción': [
            'Elaboramos el informe técnico del trabajo realizado, con el diagnóstico, el procedimiento aplicado y las mediciones registradas.',
            'Ejecutamos el mantenimiento preventivo del sistema estudiado siguiendo la hoja de ruta del fabricante.',
            'Armamos una ficha de servicio con el costo estimado de repuestos y mano de obra del trabajo del módulo.',
            'Ofrecemos el servicio aprendido a la comunidad educativa, organizando el taller y registrando cada atención.',
        ],
    },
    'Contaduría General': {
        'Práctica': [
            'Visitamos o entrevistamos a un negocio de nuestro barrio para conocer cómo registra sus ingresos y egresos, y qué documentos maneja a diario.',
            'Recopilamos y clasificamos documentos mercantiles reales —facturas, recibos, notas— identificando sus partes y su validez.',
            'Registramos las transacciones del período en los libros correspondientes, siguiendo el orden cronológico de las operaciones.',
            'Simulamos las operaciones de una iniciativa productiva del curso y llevamos su contabilidad durante el módulo.',
        ],
        'Teoría': [
            'Estudiamos la normativa vigente que regula esta operación y qué obligación concreta impone al contribuyente.',
            'Analizamos el plan y manual de cuentas: qué cuenta corresponde a cada hecho económico y por qué.',
            'Revisamos la ecuación contable y cómo cada transacción la mantiene en equilibrio.',
            'Interpretamos los estados financieros elaborados: qué dice cada cifra sobre la salud del emprendimiento.',
        ],
        'Valoración': [
            'Reflexionamos sobre la honestidad en el manejo de recursos ajenos, que sostiene la confianza en esta profesión, y nos preguntamos qué aprendimos esta semana y cómo lo aprendimos.',
            'Analizamos las consecuencias de un registro contable mal llevado para una familia y revisamos qué aprendimos al detectar nuestros propios errores.',
            'Valoramos el aporte de las iniciativas económicas comunitarias, y cada quien dice qué aprendió del negocio que visitamos.',
            'Dialogamos sobre la responsabilidad tributaria como aporte al bien común, y nos preguntamos qué aprendimos de la normativa que revisamos.',
        ],
        'Producción': [
            'Elaboramos los registros contables del período con su documentación de respaldo ordenada.',
            'Presentamos los estados financieros del ejercicio y explicamos sus resultados al curso.',
            'Armamos el archivo contable de la iniciativa productiva, listo para una revisión.',
            'Proponemos mejoras al manejo contable del negocio visitado, fundamentando cada sugerencia.',
        ],
    },
}

# ── Criterios de evaluación, por carrera (SER 2 · SABER 3 · HACER 3) ─────────
# El cupo es el de un área de 4 o más horas semanales, que es el caso de la
# Técnica Especializada (ver docs/analisis-pedagogico.md §4.4). DECIDIR no lleva
# criterio en el PDC (Art. 31.4): va a la autoevaluación.
CRITERIOS = {
    'Gastronomía': {
        'SER': [
            'Asume con responsabilidad las normas de higiene y seguridad en el taller de cocina.',
            'Trabaja en equipo respetando las funciones asignadas en la brigada.',
        ],
        'SABER': [
            'Explica las técnicas culinarias aplicadas y el efecto de cada una en el producto.',
            'Identifica los riesgos de inocuidad del proceso y la medida que los previene.',
            'Reconoce el valor nutricional y cultural de los insumos empleados.',
        ],
        'HACER': [
            'Elabora la preparación aplicando la ficha técnica, con el rendimiento y la presentación previstos.',
            'Manipula equipos y utensilios con destreza y sin poner en riesgo a sus compañeros.',
            'Registra costos y rendimientos de la producción realizada.',
        ],
    },
    'Mecánica Automotriz': {
        'SER': [
            'Asume las normas de seguridad industrial y el cuidado de la herramienta como parte del oficio.',
            'Actúa con honestidad al informar el estado real del vehículo y el trabajo necesario.',
        ],
        'SABER': [
            'Explica el principio de funcionamiento del sistema estudiado y sus componentes.',
            'Interpreta las especificaciones técnicas del fabricante y sus tolerancias.',
            'Relaciona los principios matemáticos, físicos y químicos con lo observado en el taller.',
        ],
        'HACER': [
            'Realiza el desmontaje, montaje y ajuste siguiendo la secuencia del manual.',
            'Diagnostica fallas a partir de los síntomas y las mediciones obtenidas.',
            'Elabora el informe técnico del servicio con su procedimiento y resultados.',
        ],
    },
    'Contaduría General': {
        'SER': [
            'Maneja con honestidad y reserva la información económica que se le confía.',
            'Cumple con orden y puntualidad los plazos del registro contable.',
        ],
        'SABER': [
            'Explica la normativa que regula las operaciones registradas.',
            'Identifica la cuenta que corresponde a cada hecho económico según el plan de cuentas.',
            'Interpreta los estados financieros y lo que revelan sobre el emprendimiento.',
        ],
        'HACER': [
            'Registra las transacciones en los libros con su documentación de respaldo.',
            'Elabora los estados financieros del período aplicando la normativa vigente.',
            'Organiza el archivo contable de forma que resista una revisión.',
        ],
    },
}

# ── Materiales del taller, por carrera ───────────────────────────────────────
# La columna Recursos del PDC NO sale de los momentos: se arma con el banco de
# `cat_recursos_didacticos` por nivel+area. Sin esto la columna queda en blanco
# aunque el resto del plan salga completo. Se excluyen los textos del Ministerio
# (`tipo = 'texto'`), que la app filtra a proposito.
RECURSOS = {
    'Gastronomía': [
        ('Utensilios de cocina: cuchillos, tablas, bowls y balanza', 'material'),
        ('Equipos del taller: cocina industrial, horno y refrigerador', 'material'),
        ('Insumos de temporada del mercado local', 'material'),
        ('Fichas técnicas y recetas estándar del módulo', 'material'),
        ('Indumentaria y elementos de higiene: mandil, gorro, guantes', 'material'),
        ('Planillas de costos y rendimiento', 'material'),
    ],
    'Mecánica Automotriz': [
        ('Juego de herramientas de mano y llaves de torque', 'material'),
        ('Instrumentos de medición: calibrador, micrómetro y multímetro', 'material'),
        ('Motor o maqueta didáctica del sistema en estudio', 'material'),
        ('Manual de taller del fabricante', 'material'),
        ('Elementos de protección personal y extintor', 'material'),
        ('Recipientes para la disposición de aceites y residuos', 'material'),
    ],
    'Contaduría General': [
        ('Documentos mercantiles: facturas, recibos y notas de remisión', 'material'),
        ('Libros contables: diario, mayor e inventarios', 'material'),
        ('Plan y manual de cuentas', 'material'),
        ('Calculadora y planillas de cálculo', 'material'),
        ('Normativa tributaria vigente', 'material'),
        ('Formularios de declaración impositiva', 'material'),
    ],
}

# Rasgo del año, para que el objetivo de aprendizaje distinga 4to de 6to: la
# progresion la fija el Reglamento BTH (art. 13.b) y los perfiles de cada año.
RASGO_ANIO = {
    '4°': ('reconocemos y aplicamos', 'iniciarnos con seguridad en el oficio'),
    '5°': ('profundizamos y practicamos', 'ganar destreza en los procesos de la especialidad'),
    '6°': ('consolidamos y gestionamos', 'emprender proyectos productivos en nuestra comunidad'),
}

VALOR_CARRERA = {
    'Gastronomía': 'la responsabilidad con la salud de quienes comen lo que preparamos',
    'Mecánica Automotriz': 'la responsabilidad con la seguridad de quienes conducen',
    'Contaduría General': 'la honestidad en el manejo de los recursos de la comunidad',
}


# Preposiciones y articulos que NO son siglas aunque vengan cortos.
_MENUDAS = {'de', 'la', 'el', 'y', 'en', 'con', 'del', 'las', 'los', 'por', 'al', 'a', 'e'}


def bonito(titulo):
    """«SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001» -> «Sistemas de gestión ambiental ISO 14001».

    Un `capitalize()` a secas convierte las siglas en palabras («iso»), y esto va
    al objetivo de aprendizaje que se imprime en el documento.
    """
    palabras = titulo.split()
    out = []
    for i, p in enumerate(palabras):
        bajo = p.lower()
        es_sigla = p.isupper() and p.isalpha() and len(p) <= 4 and bajo not in _MENUDAS
        if es_sigla:
            out.append(p)
        elif i == 0:
            out.append(bajo.capitalize())
        else:
            out.append(bajo)
    return ' '.join(out)


def lit(v):
    s = (v or '').strip()
    return 'NULL' if not s else "'" + s.replace("'", "''") + "'"


def objetivos(carpeta):
    """Un objetivo por carrera, año y trimestre, con los MODULOS reales."""
    ruta = os.path.join(carpeta, 'contenidos-bth.csv')
    with io.open(ruta, encoding='utf-8-sig', newline='') as f:
        filas = [x for x in csv.DictReader(f, delimiter=';') if x['nivel'].strip() == 'BTH']

    normaliza_grado = {
        'CUARTO AÑO DE ESCOLARIDAD': '4°',
        'QUINTO AÑO DE ESCOLARIDAD': '5°',
        'SEXTO AÑO DE ESCOLARIDAD': '6°',
    }
    normaliza_area = {
        'GASTRONOMÍA': 'Gastronomía',
        'MECÁNICA AUTOMOTRIZ': 'Mecánica Automotriz',
        'CONTADURÍA GENERAL': 'Contaduría General',
    }

    agrupado = {}
    for f in filas:
        area = normaliza_area.get(f['area'].strip(), f['area'].strip())
        grado = normaliza_grado.get(f['grado'].strip(), f['grado'].strip())
        agrupado.setdefault((area, grado, int(f['trimestre'])), []).append(f['titulo'].strip())

    vals = []
    for (area, grado, trim), titulos in sorted(agrupado.items()):
        verbo, finalidad = RASGO_ANIO.get(grado, ('desarrollamos', 'fortalecer nuestra formación'))
        # Como mucho tres modulos: Contaduria de 5to tiene DIECIOCHO en un
        # trimestre y listarlos todos daba un objetivo ilegible de diez lineas.
        elegidos = [bonito(t) for t in titulos[:3]]
        modulos = ', '.join(elegidos)
        if len(titulos) > 3:
            modulos += ', entre otros del trimestre'
        texto = (
            f'Fortalecemos {VALOR_CARRERA[area]}, mientras {verbo} los saberes de {modulos}, '
            f'a través de la práctica en el taller, el estudio de las especificaciones técnicas y '
            f'la reflexión sobre nuestro trabajo, para {finalidad}.'
        )
        vals.append(
            f'  ({lit("BTH")}, {lit(area)}, {lit(grado)}, {trim}, {lit(texto)}, {lit(NOTA)})'
        )
    return vals


def comprobar_valoraciones():
    """La Valoracion tiene que cerrar el ciclo metacognitivo.

    `validarCoherenciaArea` marca como ERROR —no aviso— que ninguna semana
    pregunte al estudiante que aprendio. La primera redaccion reflexionaba sobre
    valores y se olvidaba de eso, y el PDC de BTH salia en rojo. Se comprueba al
    generar para no volver a cargarlo mal.
    """
    patron = re.compile(r'\(\s*valoraci[oó]n\s*\)|qu[eé]\s+aprend[ií]', re.I)
    malas = [
        (carrera, t)
        for carrera, m in MOMENTOS.items()
        for t in m['Valoración']
        if not patron.search(t)
    ]
    if malas:
        for carrera, t in malas:
            print(f'  {carrera}: {t[:70]}...', file=sys.stderr)
        raise SystemExit(
            f'{len(malas)} valoraciones no preguntan que se aprendio: el validador '
            'de coherencia las marcaria en rojo en el PDC.'
        )


def main():
    comprobar_valoraciones()
    carpeta, salida = sys.argv[1], sys.argv[2]
    bloques = []

    vals = []
    for carrera, momentos in MOMENTOS.items():
        for tipo, textos in momentos.items():
            for t in textos:
                vals.append(f'  ({lit("BTH")}, {lit(carrera)}, {lit(tipo)}, {lit(t)}, {lit(NOTA)})')
    bloques.append(
        'INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, notas)\n'
        'SELECT v.nivel, v.area, v.momento, v.texto, v.notas\nFROM (VALUES\n'
        + ',\n'.join(vals)
        + '\n) AS v(nivel, area, momento, texto, notas)\n'
        'WHERE NOT EXISTS (\n'
        '  SELECT 1 FROM public.cat_momentos_formativos m\n'
        '   WHERE m.nivel = v.nivel AND m.area = v.area AND m.texto = v.texto\n);'
    )

    vals = []
    for carrera, dims in CRITERIOS.items():
        for dim, textos in dims.items():
            for t in textos:
                vals.append(f'  ({lit("BTH")}, {lit(carrera)}, {lit(dim)}, {lit(t)}, {lit(NOTA)})')
    bloques.append(
        'INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, notas)\n'
        'SELECT v.nivel, v.area, v.dimension, v.texto, v.notas\nFROM (VALUES\n'
        + ',\n'.join(vals)
        + '\n) AS v(nivel, area, dimension, texto, notas)\n'
        'WHERE NOT EXISTS (\n'
        '  SELECT 1 FROM public.cat_criterios_evaluacion c\n'
        '   WHERE c.nivel = v.nivel AND c.area = v.area AND c.texto = v.texto\n);'
    )

    vals = []
    for carrera, materiales in RECURSOS.items():
        for titulo, tipo in materiales:
            vals.append(f'  ({lit("BTH")}, {lit(carrera)}, {lit(tipo)}, {lit(titulo)}, {lit(NOTA)})')
    bloques.append(
        'INSERT INTO public.cat_recursos_didacticos (nivel, area, tipo, titulo, notas)\n'
        'SELECT v.nivel, v.area, v.tipo, v.titulo, v.notas\nFROM (VALUES\n'
        + ',\n'.join(vals)
        + '\n) AS v(nivel, area, tipo, titulo, notas)\n'
        'WHERE NOT EXISTS (\n'
        '  SELECT 1 FROM public.cat_recursos_didacticos r\n'
        '   WHERE r.nivel = v.nivel AND r.area = v.area AND r.titulo = v.titulo\n);'
    )

    vals = objetivos(carpeta)
    bloques.append(
        'INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, texto, notas)\n'
        'SELECT v.nivel, v.area, v.grado, v.trimestre, v.texto, v.notas\nFROM (VALUES\n'
        + ',\n'.join(vals)
        + '\n) AS v(nivel, area, grado, trimestre, texto, notas)\n'
        'WHERE NOT EXISTS (\n'
        '  SELECT 1 FROM public.cat_objetivos_aprendizaje o\n'
        '   WHERE o.nivel = v.nivel AND o.area = v.area AND o.grado = v.grado\n'
        '     AND o.trimestre = v.trimestre\n);'
    )

    cabecera = (
        '-- BTH · desarrollo pedagogico: momentos, criterios y objetivos de aprendizaje.\n'
        '--\n'
        '-- Los Planes y Programas dan los MODULOS de cada carrera, no como se trabajan\n'
        '-- en el aula. Sin esto el PDC de BTH salia con los contenidos y el resto de la\n'
        '-- tabla en blanco: no habia momentos, ni recursos, ni criterios, ni objetivo de\n'
        '-- aprendizaje, y la app no dejaba descargar el documento.\n'
        '--\n'
        '-- Generado por scripts/contenidos-oficiales/bth_desarrollo.py, donde el texto\n'
        '-- esta a la vista para revisarlo. `notas` lo marca como redaccion de la\n'
        '-- aplicacion y NO como enunciado ministerial: es lo que permite revertirlo.\n'
        '--\n'
        '-- Los momentos van por CARRERA y no por año porque cat_momentos_formativos no\n'
        '-- tiene columna de grado y el fallback filtra por nivel+area. Se cargan cuatro\n'
        '-- variantes de cada momento para que las cuatro semanas del PDC no salgan con\n'
        '-- el mismo texto: el fallback las rota.\n'
        '--\n'
        '-- Idempotente: WHERE NOT EXISTS.\n'
    )
    io.open(salida, 'w', encoding='utf-8', newline='\n').write(
        cabecera + '\n' + '\n\n'.join(bloques) + '\n'
    )
    print(f'{salida}: momentos, criterios y objetivos de BTH')


if __name__ == '__main__':
    main()
