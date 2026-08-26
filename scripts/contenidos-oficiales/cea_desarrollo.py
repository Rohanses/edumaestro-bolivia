#!/usr/bin/env python3
"""Desarrollo pedagógico de las carreras técnicas de CEA (EPJA).

QUE ES Y QUE NO ES: los Planes y Programas Tecnicos de EPJA dan los MODULOS de
100 horas —«Contabilidad I», «Tecnicas culinarias»—, no como se trabajan. Eso se
redacta, y aqui esta a la vista para revisarlo. Va marcado en `notas` como
redaccion de la aplicacion, NUNCA como enunciado ministerial.

QUE CAMBIA RESPECTO A BTH, y no es un detalle de forma:

1. El estudiante es una persona JOVEN O ADULTA que casi siempre ya trabaja. La
   practica arranca de lo que esa persona YA sabe y hace, no de cero: es lo que
   distingue la andragogia de la pedagogia escolar (Lineamientos EPJA 2023).
2. La evaluacion lleva DECIDIR. En el PDC de Educacion Regular esa dimension no
   lleva criterio (Art. 31.4 de la RM 0001/2026: va a la autoevaluacion), pero
   el Reglamento de Evaluacion EPJA (RM 0183/2024, art. 13) le da 10 puntos
   propios en la formacion tecnica. Por eso aqui hay cuatro dimensiones.
3. El modulo es la unidad de aprobacion —51 puntos por modulo—, asi que los
   criterios se escriben pensando en que cierran un modulo completo.

Uso:
    python scripts/contenidos-oficiales/cea_desarrollo.py <salida.sql>
"""
import io
import re
import sys

NOTA = 'Redaccion PDCFast 2026-08-26 para CEA tecnico: desarrollo pedagogico, no enunciado ministerial.'

