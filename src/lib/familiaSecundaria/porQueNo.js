/**
 * Por qué NO es esa respuesta, en los juegos de Secundaria (idea de Oppia:
 * cada respuesta equivocada tiene su propio mensaje).
 *
 * Antes, al equivocarse, el chico leía la misma pista eligiera lo que
 * eligiera. Pero en «¿cuánto le dan de cambio?» elegir Bs 24 (lo que costó,
 * sin restar) y elegir Bs 34 (contó 2 kilos en vez de 3) son errores
 * distintos, y cada uno se corrige de otra manera.
 *
 * En Primaria el error se reconoce solo, mirando la cuenta
 * (juegosFamilia/pistasError.js). Aquí no se puede: los problemas tienen
 * varios pasos y las lecturas son de comprensión. Por eso va escrito a mano,
 * una línea por cada opción equivocada.
 *
 * Reglas para escribir:
 *  - Habla del error que cometió, no da la respuesta (después del primer
 *    error puede intentar otra vez).
 *  - En las lecturas manda a mirar el texto: el objetivo es que vuelva a leer.
 *  - Corta, sin regañar.
 *
 * Clave: el id del problema, o `<lectura>.<número de pregunta>`. Dentro, el
 * texto EXACTO de la opción (una prueba revisa que coincidan con los datos).
 */
