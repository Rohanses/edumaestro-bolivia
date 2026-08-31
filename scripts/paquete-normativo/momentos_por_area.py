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
    'computo': ['Sistemas Informáticos', 'Robótica', 'Electrónica', 'Electricidad Industrial',
                'Tecnología de la Información Digital'],
    'obra': ['Construcción Civil'],
    'textil': ['Textiles y Confecciones', 'Tejidos y Telares', 'Textil y Confección'],
    'contable': ['Contaduría General', 'Administración de Empresas', 'Mercadotecnia',
                 'Secretariado Ejecutivo'],
    'humanistica': ['Comunicación y Lenguajes', 'Matemática', 'Ciencias Naturales',
                    'Ciencias Sociales'],
    # ── Familias que trajeron las 23 carreras nuevas ────────────────────────
    # Ninguna de las ocho anteriores les servía: un viñedo no es un taller, y un
    # ensayo de danza no es un aula de cómputo.
    'campo': ['Agropecuaria', 'Agroecología', 'Veterinaria y Zootecnia',
              'Viticultura y Enología', 'Gestión Ambiental', 'Fruticultura'],
    'escenica': ['Teatro', 'Danza Folklórica', 'Canto', 'Instrumento Musical: Cuerda',
                 'Instrumento Musical: Percusión', 'Instrumento Musical: Viento'],
    'arte': ['Arte y Artesanía', 'Cerámica y Alfarería'],
    'medios': ['Diseño Gráfico', 'Comunicación'],
    'salud': ['Salud y Primeros Auxilios'],
    # Propias de EPJA: ninguna de las anteriores les sirve.
    'infancia': ['Parvularia'],
    'ancestral': ['Medicina Tradicional'],
    'deporte': ['Entrenador de Prácticas Deportivas'],
    'servicio': ['Turismo y Hotelería', 'Belleza Integral', 'Turismo'],
    'lengua': ['Traductor e Intérprete de Lengua Extranjera: Inglés'],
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
    'campo': {
        'Práctica': [
            'Salimos a la parcela, al establo o al vivero y trabajamos el contenido de la semana sobre lo vivo: observamos, medimos y anotamos en la libreta de campo lo que encontramos.',
            'Recorremos una unidad productiva de la comunidad y levantamos un diagnóstico de lo que allí se hace, con la guía de observación que preparamos antes.',
            'Repetimos la labor central del contenido —siembra, manejo, sanidad o cosecha— cuidando el momento oportuno y registrando la fecha y las condiciones del día.',
        ],
        'Teoría': [
            'Estudiamos el fundamento de lo observado: el ciclo, los factores que intervienen y qué dice la técnica sobre el momento y la forma de intervenir.',
            'Contrastamos la recomendación técnica con el saber de las familias productoras de nuestra zona y anotamos en qué coinciden y en qué no.',
            'Analizamos qué problemas son más frecuentes en {area} en nuestra región y qué señales permiten anticiparlos.',
        ],
        'Valoración': [
            'Evaluamos qué aprendimos en la parcela, cómo lo aprendimos —qué nos mostró lo vivo que no decía el cuaderno— y para qué le sirve a la producción de nuestras familias.',
            'Evaluamos qué aprendimos del diagnóstico, cómo llegamos a él y para qué le sirve a la unidad productiva que nos abrió sus puertas.',
            'Evaluamos qué aprendimos sobre el cuidado del suelo, del agua y de los animales, cómo lo pusimos en práctica y para qué importa en el futuro de nuestra comunidad.',
        ],
        'Producción': [
            'Entregamos la libreta de campo del trimestre con los registros fechados y la conclusión de lo observado.',
            'Elaboramos una ficha técnica de la labor trabajada, en lenguaje claro, para compartirla con las familias productoras.',
            'Presentamos al curso el resultado de nuestra parcela o de nuestro lote explicando las decisiones que tomamos y por qué.',
        ],
    },
    'escenica': {
        'Práctica': [
            'Calentamos cuerpo y voz, y trabajamos el contenido de la semana en el ensayo: repetimos el pasaje o la escena hasta sostenerlo, escuchándonos entre todos.',
            'Llevamos a la sala una pieza o una danza de nuestra región y la montamos por partes, atendiendo a lo que cada una cuenta.',
            'Ensayamos ante los compañeros y recibimos observaciones concretas sobre lo que se entiende y lo que todavía no llega.',
        ],
        'Teoría': [
            'Estudiamos de dónde viene lo que interpretamos: su origen, su contexto y qué dice de la gente que lo creó.',
            'Analizamos la estructura de la obra o de la pieza —sus partes, sus tiempos, sus matices— y qué exige cada una de nosotros.',
            'Revisamos el vocabulario propio de {area} y las nociones técnicas que necesitamos para hablar de nuestro trabajo con precisión.',
        ],
        'Valoración': [
            'Evaluamos qué aprendimos en el ensayo, cómo lo aprendimos —qué cambió cuando escuchamos al grupo— y para qué nos sirve al presentarnos ante nuestra comunidad.',
            'Evaluamos qué aprendimos de la pieza, cómo la fuimos entendiendo al repetirla y para qué sirve que estas expresiones sigan vivas.',
            'Evaluamos qué aprendimos sobre la disciplina del ensayo, cómo sostuvimos el compromiso con el grupo y para qué importa cuando se sube al escenario.',
        ],
        'Producción': [
            'Presentamos la pieza montada ante el curso o la comunidad, con la ficha de lo trabajado en el trimestre.',
            'Registramos en audio o video nuestra interpretación y la acompañamos de una nota sobre su origen y su sentido.',
            'Elaboramos el programa de mano de nuestra presentación, explicando qué se verá y de dónde viene.',
        ],
    },
    'arte': {
        'Práctica': [
            'Trabajamos con el material del contenido de la semana —arcilla, fibra, madera, pigmento— desde la preparación hasta el acabado, cuidando cada paso del proceso.',
            'Partimos de una pieza tradicional de nuestra región, la estudiamos con las manos y ensayamos nuestra propia versión.',
            'Repetimos la técnica hasta lograr el acabado que buscamos, comparando nuestra pieza con la del compañero y anotando qué cambió.',
        ],
        'Teoría': [
            'Estudiamos el material y la técnica: de dónde sale, cómo se comporta y por qué el oficio la resuelve de esa manera.',
            'Conversamos con quienes trabajan este oficio en nuestra zona y recogemos los saberes que no están en ningún manual.',
            'Analizamos qué distingue una pieza bien hecha en {area} y con qué criterios se la valora.',
        ],
        'Valoración': [
            'Evaluamos qué aprendimos con las manos esta semana, cómo lo aprendimos —qué nos enseñó el material cuando no salió— y para qué nos sirve en el oficio.',
            'Evaluamos qué aprendimos de los saberes de nuestros mayores, cómo los recogimos y para qué importa que no se pierdan.',
            'Evaluamos qué aprendimos sobre el acabado y el detalle, cómo mejoramos de una pieza a otra y para qué vale el trabajo bien hecho.',
        ],
        'Producción': [
            'Entregamos la pieza terminada con su ficha: material, técnica, tiempos y qué se buscó con ella.',
            'Montamos una pequeña muestra de lo producido en el trimestre, abierta a la comunidad.',
            'Elaboramos el costeo de nuestra pieza para saber qué representa venderla en la feria de nuestra zona.',
        ],
    },
    'medios': {
        'Práctica': [
            'Recibimos un encargo real —un afiche, una nota, una pieza para una organización de nuestra comunidad— y lo resolvemos aplicando el contenido de la semana.',
            'Analizamos piezas que circulan en nuestro medio, identificamos qué las hace funcionar y producimos una propia con esos recursos.',
            'Trabajamos frente al equipo el proceso completo, del boceto al archivo final, cuidando los formatos que exige la entrega.',
        ],
        'Teoría': [
            'Estudiamos los principios detrás de lo que hicimos: qué comunica cada decisión y por qué unas funcionan mejor que otras.',
            'Revisamos qué responsabilidad tenemos con lo que publicamos: la fuente, el derecho de autor y el efecto de lo que decimos.',
            'Analizamos casos de {area} en nuestro contexto y discutimos qué los hace claros, honestos o engañosos.',
        ],
        'Valoración': [
            'Evaluamos qué aprendimos en el encargo, cómo lo aprendimos —qué nos mostró la crítica del grupo— y para qué le sirve a quien va a recibir el mensaje.',
            'Evaluamos qué aprendimos al analizar lo que circula, cómo cambió nuestra mirada y para qué nos sirve como público, no sólo como productores.',
            'Evaluamos qué aprendimos sobre decir la verdad con imágenes y palabras, cómo lo cuidamos en nuestra pieza y para qué importa en nuestra comunidad.',
        ],
        'Producción': [
            'Entregamos la pieza terminada en el formato que pide el encargo, con la memoria de las decisiones que tomamos.',
            'Publicamos o exponemos lo producido y recogemos qué entendió realmente la gente que lo vio.',
            'Armamos nuestro portafolio del trimestre con las piezas y su proceso.',
        ],
    },
    'salud': {
        'Práctica': [
            'Practicamos el procedimiento de la semana sobre simulador o entre compañeros, siguiendo el protocolo paso a paso y con los tiempos que exige.',
            'Resolvemos un caso simulado del contexto —un accidente en la casa, en la chacra o en la vía— aplicando la valoración inicial y decidiendo qué hacer primero.',
            'Repetimos la maniobra hasta ejecutarla con seguridad, verificando con la lista de chequeo que no se salte ningún paso.',
        ],
        'Teoría': [
            'Estudiamos el fundamento del procedimiento: qué le pasa al cuerpo, por qué ese orden y qué signos hay que vigilar.',
            'Revisamos hasta dónde llega nuestra responsabilidad y cuándo hay que derivar al servicio de salud.',
            'Analizamos qué emergencias son más frecuentes en nuestra comunidad y cómo prevenirlas.',
        ],
        'Valoración': [
            'Evaluamos qué aprendimos al practicar, cómo lo aprendimos —qué nos costó sostener con calma— y para qué sirve cuando delante hay una persona de verdad.',
            'Evaluamos qué aprendimos del caso simulado, cómo decidimos el orden de la atención y para qué importa esa decisión en los primeros minutos.',
            'Evaluamos qué aprendimos sobre el cuidado y el respeto a quien atendemos, cómo lo pusimos en práctica y para qué es parte del procedimiento y no un añadido.',
        ],
        'Producción': [
            'Entregamos la ficha del caso atendido: valoración, procedimiento aplicado y derivación.',
            'Elaboramos un material breve de prevención para nuestra comunidad sobre lo trabajado en el trimestre.',
            'Presentamos al curso una demostración del procedimiento explicando cada paso y su porqué.',
        ],
    },
    'servicio': {
        'Práctica': [
            'Atendemos una situación real o simulada de servicio aplicando el contenido de la semana, cuidando el trato, la presentación y los tiempos.',
            'Salimos a reconocer lo que ofrece nuestro entorno —un atractivo, un establecimiento, un servicio— y levantamos la información con la ficha que preparamos.',
            'Repetimos el procedimiento de atención hasta que salga con naturalidad, tomando nota de lo que el compañero observa desde el lugar del cliente.',
        ],
        'Teoría': [
            'Estudiamos el procedimiento y la norma que lo respalda: qué se espera de nosotros, qué derechos tiene quien recibe el servicio.',
            'Analizamos qué hace que una persona se sienta bien atendida y qué la incomoda, con ejemplos de nuestro propio medio.',
            'Revisamos lo que distingue a {area} en nuestra región y qué le da valor frente a otros lugares.',
        ],
        'Valoración': [
            'Evaluamos qué aprendimos al atender, cómo lo aprendimos —qué nos enseñó ponernos del otro lado— y para qué sirve cuando de nosotros depende cómo se lleva alguien nuestra tierra.',
            'Evaluamos qué aprendimos del recorrido, cómo miramos lo nuestro con otros ojos y para qué le sirve a quien vive de este rubro en nuestra zona.',
            'Evaluamos qué aprendimos sobre el respeto a la persona que atendemos, cómo lo sostuvimos y para qué importa en cada detalle del servicio.',
        ],
        'Producción': [
            'Entregamos la ficha del servicio o el registro del recorrido con nuestras observaciones y propuestas.',
            'Elaboramos una propuesta breve de mejora para un establecimiento o un atractivo de nuestra comunidad.',
            'Presentamos al curso la simulación del servicio completo y recibimos la evaluación de los compañeros.',
        ],
    },
    'lengua': {
        'Práctica': [
            'Escuchamos, leemos y usamos la lengua del contenido de la semana en situaciones reales de comunicación, primero entre nosotros y luego ante el curso.',
            'Trabajamos con material auténtico —una nota, un audio, un texto de uso corriente— y lo llevamos a nuestra lengua cuidando el sentido, no sólo las palabras.',
            'Repetimos el intercambio oral hasta sostenerlo con fluidez, corrigiéndonos entre compañeros.',
        ],
        'Teoría': [
            'Estudiamos la estructura y el vocabulario del contenido: cómo se forma, cuándo se usa y en qué se diferencia de nuestra lengua.',
            'Analizamos qué se pierde y qué se gana al traducir, con ejemplos concretos de lo que trabajamos.',
            'Revisamos el registro adecuado a cada situación: no se habla igual con un amigo que en una entrevista de trabajo.',
        ],
        'Valoración': [
            'Evaluamos qué aprendimos esta semana, cómo lo aprendimos —qué nos ayudó a perder el miedo a hablar— y para qué nos sirve fuera del aula.',
            'Evaluamos qué aprendimos al traducir, cómo resolvimos lo que no tenía equivalente y para qué le sirve a quien necesita entender.',
            'Evaluamos qué aprendimos sobre nuestra propia lengua al compararla con otra, cómo nos cambió la mirada y para qué importa.',
        ],
        'Producción': [
            'Entregamos la traducción o la producción escrita del trimestre, con la revisión de un compañero.',
            'Grabamos una intervención oral —una presentación, una entrevista simulada— y la acompañamos de su transcripción.',
            'Armamos nuestro glosario del trimestre con los términos del rubro y su uso en contexto.',
        ],
    },
    'infancia': {
        'Práctica': [
            'Observamos a niñas y niños en su actividad —en el aula, en el juego, en la casa— con la guía del contenido de la semana, y registramos lo que vemos sin adelantar conclusiones.',
            'Preparamos y aplicamos una actividad para el grupo de edad que nos toca, cuidando el tiempo de atención y el material que ponemos a su alcance.',
            'Repetimos la actividad con otro grupo y anotamos qué cambió: qué funcionó, qué hubo que ajustar y por qué.',
        ],
        'Teoría': [
            'Estudiamos qué dice la teoría sobre lo que observamos: en qué etapa está el niño, qué se espera a esa edad y qué señala un retraso.',
            'Contrastamos lo aprendido con la crianza de nuestras familias y comunidades, y anotamos qué coincide y qué no.',
            'Revisamos los derechos de la niñez que amparan lo que hacemos en {area} y qué obligaciones nos crean.',
        ],
        'Valoración': [
            'Evaluamos qué aprendimos al observar, cómo lo aprendimos —qué nos mostró el niño que no decía el libro— y para qué sirve mirar con esa atención.',
            'Evaluamos qué aprendimos al conducir la actividad, cómo sostuvimos la paciencia y para qué le sirve al niño que confía en nosotros.',
            'Evaluamos qué aprendimos sobre el respeto a los tiempos de cada niño, cómo lo pusimos en práctica y para qué importa en sus primeros años.',
        ],
        'Producción': [
            'Entregamos el registro de observación del trimestre con lo visto y nuestra interpretación fundamentada.',
            'Elaboramos la planificación de una actividad completa, con objetivo, material, tiempos y forma de evaluarla.',
            'Preparamos un material didáctico propio con recursos de nuestro entorno y lo probamos con el grupo.',
        ],
    },
    'ancestral': {
        'Práctica': [
            'Trabajamos con las plantas y los preparados del contenido de la semana: los reconocemos, los recolectamos con respeto y los procesamos como enseña el oficio.',
            'Visitamos a médicos tradicionales o a personas mayores de nuestra comunidad y recogemos, con su permiso, lo que saben del tema de la semana.',
            'Repetimos la preparación cuidando la proporción, la limpieza y el momento adecuado, y registramos cada paso.',
        ],
        'Teoría': [
            'Estudiamos el fundamento de lo trabajado: qué contiene la planta, para qué se usa, en qué casos no debe usarse.',
            'Ponemos en diálogo el saber ancestral y el conocimiento académico sobre el mismo problema de salud, sin subordinar uno al otro.',
            'Revisamos qué protege la norma boliviana sobre {area} y sobre los saberes de las naciones y pueblos indígena originarios.',
        ],
        'Valoración': [
            'Evaluamos qué aprendimos esta semana, cómo lo aprendimos —qué nos enseñó quien lleva toda la vida haciéndolo— y para qué le sirve a la salud de nuestra comunidad.',
            'Evaluamos qué aprendimos sobre el uso responsable de las plantas, cómo cuidamos de dónde salen y para qué importa que no se agoten.',
            'Evaluamos qué aprendimos sobre el respeto a quien nos consulta, cómo lo sostuvimos y para qué es parte del tratamiento y no un añadido.',
        ],
        'Producción': [
            'Entregamos la ficha de las plantas o preparados trabajados: nombre en nuestra lengua y en castellano, uso, preparación y advertencias.',
            'Elaboramos un herbario o muestrario del trimestre con lo recolectado y su información.',
            'Presentamos a la comunidad lo aprendido, devolviendo el saber a quienes nos lo compartieron.',
        ],
    },
    'deporte': {
        'Práctica': [
            'Conducimos una sesión con el contenido de la semana: calentamiento, parte central y vuelta a la calma, cuidando la carga que damos a cada persona.',
            'Observamos a los deportistas en la ejecución del gesto técnico y anotamos qué corregir en cada uno, sin generalizar.',
            'Repetimos la sesión ajustando lo que no funcionó, y comparamos cómo respondió el grupo la segunda vez.',
        ],
        'Teoría': [
            'Estudiamos el fundamento de lo que entrenamos: qué sistema del cuerpo trabaja, cómo se progresa la carga y cuándo hay que parar.',
            'Analizamos el reglamento y los principios del juego limpio que rigen la disciplina.',
            'Revisamos las lesiones más frecuentes en {area} y cómo prevenirlas desde la planificación de la sesión.',
        ],
        'Valoración': [
            'Evaluamos qué aprendimos al conducir la sesión, cómo lo aprendimos —qué nos dijo la respuesta del grupo— y para qué sirve cuando entrenamos a gente de nuestra comunidad.',
            'Evaluamos qué aprendimos al corregir, cómo lo dijimos para que el deportista lo reciba y para qué importa la forma de decirlo.',
            'Evaluamos qué aprendimos sobre el cuidado del cuerpo ajeno, cómo dosificamos la carga y para qué importa no forzar.',
        ],
        'Producción': [
            'Entregamos la planificación de la sesión con objetivos, tareas, tiempos y criterios de progresión.',
            'Elaboramos la ficha de seguimiento de los deportistas del trimestre con sus avances.',
            'Organizamos una actividad deportiva abierta a la comunidad y evaluamos cómo salió.',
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
    'campo': {
        'SER': ['Asume el cuidado del suelo, del agua y de los seres vivos con los que trabaja',
                'Manifiesta constancia en el registro y en el seguimiento de la parcela o el lote'],
        'SABER': ['Explica el ciclo y los factores que intervienen en la producción trabajada',
                  'Interpreta las señales del cultivo, del suelo o del animal',
                  'Reconoce los problemas frecuentes de la zona y sus causas'],
        'HACER': ['Ejecuta la labor en el momento oportuno y con la técnica adecuada',
                  'Registra en la libreta de campo con fecha y condiciones',
                  'Entrega el resultado de su parcela o lote con su conclusión'],
    },
    'escenica': {
        'SER': ['Asume el compromiso con el grupo sosteniendo la disciplina del ensayo',
                'Manifiesta respeto por las expresiones culturales que interpreta'],
        'SABER': ['Explica el origen y el sentido de la pieza que interpreta',
                  'Interpreta la estructura de la obra y lo que exige cada parte',
                  'Reconoce el vocabulario técnico de la especialidad'],
        'HACER': ['Ejecuta el pasaje o la escena sosteniendo el trabajo de conjunto',
                  'Aplica las observaciones recibidas en el ensayo siguiente',
                  'Se presenta ante público con la preparación acordada'],
    },
    'arte': {
        'SER': ['Asume el cuidado del material y del espacio de trabajo',
                'Manifiesta aprecio por los saberes artesanales de su comunidad'],
        'SABER': ['Explica el comportamiento del material y el porqué de la técnica',
                  'Interpreta los criterios con que se valora una pieza bien hecha',
                  'Reconoce las expresiones propias de su región'],
        'HACER': ['Ejecuta el proceso completo, de la preparación al acabado',
                  'Mejora el acabado de una pieza a la siguiente',
                  'Entrega la pieza terminada con su ficha técnica'],
    },
    'medios': {
        'SER': ['Asume la responsabilidad por la veracidad de lo que publica',
                'Manifiesta apertura a la crítica sobre su propio trabajo'],
        'SABER': ['Explica qué comunica cada decisión de su pieza',
                  'Interpreta críticamente los mensajes que circulan en su medio',
                  'Reconoce las obligaciones de fuente y derecho de autor'],
        'HACER': ['Resuelve el encargo en el formato y el plazo pedidos',
                  'Aplica la crítica recibida en la versión siguiente',
                  'Entrega la pieza final con la memoria de sus decisiones'],
    },
    'salud': {
        'SER': ['Asume con serenidad y respeto la atención de la persona',
                'Manifiesta responsabilidad al reconocer el límite de su competencia'],
        'SABER': ['Explica el fundamento del procedimiento y los signos a vigilar',
                  'Interpreta la valoración inicial para decidir el orden de la atención',
                  'Reconoce cuándo corresponde derivar al servicio de salud'],
        'HACER': ['Ejecuta la maniobra siguiendo el protocolo y sus tiempos',
                  'Verifica con la lista de chequeo que no falte ningún paso',
                  'Registra la ficha del caso atendido'],
    },
    'servicio': {
        'SER': ['Asume el respeto y el buen trato con la persona que atiende',
                'Manifiesta cuidado por la presentación propia y del espacio'],
        'SABER': ['Explica el procedimiento de atención y la norma que lo respalda',
                  'Interpreta las necesidades y expectativas de quien recibe el servicio',
                  'Reconoce el valor de lo que su región ofrece'],
        'HACER': ['Ejecuta la atención completa cuidando el trato y los tiempos',
                  'Levanta información del entorno con la ficha correspondiente',
                  'Presenta una propuesta de mejora fundamentada'],
    },
    'lengua': {
        'SER': ['Asume con confianza el riesgo de expresarse en otra lengua',
                'Manifiesta respeto por su propia lengua y por la que aprende'],
        'SABER': ['Explica la estructura y el uso del contenido trabajado',
                  'Interpreta textos y audios auténticos conservando el sentido',
                  'Reconoce el registro que pide cada situación'],
        'HACER': ['Sostiene un intercambio oral con fluidez creciente',
                  'Traduce resolviendo lo que no tiene equivalente directo',
                  'Entrega su producción escrita revisada'],
    },
    'infancia': {
        'SER': ['Asume con paciencia y respeto el ritmo propio de cada niño',
                'Manifiesta responsabilidad en el cuidado de quienes están a su cargo'],
        'SABER': ['Explica la etapa de desarrollo en que se encuentra el niño',
                  'Interpreta lo observado sin adelantar conclusiones',
                  'Reconoce los derechos de la niñez que amparan su trabajo'],
        'HACER': ['Planifica y conduce la actividad con material y tiempos adecuados a la edad',
                  'Registra la observación de forma clara y fundamentada',
                  'Elabora material didáctico con recursos de su entorno'],
    },
    'ancestral': {
        'SER': ['Asume el respeto por los saberes de los médicos tradicionales y sus comunidades',
                'Manifiesta cuidado con la persona que le consulta y con lo que le comparte'],
        'SABER': ['Explica el uso, la preparación y las advertencias de lo que trabaja',
                  'Interpreta el saber ancestral y el académico sin subordinar uno al otro',
                  'Reconoce lo que la norma protege sobre los saberes de los pueblos'],
        'HACER': ['Recolecta y procesa cuidando la proporción, la limpieza y el momento',
                  'Registra en ficha lo trabajado, con su nombre en la lengua propia',
                  'Devuelve a la comunidad el saber que ella le compartió'],
    },
    'deporte': {
        'SER': ['Asume el cuidado del cuerpo de quienes entrena',
                'Manifiesta el juego limpio dentro y fuera de la competencia'],
        'SABER': ['Explica qué trabaja cada tarea y cómo se progresa la carga',
                  'Interpreta la respuesta del deportista para ajustar la sesión',
                  'Reconoce el reglamento y las lesiones frecuentes de la disciplina'],
        'HACER': ['Conduce la sesión completa dosificando el esfuerzo',
                  'Corrige el gesto técnico de forma individual y respetuosa',
                  'Entrega la planificación y el seguimiento de sus deportistas'],
    },
}



# ── Recursos por familia ─────────────────────────────────────────────────────
# `fetchMaterialesArea` EXCLUYE el tipo «texto» a propósito: la columna Recursos
# del PDC lista lo que se usa en la mano, no bibliografía. Por eso aquí no hay
# ningún 'texto'.
# Sólo para CEA: en EPJA la evaluación lleva las CUATRO dimensiones —DECIDIR
# tiene 10 puntos propios (RM 0183/2024, art. 13)—, mientras que en Educación
# Regular DECIDIR no lleva criterio en el PDC y va a la autoevaluación
# (Art. 31.4). Generarlo para BTH sería un error normativo, no un extra.
DECIDIR = {
    'taller': 'Decide qué intervención corresponde y la informa con honestidad, asumiendo lo que implica',
    'laboratorio': 'Decide a partir de los datos obtenidos y asume la responsabilidad de lo que informa',
    'cocina': 'Toma decisiones sobre insumos, porciones y precios pensando en la salud de quien come',
    'computo': 'Decide qué solución conviene al usuario y asume el cuidado de la información que maneja',
    'obra': 'Decide el procedimiento constructivo asumiendo la seguridad de quienes habitarán la obra',
    'textil': 'Decide materiales y acabados asumiendo el costo justo de su trabajo',
    'contable': 'Decide cómo organizar y presentar la información asumiendo su veracidad',
    'campo': 'Decide cuándo y cómo intervenir en el cultivo o el animal, asumiendo el cuidado de lo vivo',
    'escenica': 'Decide cómo interpretar asumiendo el compromiso con el grupo y con lo que representa',
    'arte': 'Decide materiales y acabados asumiendo el valor del oficio que hereda',
    'medios': 'Decide qué publica y cómo, asumiendo la responsabilidad de su efecto',
    'salud': 'Decide el orden de la atención y cuándo derivar, asumiendo el límite de su competencia',
    'servicio': 'Decide cómo resolver la situación del cliente asumiendo el buen nombre de su comunidad',
    'lengua': 'Decide el registro y la traducción adecuados asumiendo la fidelidad al sentido',
    'infancia': 'Decide la actividad adecuada a cada niño asumiendo la responsabilidad de su cuidado',
    'ancestral': 'Decide qué preparado corresponde y cuándo derivar, asumiendo el respeto por el saber recibido',
    'deporte': 'Decide la carga de cada sesión asumiendo el cuidado del cuerpo de quienes entrena',
    'humanistica': 'Decide cómo usar lo aprendido en su vida y en su trabajo, y asume esa decisión',
}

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
    'campo': [
        ('material', 'Herramienta de campo y equipo de protección'),
        ('material', 'Parcela, vivero o unidad pecuaria de la unidad educativa'),
        ('material', 'Libreta de campo del estudiante'),
        ('material', 'Insumos y material vegetal o animal de la zona'),
        ('digital', 'Guías técnicas de producción para la región'),
    ],
    'escenica': [
        ('material', 'Sala o espacio de ensayo con piso adecuado'),
        ('material', 'Instrumentos, vestuario o utilería según la especialidad'),
        ('material', 'Equipo de sonido para ensayo y registro'),
        ('digital', 'Repertorio y partituras o guiones de trabajo'),
        ('digital', 'Registros audiovisuales de referencia'),
    ],
    'arte': [
        ('material', 'Materia prima de la región: arcilla, fibra, madera o pigmento'),
        ('material', 'Herramienta del oficio y espacio de trabajo'),
        ('material', 'Horno, torno o telar según la especialidad'),
        ('material', 'Ficha técnica y de costeo de la pieza'),
        ('digital', 'Registro fotográfico de piezas tradicionales de la zona'),
    ],
    'medios': [
        ('material', 'Equipo de cómputo con el software de la especialidad'),
        ('material', 'Cámara o grabadora para producción propia'),
        ('digital', 'Banco de piezas del medio local para análisis'),
        ('digital', 'Guía de derechos de autor y uso de fuentes'),
        ('material', 'Portafolio del estudiante'),
    ],
    'salud': [
        ('material', 'Maniquí o simulador para práctica de procedimientos'),
        ('material', 'Botiquín completo e insumos de curación'),
        ('material', 'Equipo de protección personal y bioseguridad'),
        ('digital', 'Protocolos de atención vigentes'),
        ('material', 'Ficha de valoración y registro del caso'),
    ],
    'servicio': [
        ('material', 'Espacio acondicionado para práctica de atención'),
        ('material', 'Insumos y equipamiento propios del servicio'),
        ('digital', 'Normativa del rubro y guía de procedimientos'),
        ('material', 'Ficha de relevamiento del entorno'),
        ('digital', 'Inventario de atractivos y servicios de la región'),
    ],
    'lengua': [
        ('digital', 'Material auténtico: audios, notas y textos de uso corriente'),
        ('material', 'Equipo de audio para escucha y grabación'),
        ('digital', 'Diccionario bilingüe y de uso'),
        ('material', 'Glosario del estudiante'),
        ('digital', 'Registros de intervenciones orales del curso'),
    ],
    'infancia': [
        ('material', 'Aula o ambiente acondicionado para la primera infancia'),
        ('material', 'Material didáctico y de psicomotricidad'),
        ('material', 'Ficha de observación y registro del estudiante'),
        ('digital', 'Normativa de derechos de la niñez'),
        ('material', 'Recursos del entorno para elaborar material propio'),
    ],
    'ancestral': [
        ('material', 'Plantas medicinales de la región y material de herborización'),
        ('material', 'Utensilios para la preparación de productos naturales'),
        ('material', 'Ficha de registro y herbario del estudiante'),
        ('digital', 'Normativa sobre medicina tradicional y saberes de los pueblos'),
        ('material', 'Acompañamiento de médicos tradicionales de la comunidad'),
    ],
    'deporte': [
        ('material', 'Espacio deportivo e implementos de la disciplina'),
        ('material', 'Material de medición: cronómetro, conos, cinta'),
        ('material', 'Botiquín para atención inmediata'),
        ('digital', 'Reglamento vigente de la disciplina'),
        ('material', 'Ficha de planificación y seguimiento de deportistas'),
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
        # DECIDIR sólo en CEA: en EPJA tiene 10 puntos propios (RM 0183/2024,
        # art. 13) y en Educación Regular no lleva criterio en el PDC (Art. 31.4).
        if fila['nivel'] == 'CEA':
            criterios.append(
                f"  ({q(fila['nivel'])}, {q(fila['area'])}, 'DECIDIR', "
                f"{q(DECIDIR[fam])}, {q(NOTAS)})")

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