MOMENTOS = {
    'Gastronomía': {
        'Práctica': [
            'Partimos de lo que ya sabemos cocinar: cada participante cuenta cómo prepara este alimento en su casa o en su puesto de venta, y anotamos las diferencias entre esas formas de hacerlo.',
            'Reconocemos los equipos y utensilios del taller, y practicamos su uso y su higiene aplicando las normas que exige un servicio de alimentación.',
            'Elaboramos la preparación siguiendo la receta estándar, controlando tiempos, temperaturas y porciones, y registramos el rendimiento obtenido.',
            'Visitamos un emprendimiento gastronómico de la zona para observar cómo organiza su producción, su costo y su atención al cliente.',
        ],
        'Teoría': [
            'Estudiamos la ficha técnica de la preparación —ingredientes, gramajes, rendimiento y costo— y la comparamos con lo que nos salió en el taller.',
            'Analizamos las normas de inocuidad que corresponden a este proceso y qué riesgo concreto previene cada una.',
            'Revisamos el valor nutricional de los insumos y su lugar en la alimentación de nuestras familias.',
            'Calculamos el costo de producción y el precio de venta, con la merma y la mano de obra incluidas.',
        ],
        'Valoración': [
            'Reflexionamos sobre nuestra responsabilidad con la salud de quienes comen lo que preparamos, y nos preguntamos qué aprendimos en este módulo y cómo lo aprendimos.',
            'Valoramos los saberes alimentarios que traemos de nuestras familias y revisamos qué aprendimos de ellos que no estaba en el recetario.',
            'Analizamos el desperdicio del taller y nos preguntamos qué aprendimos sobre aprovechar la materia prima, que es lo que sostiene un negocio.',
            'Cada participante dice qué aprendió que puede aplicar mañana mismo en su trabajo o en su emprendimiento.',
        ],
        'Producción': [
            'Presentamos la preparación terminada con su ficha técnica, su costo y su precio de venta.',
            'Elaboramos el recetario del módulo con las preparaciones trabajadas y sus recomendaciones de conservación.',
            'Organizamos un servicio real para la comunidad del centro, con su carta y su cálculo de insumos.',
            'Proponemos un producto propio con insumos de nuestra región y calculamos qué necesitamos para venderlo.',
        ],
    },
    'Mecánica Automotriz': {
        'Práctica': [
            'Partimos de la experiencia del grupo: quienes ya trabajan en talleres cuentan cómo resuelven esta falla, y comparamos esas formas de hacerlo.',
            'Reconocemos las herramientas, instrumentos y equipos del módulo, y practicamos su uso y su resguardo aplicando las normas de seguridad industrial.',
            'Realizamos el desmontaje y montaje de las piezas siguiendo la secuencia del manual del fabricante y registramos las medidas obtenidas.',
            'Diagnosticamos una falla real de un vehículo del taller, anotando los síntomas antes de proponer una causa.',
        ],
        'Teoría': [
            'Estudiamos el principio de funcionamiento del sistema y las magnitudes que lo describen, con esquemas y el manual técnico.',
            'Interpretamos las especificaciones del fabricante —tolerancias, torques, valores de referencia— y qué pasa cuando no se respetan.',
            'Analizamos los cálculos y los principios físicos o químicos que explican lo que vemos en el taller.',
            'Calculamos el costo del servicio: repuestos, insumos y horas de trabajo.',
        ],
        'Valoración': [
            'Reflexionamos sobre la responsabilidad del mecánico —un trabajo mal hecho pone en riesgo la vida de quien conduce— y nos preguntamos qué aprendimos en este módulo y cómo lo aprendimos.',
            'Analizamos qué hacemos con los residuos del taller —aceites, refrigerantes, filtros— y revisamos qué aprendimos sobre su disposición correcta.',
            'Dialogamos sobre la honestidad al informar al cliente lo que su vehículo necesita, y qué aprendimos del caso que atendimos.',
            'Cada participante dice qué aprendió que puede aplicar mañana mismo en su trabajo o en su emprendimiento.',
        ],
        'Producción': [
            'Elaboramos el informe técnico del trabajo, con el diagnóstico, el procedimiento y las mediciones registradas.',
            'Ejecutamos el mantenimiento preventivo del sistema siguiendo la hoja de ruta del fabricante.',
            'Armamos la ficha de servicio con su costo de repuestos y mano de obra, lista para presentar a un cliente.',
            'Atendemos vehículos de la comunidad del centro, organizando el taller y registrando cada servicio.',
        ],
    },
    'Contaduría General': {
        'Práctica': [
            'Partimos de lo que ya manejamos: cada participante cuenta cómo lleva las cuentas de su negocio, su casa o su organización, y qué documentos guarda.',
            'Recopilamos y clasificamos documentos mercantiles reales —facturas, recibos, notas— identificando sus partes y su validez.',
            'Registramos las transacciones del período en los libros correspondientes, en orden cronológico.',
            'Llevamos la contabilidad de una iniciativa productiva real del centro durante todo el módulo.',
        ],
        'Teoría': [
            'Estudiamos la normativa que regula esta operación y qué obligación concreta impone al contribuyente.',
            'Analizamos el plan y manual de cuentas: qué cuenta corresponde a cada hecho económico y por qué.',
            'Revisamos la ecuación contable y cómo cada transacción la mantiene en equilibrio.',
            'Interpretamos los estados financieros: qué dice cada cifra sobre la salud del emprendimiento.',
        ],
        'Valoración': [
            'Reflexionamos sobre la honestidad en el manejo de recursos ajenos, que sostiene la confianza en este oficio, y nos preguntamos qué aprendimos en este módulo y cómo lo aprendimos.',
            'Analizamos las consecuencias de un registro mal llevado para una familia o una organización, y qué aprendimos al detectar nuestros propios errores.',
            'Valoramos el aporte de las iniciativas económicas comunitarias y revisamos qué aprendimos del emprendimiento que acompañamos.',
            'Cada participante dice qué aprendió que puede aplicar mañana mismo en su trabajo o en su emprendimiento.',
        ],
        'Producción': [
            'Elaboramos los registros contables del período con su documentación de respaldo ordenada.',
            'Presentamos los estados financieros del ejercicio y explicamos qué revelan.',
            'Armamos el archivo contable de la iniciativa, listo para una revisión.',
            'Proponemos mejoras al manejo contable del negocio que acompañamos, fundamentando cada una.',
        ],
    },
}