export const POR_QUE_NO = {
  // ── Pensamiento lógico-matemático (problemas.js) ───────────────────────────
  'n-arroz': {
    'Bs 24': 'Eso es lo que cuestan los 3 kilos. Falta ver cuánto le devuelven de los 50.',
    'Bs 34': 'Así sería si comprara 2 kilos. Mamá compró 3.',
    'Bs 16': 'Bs 16 cuestan 2 kilos, y además falta el cambio. Lee otra vez cuántos kilos compró.',
  },
  'n-pasaje': {
    'Bs 7,50': 'Contaste un solo pasaje por día. Vas y vuelves: son dos.',
    'Bs 10': '10 es la cantidad de pasajes, no lo que cuestan. Falta multiplicar por el precio.',
    'Bs 30': 'Contaste la ida y la vuelta dos veces. ¿Cuántos pasajes pagas en un día?',
  },
  'n-garrafa': {
    5: 'Compruébalo: 5 garrafas de 25 días alcanzan para 125 días, más de 100.',
    3: 'Compruébalo: 3 garrafas de 25 días alcanzan solo para 75 días.',
    25: '25 son los días que dura una garrafa. La pregunta es cuántas garrafas.',
  },
  'n-grupos': {
    6: 'Compruébalo: 6 grupos de 4 son 24 estudiantes, y en el curso hay 32.',
    28: 'Restaste 4. Aquí se reparten los 32 estudiantes en grupos de 4.',
    36: 'Sumaste 4. Aquí se reparten los 32 estudiantes en grupos de 4.',
  },
  'n-partido': {
    '16:75':
      'Una hora tiene 60 minutos: 75 minutos no existe en el reloj, pasa a la hora siguiente.',
    '17:45': 'Te pasaste. Suma primero 1 hora a las 15:30 y después los 45 minutos.',
    '16:15': '16:15 es solo 45 minutos después de las 15:30. Falta sumar la hora.',
  },
  'n-serie': {
    13: 'Sumaste 2. Mira cuánto aumenta de 2 a 5.',
    15: 'Sumaste 4. Mira cuánto aumenta de 2 a 5.',
    22: 'Duplicaste el 11. La serie no se duplica: mira cuánto aumenta cada vez.',
  },
  'n-saltenas': {
    'Bs 11': 'Contaste una sola salteña. Compraste 2.',
    'Bs 2': 'Contaste 2 refrescos. Compraste 1.',
    'Bs 8': 'Te olvidaste del refresco.',
  },
  'n-temperatura': {
    '11 °C': 'Restaste 3, pero −3 está bajo cero. Primero cuenta cuánto sube hasta llegar a 0.',
    '14 °C': 'Eso es lo que sube de 0 a 14. Falta lo que subió de −3 a 0.',
    '3 °C': 'Eso es solo de −3 a 0. Falta lo que subió de 0 hasta el mediodía.',
  },
  'n-terreno': {
    '50 m²': 'Ése es el perímetro (la vuelta al terreno). El área es lo de adentro.',
    '25 m²': 'Sumaste los dos lados. Para el área se multiplican.',
    '1.500 m²': 'Te sobra un cero. Multiplica otra vez 10 por 15.',
  },
  'n-bus': {
    '180 km': 'Eso es lo que recorre en 3 horas. Falta la media hora.',
    '240 km': 'Eso es lo que recorre en 4 horas. Son 3 horas y media.',
    '63 km': 'Sumaste 60 y 3. Cada hora avanza 60 km: se multiplica.',
  },
  'p-subida': {
    '20%': 'Calculaste sobre 10. El porcentaje se mide sobre el precio de antes, Bs 8.',
    '2%': 'Subió 2 bolivianos, pero eso no es 2 %. ¿Qué parte de 8 son 2?',
    '80%': 'Ésa es la relación entre 8 y 10. Busca qué parte de 8 es lo que subió.',
  },
  'p-descuento': {
    'Bs 65': 'Quitaste 15 bolivianos, pero el descuento es el 15 % de 80, no Bs 15.',
    'Bs 12': 'Bs 12 es el descuento. La pregunta es cuánto pagas.',
    'Bs 72': 'Así sería con 10 % de descuento. Falta el otro 5 %.',
  },
  'p-quinua': {
    8: '8 tazas alcanzarían para 16 personas. Busca cuánto usa una persona.',
    4: '4 tazas alcanzan para 8 personas, y son 10.',
    20: 'Multiplicaste 2 tazas por 10 personas, pero esas 2 tazas son para 4 personas, no para una.',
  },
  'p-fraccion': {
    15: '15 es la mitad del curso. 2/5 es un poco menos que la mitad.',
    10: '10 es un tercio del curso. Divide en 5 partes y toma 2.',
    6: '6 es solo 1/5 del curso. Son 2 de esas partes.',
  },
  'p-pense': {
    12: 'Compruébalo: 12 × 3 + 7 da 43, no 31. Haz los pasos al revés: primero quita el 7.',
    6: 'Compruébalo: 6 × 3 + 7 da 25, no 31.',
    10: 'Compruébalo: 10 × 3 + 7 da 37, no 31. Primero quita el 7 y después divide.',
  },
  'p-promedio': {
    72: 'Compruébalo: 72 × 3 da 216, y tus tres notas suman 210.',
    68: 'Compruébalo: 68 × 3 da 204, y tus tres notas suman 210.',
    210: 'Ésa es la suma de las tres notas. Falta dividir entre 3.',
  },
  'p-mapa': {
    '12 km': 'Sumaste 7 y 5. Cada centímetro vale 5 km: se multiplica.',
    '75 km': 'Pusiste el 7 y el 5 juntos. Cada centímetro vale 5 km: son 7 veces 5.',
    '7 km': 'Ésos son los centímetros del mapa. En la realidad cada uno vale 5 km.',
  },
  'p-cuotas': {
    'Bs 120': 'Compruébalo: 6 cuotas de 120 dan 720, no 1.200.',
    'Bs 600': 'Así serían 2 cuotas. Son 6.',
    'Bs 2.000': 'Una cuota no puede costar más que el celular entero. Se divide entre 6.',
  },
  'p-bici': {
    '1 hora y 50 minutos':
      '1,5 horas no es 1 hora y 50 minutos. ¿Cuántos minutos tiene media hora?',
    '2 horas': 'En 2 horas haría 36 km, y son solo 27.',
    '1 hora y 9 minutos':
      'Restaste 27 − 18 y lo pusiste como minutos. Busca cuántas veces entra 18 en 27.',
  },
  'p-luz': {
    'Bs 150': 'Ésos son los kWh, no los bolivianos. Cada kWh cuesta menos de 1 boliviano.',
    'Bs 80': 'Así serían 100 kWh. La casa gastó 150.',
    'Bs 187,50':
      'Dividiste. Cada kWh cuesta 0,80, así que se multiplica: el total tiene que ser menos de 150.',
  },
  'l-planes': {
    '10 GB':
      '10 GB es lo que trae el plan A. La pregunta es desde cuándo el B sale más caro: prueba el B con pocos GB.',
    '6 GB': 'Con 6 GB el plan B cuesta 30 + 18 = 48, todavía menos que 50.',
    '20 GB': 'Con 20 GB el A ya es más barato, pero lo es desde antes. Prueba con menos GB.',
  },
  'l-prestamo': {
    'Bs 40': 'Ése es el interés de un solo mes. Son 6.',
    'Bs 120': 'Calculaste 1 % por mes. Es 2 %.',
    'Bs 2.240': 'Ése es el préstamo más el interés. La pregunta pide solo el interés.',
  },
  'l-kermes': {
    15: 'Compruébalo: con 15 api el dinero no llega a 145. Cada api cuesta más que un buñuelo.',
    20: 'Mitad y mitad daría 80 + 60 = 140, no 145.',
    35: 'Compruébalo: 35 api y 5 buñuelos dan 140 + 15 = 155, más de 145.',
  },
  'l-fichas': {
    '1/3': 'Hay 3 colores, pero no la misma cantidad de fichas de cada uno. Cuenta las fichas.',
    '5/8': 'Contaste solo las rojas y las azules. También están las 2 verdes.',
    '1/5': 'Ésa sería la probabilidad de sacar una verde. Cuenta las azules.',
  },
  'l-oferta': {
    'Bs 100':
      'Eso dice la tienda. Pero el 50 % de rebaja se calcula sobre el precio ya subido, no sobre 100.',
    'Bs 50': 'Le quitaste la mitad a 100. Antes, el precio subió.',
    'Bs 125': 'Bajar 50 % es quitar la mitad del precio subido, no solo un poco.',
  },
  'l-bacterias': {
    800: 'Ésas son las de las 11:00. Falta una hora.',
    500: 'Sumaste 100 cada hora. Se duplican: cada hora hay el doble que la anterior.',
    400: 'Multiplicaste 100 por 4 horas. Se duplican cada hora: 200, después el doble de 200…',
  },
  'l-escalera': {
    '2 m': 'Restaste 5 − 3. En un triángulo rectángulo se restan los cuadrados, no los lados.',
    '8 m':
      'Sumaste. La escalera es el lado más largo del triángulo: la altura tiene que ser menos de 5 m.',
    '5 m': '5 m es el largo de la escalera. Como está inclinada, llega más abajo.',
  },
  'l-tanque': {
    '200 litros': 'Te falta un cero: 1 m³ son 1.000 litros.',
    '20 litros': 'Te faltan ceros: 1 m³ son 1.000 litros.',
    '4 litros': 'Sumaste las medidas. El volumen se multiplica, y cada m³ son 1.000 litros.',
  },
  'l-obreros': {
    '5 días': 'Con más albañiles el muro sale más rápido, no más lento.',
    '6 días':
      'Con más albañiles se tarda menos, no más. Cuenta primero los días de trabajo de los 6.',
    '2 días': 'Compruébalo: 8 albañiles en 2 días hacen 16 días de trabajo, y el muro pide 24.',
  },
  'l-mediana': {
    68: 'Ése es el promedio. La mediana es la nota que queda al medio cuando se ordenan.',
    70: 'Con 5 notas ordenadas, la del medio es la tercera. Cuéntalas otra vez.',
    100: 'Ésa es la más alta. La mediana está al medio.',
  },

  // ── Lectura (lecturas.js) ──────────────────────────────────────────────────
  'n-teleferico.0': {
    2004: 'Mira bien el número en la primera oración.',
    2019: 'Mira bien el número en la primera oración.',
    'No lo dice': 'Sí lo dice. Está al principio del texto.',
  },
  'n-teleferico.1': {
    'Cabinas del teleférico': 'Las trancaderas hacen tardar al minibús, no al teleférico.',
    'Paradas de minibús':
      'Las paradas no hacen que un viaje dure una hora. ¿Qué lo hace tan lento?',
    'Días de lluvia': 'El texto no habla de lluvia. Piensa qué pasa en las calles.',
  },
  'n-teleferico.2': {
    'Que se ve el Illimani':
      'Es cierto, pero es un detalle del final. ¿Qué razón aparece justo antes de «Por eso»?',
    'Que tiene colores': 'Los colores son los nombres de las líneas, no una razón para usarlo.',
    'Que es nuevo': 'El texto no dice que lo usen por ser nuevo. Busca «Por eso».',
  },
  'n-quinua.0': {
    'La Paz y Beni': 'Esos departamentos no aparecen en el texto. Busca «sobre todo».',
    'Santa Cruz y Tarija': 'Esos departamentos no aparecen en el texto. Busca «sobre todo».',
    'Cochabamba y Pando': 'Esos departamentos no aparecen en el texto. Busca «sobre todo».',
  },
  'n-quinua.1': {
    'Porque tiene hierro':
      'El hierro la hace nutritiva, pero no la ayuda a crecer. Busca qué aguanta.',
    'Porque se exporta': 'Venderla afuera no la hace crecer. Busca la frase «por eso crece».',
    'Porque se vende en las ciudades':
      'Venderla no la hace crecer. Busca la frase «por eso crece».',
  },
  'n-quinua.2': {
    'Ahora ya no se cultiva en el altiplano':
      'El texto no dice eso. En la última oración compara «antes» y «hoy».',
    'Ahora aguanta más el frío':
      'Eso no cambió: siempre aguantó el frío. El cambio está en la última oración.',
    'Antes tenía más proteínas': 'El texto no compara proteínas. El cambio está en dónde se come.',
  },
  'n-puesto.0': {
    'De veinte': 'Vuelve a la oración de la señora: el billete está escrito con letras.',
    'De cien': 'Vuelve a la oración de la señora: el billete está escrito con letras.',
    'De diez': 'Vuelve a la oración de la señora: el billete está escrito con letras.',
  },
  'n-puesto.1': {
    'Porque no sabía contar':
      'La abuela le pide las cuentas justamente porque es bueno. ¿Para qué contaría dos veces?',
    'Porque la señora se lo pidió': 'El texto no dice que la señora pidiera nada.',
    'Porque se había caído': 'En el texto no se cae nada. ¿Para qué alguien revisa dos veces?',
  },
  'n-puesto.2': {
    'Que la abuela está enojada': 'La abuela le regala una mandarina: no suena enojada.',
    'Que la feria es peligrosa': 'La frase habla de Mateo y las cuentas, no de la feria.',
    'Que Mateo se quedó con dinero':
      'Es al revés: «no se me escapa» quiere decir que no se pierde nada.',
  },
  'n-aviso.0': {
    Botellas: 'Las botellas se juntan, pero no es lo que traen 5.° y 6.°. Busca «además».',
    Basureros: 'Los basureros se comprarán después, con lo que se gane.',
    'Uniforme de educación física': 'El aviso no habla del uniforme. Busca «además».',
  },
  'n-aviso.1': {
    'Para tirarlas en la cancha': 'Es una campaña de limpieza: no van a tirar nada.',
    'Para llevarlas a casa': 'El aviso dice a quién se las darán. Búscalo.',
    'Para jugar en el patio':
      'El aviso dice a quién se las darán y para qué servirá lo que se gane.',
  },
  'n-aviso.2': {
    'La campaña se suspende para siempre': 'No se suspende. Lee la última oración.',
    'Se limpia igual bajo la lluvia': 'La última oración dice qué pasa si llueve.',
    'Solo van 5.° y 6.°': 'La lluvia no cambia qué cursos van. Lee la última oración.',
  },
  'n-chocolate.0': {
    'En invierno': 'El texto nombra otra época. Busca cuándo maduran los frutos.',
    'Cada domingo': 'El texto no habla de días de la semana. Busca cuándo maduran los frutos.',
    'En las vacaciones': 'El texto no habla de vacaciones. Busca cuándo maduran los frutos.',
  },
  'n-chocolate.1': {
    'Que es muy caro': 'El texto explica la palabra justo después de los dos puntos.',
    'Que es de color amarillo':
      'Amarillos se ponen los frutos al madurar. «Silvestre» se explica después de los dos puntos.',
    'Que viene de otro país':
      'Crece en los bosques del Beni. Lee lo que va después de los dos puntos.',
  },
  'n-chocolate.2': {
    'Secar las mazorcas, plantarlas y venderlas':
      'Nadie lo planta: es silvestre. Sigue la oración que empieza con «Abren».',
    'Fermentar los árboles y abrir las semillas':
      'Lo que se fermenta son las semillas. Sigue la oración que empieza con «Abren».',
    'Vender las semillas y después recolectarlas':
      'No se puede vender antes de recolectar. Sigue el orden del texto.',
  },
  'p-litio.0': {
    'Para hacer sal de cocina':
      'El salar tiene sal, pero el texto dice otro uso del litio en la segunda oración.',
    'Para regar los cultivos': 'El riego no aparece. Lee la segunda oración.',
    'Para construir piscinas': 'Las piscinas sirven para sacarlo, no son para lo que se usa.',
  },
  'p-litio.1': {
    'Porque el litio contamina el aire':
      'El texto no habla del aire. Busca lo que dice de la lluvia.',
    'Porque no quieren trabajo':
      'Al contrario: algunas lo apoyan porque trae trabajo. La preocupación es otra.',
    'Porque el salar se va a mover':
      'El texto no dice eso. Busca qué pasa con la lluvia en esa región.',
  },
  'p-litio.2': {
    'El litio solo trae problemas':
      'El autor dice «las dos cosas pueden ser ciertas»: no habla solo de problemas.',
    'El agua no importa si hay trabajo': 'El autor dice que también hay que cuidar el agua.',
    'No se debe hablar del litio': 'Todo el texto habla del litio; el autor no pide callar.',
  },
  'p-celular.0': {
    'Que se prohíba el celular': 'Es lo contrario de lo que defiende el autor.',
    'Que se compren más libros':
      'Los libros aparecen como ejemplo, no como propuesta. Lee la última oración.',
    'Que se juegue en clase':
      'Los juegos aparecen como problema, no como propuesta. Lee la última oración.',
  },
  'p-celular.1': {
    'Para decir que está de acuerdo con prohibirlo':
      'Después de «Es cierto que…» viene un «pero». Mira lo que dice después.',
    'Para acusar a sus compañeros':
      'No acusa: explica por qué pasa. Lee lo que viene después del «pero».',
    'Para cambiar de tema':
      'Sigue hablando del celular en clase. ¿Para qué un autor nombra lo que piensan los que no están de acuerdo?',
  },
  'p-celular.2': {
    'El libro es mejor que el celular':
      'El autor dice que con el celular se busca lo que el libro no tiene.',
    'Los estudiantes de 4.° son responsables':
      'El autor nombra su curso para presentarse; no es lo que defiende.',
    'Las redes sociales son peligrosas':
      'Las redes aparecen como una objeción. La tesis está en la primera oración.',
  },
  'p-granpoder.0': {
    'Fiesta más grande del mundo': 'El texto no dice eso. Busca a la UNESCO en la primera oración.',
    'Premio a la mejor música':
      'El texto no habla de premios de música. Busca a la UNESCO en la primera oración.',
    'Día nacional de la danza':
      'El texto no habla de un día nacional. Busca a la UNESCO en la primera oración.',
  },
  'p-granpoder.1': {
    'Porque ellos no bailan':
      'Es cierto que no bailan, pero el texto los nombra por lo que hacen. ¿Qué hacen para la fiesta?',
    'Para criticar la fiesta':
      'Las críticas vienen después, con los vecinos. Aquí habla de quiénes trabajan.',
    'Porque son los organizadores':
      'El texto no dice que organicen. Dice que trabajan para la fiesta.',
  },
  'p-granpoder.2': {
    'Sí: dice que es solo un problema': 'También dice que para algunos vecinos es un orgullo.',
    'Sí: dice que todos los vecinos están felices':
      'También nombra a vecinos molestos por el ruido.',
    'No da ninguna opinión': 'Sí aparecen opiniones de vecinos. Busca «para algunos… para otros».',
  },
  'p-reclamo.0': {
    'Desde ayer': 'Busca «desde hace» en la carta.',
    'Desde hace un año': 'Fíjate bien en el tiempo que dice después de «desde hace».',
    'Desde la última reunión': 'La carta no nombra ninguna reunión pasada. Busca «desde hace».',
  },
  'p-reclamo.1': {
    'Para decir que tiene teléfono':
      'Lo que importa no es el teléfono. Mira qué pasó después de las tres llamadas.',
    'Para quejarse de sus hijos': 'Sus hijos son la razón de su miedo, no de su queja.',
    'Para pedir un número nuevo':
      'No pide ningún número. Mira qué pasó después de las tres llamadas.',
  },
  'p-reclamo.2': {
    'Usa muchas palabras difíciles':
      'La carta usa palabras sencillas. Fíjate qué cuenta y qué pide.',
    'Insulta a la junta para que reaccione': 'La carta no insulta: es respetuosa y agradece.',
    'Es muy larga': 'Es corta. Fíjate qué cuenta y qué pide.',
  },
  'p-chaco.0': {
    'Un río del Chaco':
      'El atajado lo construyen las familias. Busca la explicación después de «atajados».',
    'Un tipo de cultivo': 'Los cultivos reciben el agua del atajado. ¿Qué es el atajado?',
    'Una casa para los animales':
      'Los animales toman el agua. Busca la explicación después de «atajados».',
  },
  'p-chaco.1': {
    'Porque llueve todo el año': 'Al revés. Lee la primera oración.',
    'Porque son bonitos': 'El texto no habla de que sean bonitos. Busca «Por eso».',
    'Porque el plástico es barato': 'El texto no habla del precio. Busca «Por eso».',
  },
  'p-chaco.2': {
    'Que los atajados no sirven':
      'El texto dice que uno bien hecho salva una cosecha. La advertencia es sobre otra cosa.',
    'Que hay que hacer atajados en la ciudad': 'La ciudad no aparece. Lee la última oración.',
    'Que el agua de lluvia es peligrosa':
      'El agua se ensucia si no se cuida, pero no es peligrosa. Lee la última oración.',
  },
  'l-energizante.0': {
    'Tomar TURBO MAX': 'Eso dice el texto A, la publicidad. La pregunta es por el texto B.',
    'Tomar más azúcar': 'El texto B dice que el azúcar es parte del problema.',
    'Estudiar toda la noche': 'El texto B habla de dormir ocho horas.',
  },
  'l-energizante.1': {
    'Cuidar la salud': 'Eso busca el texto B. ¿Quién escribe el A y qué gana con él?',
    'Informar sobre la cafeína': 'El texto A ni nombra la cafeína.',
    'Enseñar a estudiar': 'El texto A no da consejos de estudio. ¿Qué tipo de texto es?',
  },
  'l-energizante.2': {
    'Sí: si muchos lo toman, funciona':
      'Mucha gente puede hacer algo que no le sirve. ¿Eso prueba que funciona?',
    'Sí: porque lo dice la publicidad': 'La publicidad quiere vender: no es una fuente neutral.',
    'No: porque los estudiantes no saben leer':
      'El «no» está bien, pero la razón no. ¿Qué tiene de débil «miles ya lo toman»?',
  },
  'l-encuesta.0': {
    90: '90 es el porcentaje, no las personas.',
    18: '18 son los que dijeron que sí. ¿Cuántos respondieron en total?',
    Miles: 'El texto da el número exacto. Búscalo.',
  },
  'l-encuesta.1': {
    'Porque así la encuesta es más seria':
      'Pregúntate qué gana la página si la gente prefiere lo virtual.',
    'Porque los cursos son baratos':
      'El precio no aparece. ¿Qué gana la página si la gente prefiere lo virtual?',
    'No tiene importancia': 'Sí importa. Pregúntate qué gana la página con ese resultado.',
  },
  'l-encuesta.2': {
    'Sí: 18 de 20 es el 90%':
      'La cuenta está bien, pero ¿esas 20 personas son todos los estudiantes de Bolivia?',
    'Sí: lo publicó una página': 'Que algo se publique no lo vuelve cierto.',
    'No: porque 18 de 20 no es el 90%':
      'La cuenta sí da 90 %. El problema está en quiénes respondieron.',
  },
  'l-incendios.0': {
    'Un tipo de árbol de la Chiquitanía':
      'La Chiquitanía es donde fueron los incendios. El chaqueo se explica después de los dos puntos.',
    'Apagar incendios con agua': 'Al revés: el chaqueo empieza con fuego.',
    'Una máquina para sembrar':
      'El productor dice que NO tiene maquinaria, y por eso hace chaqueo.',
  },
  'l-incendios.1': {
    'Le gusta el humo': 'El productor no dice eso. Lee sus palabras entre comillas.',
    'Quiere destruir el bosque': 'No dice que quiera eso. Lee sus palabras entre comillas.',
    'Se lo pide la bióloga': 'La bióloga está en contra del fuego.',
  },
  'l-incendios.2': {
    'Le da la razón solo al productor': 'El autor dice «ambos». Lee la última oración.',
    'Le da la razón solo a la bióloga': 'El autor dice «ambos». Lee la última oración.',
    'Dice que ninguna importa': 'Dice que las dos describen un problema real.',
  },
  'l-pasaje.0': {
    '1 boliviano': 'Lee el final de la fuente 1: dice cuánto piden.',
    '3 bolivianos': 'El 3 son los años, no lo que piden. Lee el final de la fuente 1.',
    Nada: 'Los choferes sí piden una subida. Lee el final de la fuente 1.',
  },
  'l-pasaje.1': {
    'Si bajan las llantas': 'Las llantas las nombran los choferes, no ella.',
    'Nunca, de ninguna forma': 'Ella dice «Si sube el pasaje, que…»: pone una condición.',
    'Si suben también el pan': 'El pan es para comparar gastos, no es una condición.',
  },
  'l-pasaje.2': {
    'Los choferes mienten sobre sus costos':
      'Ninguna fuente dice que mientan. La mejor conclusión toma en serio a las dos.',
    'Las familias deben caminar más': 'Ninguna fuente propone eso.',
    'El pasaje estudiantil debe eliminarse':
      'La presidenta pide que se respete, no que se elimine.',
  },
  'l-ciencia.0': {
    'Un tipo de mate':
      'El mate se toma PARA el sorojchi. Lee lo que dice el texto justo después de la palabra.',
    'Un barrio de La Paz': 'Lee lo que dice el texto justo después de «sorojchi».',
    'Un viajero': 'Lee lo que dice el texto justo después de «sorojchi».',
  },
  'l-ciencia.1': {
    'Porque escribió en internet':
      'Dónde lo escribió no cambia nada. Lee la oración que empieza con «Sin embargo».',
    'Porque el mate de coca es caro':
      'El precio no aparece. Lee la oración que empieza con «Sin embargo».',
    'Porque no vive en La Paz': 'Eso no cambia nada. Lee la oración que empieza con «Sin embargo».',
  },
  'l-ciencia.2': {
    'Preguntarle a un solo viajero': 'Eso ya pasó con el visitante, y no prueba nada.',
    'Tomar más mate': 'Tomar más no dice si funciona. Lee la última oración.',
    'Leer más comentarios en internet':
      'Los comentarios son como el del visitante. Lee la última oración.',
  },
}
