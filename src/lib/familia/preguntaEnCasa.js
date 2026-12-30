/**
 * «Pregunta en casa» de la semana para familias de Secundaria (función 6 de
 * «¿Para qué me sirve?»). En el aula, cada clase abre con una pregunta reto y
 * cierra con «Y a mí, ¿para qué me sirve?»; en casa, una vez por semana, la
 * familia hace una pregunta de la vida diaria que se responde con lo del
 * colegio. Es para conversar en la cena o en el camino, no una tarea: no
 * lleva nota ni se manda al maestro.
 *
 * Está escrita para que la haga un papá o una mamá que no recuerda la materia:
 * la `pista` dice qué buscar en la respuesta, sin fórmulas.
 *
 * Una por semana del año, igual para todos los cursos (el tramo cambia el
 * ejemplo, no la pregunta), rotando entre áreas para que no se repita la misma
 * materia dos semanas seguidas.
 */

const P = (area, pregunta, pista) => ({ area, pregunta, pista })

export const PREGUNTAS_EN_CASA = [
  P(
    'Matemática',
    'Si el pan sube de 50 centavos a 60, ¿cuánto por ciento subió? ¿Y cuánto más gastamos al mes?',
    'Subió 10 centavos de 50: es el 20 %. Luego multiplicar por los panes del mes.',
  ),
  P(
    'Física',
    '¿Por qué en el minibús, cuando frena de golpe, nos vamos hacia adelante?',
    'Busca la palabra «inercia»: el cuerpo sigue moviéndose aunque el vehículo se detenga.',
  ),
  P(
    'Química',
    '¿Por qué el limón hace que la leche se corte?',
    'El limón es ácido y hace que las proteínas de la leche se junten.',
  ),
  P(
    'Biología-Geografía',
    '¿Por qué en el altiplano nos cansamos más al subir una cuesta que en los llanos?',
    'Arriba hay menos oxígeno en cada respiración; el cuerpo trabaja más.',
  ),
  P(
    'Ciencias Sociales',
    '¿Qué cosas de nuestra casa se hacen en Bolivia y cuáles vienen de afuera?',
    'Que mire etiquetas y diga de dónde vienen; puede hablar de importación y exportación.',
  ),
  P(
    'Comunicación y Lenguajes',
    'Si tuvieras que convencer al vecino de no botar basura en la calle, ¿qué le dirías?',
    'Que dé razones y un ejemplo, no sólo «porque sí»: así se arma un argumento.',
  ),
  P(
    'Matemática',
    '¿Nos conviene más el paquete grande o el chico del arroz? ¿Cómo lo sabemos?',
    'Dividir el precio entre los kilos de cada uno y comparar el precio por kilo.',
  ),
  P(
    'Física',
    '¿Por qué la olla a presión cocina más rápido, sobre todo en La Paz o El Alto?',
    'Con más presión el agua hierve a más temperatura; en la altura hierve antes y cocina menos.',
  ),
  P(
    'Química',
    '¿Por qué se oxida el clavo que queda afuera y el de adentro no?',
    'El hierro reacciona con el agua y el oxígeno del aire: eso es el óxido.',
  ),
  P(
    'Biología-Geografía',
    '¿Qué pasaría en el campo si un año no llueve en la época de lluvias?',
    'Que piense en la cadena: cultivos, animales, precios de la comida.',
  ),
  P(
    'Lengua Extranjera',
    '¿Qué palabras en inglés vemos todos los días en la calle o en el celular?',
    'Que nombre algunas (wifi, delivery, OK) y diga qué significan.',
  ),
  P(
    'Ciencias Sociales',
    'Elige un feriado de Bolivia: ¿qué se recuerda ese día y por qué es feriado?',
    'Que relacione la fecha con un hecho de la historia o de la cultura.',
  ),
  P(
    'Matemática',
    'Si caminamos 15 minutos al colegio, ¿cuántas horas caminamos en un mes?',
    '15 por 2 viajes, por unos 20 días de clase, y pasar los minutos a horas.',
  ),
  P(
    'Física',
    '¿Por qué un foco LED gasta menos luz que uno amarillo?',
    'El amarillo se calienta mucho: esa energía se pierde en calor y no en luz.',
  ),
  P(
    'Química',
    '¿Qué le pasa al azúcar cuando la echamos al té caliente y cuando la echamos al agua fría?',
    'Se disuelve más rápido en caliente: las moléculas se mueven más.',
  ),
  P(
    'Biología-Geografía',
    '¿Por qué hay que terminar los antibióticos aunque ya nos sintamos bien?',
    'Si se cortan antes, las bacterias más fuertes sobreviven y se hacen resistentes.',
  ),
  P(
    'Técnica Tecnológica',
    'Si se rompe el enchufe de la plancha, ¿qué haríamos primero antes de tocarlo?',
    'Desenchufar y cortar la luz: la seguridad va antes que el arreglo.',
  ),
  P(
    'Comunicación y Lenguajes',
    '¿Cómo sabemos si una noticia que llega por WhatsApp es verdad?',
    'Buscar la fuente, la fecha y si otros medios dicen lo mismo.',
  ),
  P(
    'Matemática',
    'Con 100 bolivianos para la semana, ¿cómo los repartirías entre pasaje, comida y ahorro?',
    'Que arme una tabla y que la suma dé 100; puede hablar de porcentajes.',
  ),
  P(
    'Física',
    '¿Por qué se ve primero el rayo y después se oye el trueno?',
    'La luz viaja muchísimo más rápido que el sonido.',
  ),
  P(
    'Química',
    '¿Por qué no hay que mezclar lavandina con otros productos de limpieza?',
    'Algunas mezclas sueltan gases tóxicos: es una reacción química peligrosa.',
  ),
  P(
    'Biología-Geografía',
    '¿De qué piso ecológico vienen la papa, la coca, el plátano y la castaña?',
    'Altiplano, yungas, trópico y amazonía: cada cultivo tiene su clima.',
  ),
  P(
    'Valores, Espiritualidades y Religiones',
    'Si ves que a un compañero lo molestan en el curso, ¿qué podrías hacer?',
    'Que diga algo concreto: acompañarlo, avisar a un profesor, no reírse.',
  ),
  P(
    'Ciencias Sociales',
    '¿Cómo era el lugar donde vivimos cuando la abuela o el abuelo eran jóvenes?',
    'Que pregunte a un mayor y compare: calles, transporte, trabajos.',
  ),
  P(
    'Matemática',
    'Si la factura de luz llegó 20 % más cara, ¿cuántos bolivianos más pagamos?',
    'Sacar el 20 % del monto anterior: dividir entre 10 y multiplicar por 2.',
  ),
  P(
    'Física',
    '¿Por qué en las noches despejadas del invierno hiela más que en las nubladas?',
    'Las nubes guardan el calor como una frazada; sin nubes el calor se va.',
  ),
  P(
    'Química',
    '¿Por qué se pone la sal en la carne para guardarla (como el charque)?',
    'La sal saca el agua y sin agua los microbios no crecen.',
  ),
  P(
    'Biología-Geografía',
    '¿Por qué hay que lavarse las manos con jabón y no sólo con agua?',
    'El jabón rompe la grasa donde se pegan los microbios.',
  ),
  P(
    'Educación Física',
    '¿Por qué el corazón late más rápido cuando corremos?',
    'Los músculos piden más oxígeno y el corazón bombea más sangre.',
  ),
  P(
    'Comunicación y Lenguajes',
    '¿Qué libro, película o canción te hizo pensar en algo nuevo este mes? ¿Por qué?',
    'Que cuente de qué trata y qué le dejó: eso es comprender, no sólo resumir.',
  ),
  P(
    'Matemática',
    '¿Cuántos ladrillos harían falta para una pared de 3 metros por 2?',
    'Medir un ladrillo, calcular el área de la pared y dividir.',
  ),
  P(
    'Física',
    '¿Por qué el agua de la jarra de barro se mantiene fresca?',
    'Un poco de agua se evapora por los poros y al evaporarse enfría.',
  ),
  P(
    'Química',
    '¿Qué gases salen del escape de los autos y por qué nos hacen daño?',
    'Monóxido y dióxido de carbono, entre otros; el primero es venenoso.',
  ),
  P(
    'Biología-Geografía',
    '¿Por qué los chaqueos y los incendios afectan también a las ciudades?',
    'El humo viaja lejos y se pierden bosques que cuidan el agua y el aire.',
  ),
  P(
    'Ciencias Sociales',
    '¿Para qué sirven los impuestos que se pagan al comprar?',
    'Que hable de escuelas, hospitales y caminos; y de la factura.',
  ),
  P(
    'Artes Plásticas y Visuales',
    'Si tuvieras que diseñar un afiche para la fiesta del barrio, ¿qué colores y dibujos usarías?',
    'Que explique por qué: qué quiere que sienta quien lo vea.',
  ),
  P(
    'Matemática',
    'Si un trufi lleva 12 pasajeros y cobra 3 bolivianos, ¿cuánto junta en 10 vueltas?',
    'Multiplicar pasajeros por pasaje por vueltas; luego pensar en gastos.',
  ),
  P(
    'Física',
    '¿Por qué un celular se calienta cuando se carga?',
    'Parte de la energía eléctrica se pierde en calor en la batería y el cargador.',
  ),
  P(
    'Química',
    '¿Por qué el pan se infla en el horno?',
    'La levadura suelta un gas (dióxido de carbono) que el calor hace crecer.',
  ),
  P(
    'Biología-Geografía',
    '¿Qué come el cuerpo cuando comemos papa, y qué cuando comemos huevo?',
    'La papa da energía (carbohidratos); el huevo, proteínas para construir.',
  ),
  P(
    'Cosmovisiones, Filosofía y Psicología',
    '¿Qué es para ti «vivir bien»? ¿Es lo mismo que tener muchas cosas?',
    'No hay respuesta correcta: que dé razones y escuche las de la familia.',
  ),
  P(
    'Ciencias Sociales',
    '¿Por qué en Bolivia se hablan tantos idiomas? ¿Cuáles conoces?',
    'Que relacione con los pueblos indígenas y nombre algunos idiomas.',
  ),
  P(
    'Matemática',
    'Si ahorramos 5 bolivianos por semana, ¿cuánto tenemos al terminar el año escolar?',
    'Contar las semanas de clase (unas 40) y multiplicar.',
  ),
  P(
    'Física',
    '¿Por qué los cables de luz cuelgan más en verano que en invierno?',
    'El metal se dilata con el calor y se encoge con el frío.',
  ),
  P(
    'Química',
    '¿Por qué la ceniza sirve para el huerto o para lavar ollas?',
    'La ceniza es básica: corrige la tierra ácida y ayuda a quitar la grasa.',
  ),
  P(
    'Biología-Geografía',
    '¿De dónde viene el agua que sale de nuestro grifo?',
    'Que siga el camino: río o pozo, planta, tanques, cañerías.',
  ),
  P(
    'Comunicación y Lenguajes',
    'Escribe con nosotros un mensaje corto y claro para la reunión de padres. ¿Qué no debe faltar?',
    'Fecha, hora, lugar y para qué: el qué, cuándo, dónde y por qué.',
  ),
  P(
    'Música',
    '¿Qué instrumentos se escuchan en una morenada o en un huayño?',
    'Que nombre algunos (bombo, trompeta, charango, quena) y si son de viento, cuerda o percusión.',
  ),
  P(
    'Matemática',
    'En el mercado, ¿cómo sabemos si la balanza está bien?',
    'Pesar algo cuyo peso conocemos (un kilo de azúcar cerrado) y comparar.',
  ),
  P(
    'Física',
    '¿Por qué la ropa se seca más rápido con viento?',
    'El viento se lleva el vapor y el agua sigue evaporándose.',
  ),
  P(
    'Química',
    '¿Por qué se pone cal en el agua del mote o en el chuño?',
    'La cal cambia la acidez y ablanda la cáscara del maíz.',
  ),
  P(
    'Biología-Geografía',
    '¿Qué animales de Bolivia están en peligro y por qué?',
    'Que nombre alguno (jucumari, paraba, cóndor) y una causa: caza, chaqueo, tráfico.',
  ),
]

/** Número de semana desde el 1 de enero (0 en adelante), en hora local. */
export function semanaDelAnio(fecha = new Date()) {
  const d = new Date(fecha)
  const inicio = new Date(d.getFullYear(), 0, 1)
  return Math.floor((d - inicio) / (7 * 86400000))
}

export function preguntaDeLaSemana(fecha = new Date()) {
  const i = semanaDelAnio(fecha) % PREGUNTAS_EN_CASA.length
  return {
    ...PREGUNTAS_EN_CASA[i],
    semana: `${new Date(fecha).getFullYear()}-S${semanaDelAnio(fecha)}`,
  }
}

const clave = (hijoId, semana) => `familia-pregunta:${hijoId}:${semana}`

export function conversada(hijoId, semana, almacen = globalThis.localStorage) {
  try {
    return almacen?.getItem(clave(hijoId, semana)) === '1'
  } catch {
    return false
  }
}

export function marcarConversada(hijoId, semana, si, almacen = globalThis.localStorage) {
  try {
    if (si) almacen?.setItem(clave(hijoId, semana), '1')
    else almacen?.removeItem?.(clave(hijoId, semana))
  } catch {
    // Modo privado o sin espacio: la marca dura lo que la pantalla.
  }
  return si
}