# Cuatro dimensiones: en EPJA DECIDIR tiene sus propios 10 puntos (RM 0183/2024,
# art. 13), a diferencia del PDC de Educacion Regular.
CRITERIOS = {
    'Gastronomía': {
        'SER': ['Asume las normas de higiene y seguridad del taller como parte del oficio.'],
        'SABER': [
            'Explica las técnicas culinarias del módulo y el efecto de cada una en el producto.',
            'Identifica los riesgos de inocuidad del proceso y la medida que los previene.',
        ],
        'HACER': [
            'Elabora las preparaciones del módulo con el rendimiento y la presentación previstos.',
            'Calcula costos, mermas y precio de venta de lo que produce.',
        ],
        'DECIDIR': [
            'Toma decisiones sobre insumos, porciones y precios pensando en la salud de quien consume y en la sostenibilidad de su emprendimiento.',
        ],
    },
    'Mecánica Automotriz': {
        'SER': ['Asume las normas de seguridad industrial y el cuidado de la herramienta como parte del oficio.'],
        'SABER': [
            'Explica el funcionamiento del sistema estudiado y sus componentes.',
            'Interpreta las especificaciones técnicas del fabricante y sus tolerancias.',
        ],
        'HACER': [
            'Realiza el desmontaje, montaje y ajuste siguiendo la secuencia del manual.',
            'Diagnostica fallas a partir de los síntomas y las mediciones obtenidas.',
        ],
        'DECIDIR': [
            'Decide qué reparación corresponde y lo informa con honestidad, asumiendo que de ese trabajo depende la seguridad de quien conduce.',
        ],
    },
    'Contaduría General': {
        'SER': ['Maneja con honestidad y reserva la información económica que se le confía.'],
        'SABER': [
            'Explica la normativa que regula las operaciones registradas.',
            'Interpreta los estados financieros y lo que revelan sobre el emprendimiento.',
        ],
        'HACER': [
            'Registra las transacciones del período con su documentación de respaldo.',
            'Elabora los estados financieros aplicando la normativa vigente.',
        ],
        'DECIDIR': [
            'Decide cómo organizar y presentar la información contable de una iniciativa, asumiendo la responsabilidad de que sea veraz y verificable.',
        ],
    },
}

RECURSOS = {
    'Gastronomía': [
        'Utensilios de cocina: cuchillos, tablas, bowls y balanza',
        'Equipos del taller: cocina industrial, horno y refrigerador',
        'Insumos de temporada del mercado local',
        'Fichas técnicas y recetas estándar del módulo',
        'Indumentaria e higiene: mandil, gorro y guantes',
        'Planillas de costos, mermas y precio de venta',
    ],
    'Mecánica Automotriz': [
        'Juego de herramientas de mano y llaves de torque',
        'Instrumentos de medición: calibrador, micrómetro y multímetro',
        'Vehículo o maqueta didáctica del sistema en estudio',
        'Manual de taller del fabricante',
        'Elementos de protección personal y extintor',
        'Recipientes para la disposición de aceites y residuos',
    ],
    'Contaduría General': [
        'Documentos mercantiles: facturas, recibos y notas de remisión',
        'Libros contables: diario, mayor e inventarios',
        'Plan y manual de cuentas',
        'Calculadora y planillas de cálculo',
        'Normativa tributaria vigente',
        'Formularios de declaración impositiva',
    ],
}


def lit(v):
    s = (v or '').strip()
    return 'NULL' if not s else "'" + s.replace("'", "''") + "'"


def comprobar():
    """La Valoracion tiene que preguntar al estudiante que aprendio.

    `validarCoherenciaArea` lo marca como ERROR, no como aviso. Se comprueba al
    generar para no cargar algo que saldra en rojo, como paso con BTH.
    """
    patron = re.compile(r'\(\s*valoraci[oó]n\s*\)|qu[eé]\s+aprend[ií]', re.I)
    malas = [
        (c, t) for c, m in MOMENTOS.items() for t in m['Valoración'] if not patron.search(t)
    ]
    if malas:
        for c, t in malas:
            print(f'  {c}: {t[:70]}...', file=sys.stderr)
        raise SystemExit(f'{len(malas)} valoraciones no preguntan que se aprendio.')


def bloque(tabla, columnas, vals, clave):
    cols = ', '.join(columnas)
    sel = ', '.join('v.' + c for c in columnas)
    cond = ' AND '.join(f't.{c} = v.{c}' for c in clave)
    return (
        f'INSERT INTO public.{tabla} ({cols})\n'
        f'SELECT {sel}\nFROM (VALUES\n' + ',\n'.join(vals) + f'\n) AS v({cols})\n'
        f'WHERE NOT EXISTS (\n  SELECT 1 FROM public.{tabla} t\n   WHERE {cond}\n);'
    )


def main():
    comprobar()
    salida = sys.argv[1]
    bloques = []

    vals = [
        f'  ({lit("CEA")}, {lit(c)}, {lit(tipo)}, {lit(t)}, {lit(NOTA)})'
        for c, m in MOMENTOS.items()
        for tipo, textos in m.items()
        for t in textos
    ]
    bloques.append(
        bloque('cat_momentos_formativos', ['nivel', 'area', 'momento', 'texto', 'notas'], vals,
               ['nivel', 'area', 'texto'])
    )

    vals = [
        f'  ({lit("CEA")}, {lit(c)}, {lit(dim)}, {lit(t)}, {lit(NOTA)})'
        for c, dims in CRITERIOS.items()
        for dim, textos in dims.items()
        for t in textos
    ]
    bloques.append(
        bloque('cat_criterios_evaluacion', ['nivel', 'area', 'dimension', 'texto', 'notas'], vals,
               ['nivel', 'area', 'texto'])
    )

    vals = [
        f'  ({lit("CEA")}, {lit(c)}, {lit("material")}, {lit(t)}, {lit(NOTA)})'
        for c, materiales in RECURSOS.items()
        for t in materiales
    ]
    bloques.append(
        bloque('cat_recursos_didacticos', ['nivel', 'area', 'tipo', 'titulo', 'notas'], vals,
               ['nivel', 'area', 'titulo'])
    )

    cabecera = (
        '-- CEA tecnico · desarrollo pedagogico de las tres carreras.\n'
        '--\n'
        '-- Los Planes y Programas Tecnicos EPJA dan los MODULOS de 100 horas, no como\n'
        '-- se trabajan en el aula. Generado por cea_desarrollo.py, donde el texto esta\n'
        '-- a la vista; `notas` lo marca como redaccion de la aplicacion.\n'
        '--\n'
        '-- La evaluacion lleva DECIDIR, que en el PDC de Educacion Regular no lleva\n'
        '-- criterio (Art. 31.4) pero en EPJA tiene 10 puntos propios (RM 0183/2024,\n'
        '-- art. 13). Y la practica arranca de lo que la persona adulta YA sabe y hace,\n'
        '-- que es lo que distingue la andragogia.\n'
        '--\n'
        '-- Idempotente: WHERE NOT EXISTS.\n'
    )
    io.open(salida, 'w', encoding='utf-8', newline='\n').write(
        cabecera + '\n' + '\n\n'.join(bloques) + '\n'
    )
    print(f'{salida}: momentos, criterios y recursos de CEA tecnico')


if __name__ == '__main__':
    main()
