/**
 * La página ilustrada de cada clase de atletismo (ver ../paginaClase.js).
 * Una entrada por guía, con el mismo id de guiasClase/atletismo.js.
 */

// Poses propias del atletismo (misma forma que POSES en ../figuras.js).
export const poses = {
  atlSalida: { t: 40, bA: [55, 30], bD: [-35, 30], pA: [-30, 25], pD: [35, 70] },
  atlBatida: { t: 0, bA: [-40, 30], bD: [150, 20], pA: [-20, 5], pD: [90, 95], aire: 0.02 },
  atlCaida: { t: 45, bA: [80, 0], bD: [90, 0], pA: [70, 15], pD: [78, 15] },
  atlZancada: { t: 8, bA: [55, 40], bD: [-45, 30], pA: [-45, 60], pD: [65, 70], aire: 0.12 },
  atlVallaAtaque: { t: 25, bA: [-40, 40], bD: [105, 5], pA: [-40, 95], pD: [85, 0], aire: 0.2 },
  atlVallaArrastre: { t: 20, bA: [50, 40], bD: [-40, 50], pA: [70, 120], pD: [5, 10] },
  atlEntrega: { t: 12, bA: [-40, 70], bD: [75, 5], pA: [-30, 50], pD: [40, 40] },
  atlRecibe: { t: 14, bA: [-60, 0], bD: [40, 70], pA: [-25, 40], pD: [30, 30] },
  atlVortexAtras: { t: -10, bA: [80, 10], bD: [-105, 0], pA: [-25, 10], pD: [30, 5] },
  atlPulso: { t: 0, bA: [-8, 6], bD: [-5, 180], pA: [-4, 0], pD: [4, 0], brazoEncima: true },
}

// El vortex no está entre los objetos de figuras.js: el testimonio (un tubo)
// es lo más parecido a una botella con cola de papel.
export default {
  'at4-velocidad': {
    concepto:
      'Correr rápido no es sólo mover las piernas. Miro al frente y muevo los brazos doblados, de la cadera al mentón, para empujar mi cuerpo.',
    claves: ['miro al frente', 'codos doblados', 'manos al mentón', 'salgo al «ya»'],
    pasos: [
      {
        titulo: 'Me preparo',
        texto: 'Un pie adelante y las rodillas dobladas. Espero el «listos, ya».',
        dibujo: { pose: 'atlSalida', x: 0.4, objetos: [{ tipo: 'linea', x: 0.5, t: 0.9 }] },
      },
      {
        titulo: 'Muevo los brazos',
        texto: 'Codos doblados. Las manos van de la cadera al mentón.',
        dibujo: {
          pose: 'correr',
          x: 0.45,
          flecha: { desde: [0.74, 0.62], hasta: [0.78, 0.18], comba: -0.3 },
        },
      },
      {
        titulo: 'Corro mirando al frente',
        texto: 'Miro un punto al final y corro hasta pasarlo.',
        dibujo: {
          pose: 'correr',
          x: 0.32,
          objetos: [{ tipo: 'bandera', x: 0.88 }],
          flecha: { desde: [0.55, 0.15], hasta: [0.84, 0.15] },
        },
      },
    ],
    cancha: [
      'Muevo los brazos sentado y de pie.',
      'Salgo desde parado al «listos, ya».',
      'Corro 20 m mirando un punto al frente.',
      'Corro 30 m y mi pareja me toma el tiempo.',
    ],
    juego: '«Pilla-pilla de velocidad»: salgo sentado, echado o de espaldas y persigo a mi pareja. Si la alcanzo, gano.',
    casa: {
      texto:
        'Frente a un espejo, mueve los brazos como al correr: codos doblados, de la cadera al mentón. Haz 3 veces 20 segundos. Tu familia mira tus codos.',
      pregunta: '¿Hacia dónde miras cuando corres rápido?',
    },
    registro: {
      ser: 'Tomé el tiempo de mi pareja con honestidad.',
      saber: 'Puedo explicar cómo se mueven los brazos al correr.',
      hacer: 'Mi tiempo en 30 m, comparado con el mío',
    },
  },
  'at4-longitud': {
    concepto:
      'El salto de longitud tiene tres partes: corro, bato con un pie y caigo con los dos. Una buena batida me lleva más lejos.',
    claves: ['corro con ritmo', 'bato con un pie', 'brazos arriba', 'caigo con dos pies'],
    pasos: [
      {
        titulo: 'Corro',
        texto: 'Cinco pasos de carrera, cada vez más rápido.',
        dibujo: { pose: 'correr', x: 0.35, flecha: { desde: [0.58, 0.2], hasta: [0.9, 0.2] } },
      },
      {
        titulo: 'Bato con un pie',
        texto: 'Piso fuerte con un pie y subo la otra rodilla y los brazos.',
        dibujo: {
          pose: 'atlBatida',
          x: 0.42,
          objetos: [{ tipo: 'linea', x: 0.3, t: 0.7 }],
          flecha: { desde: [0.62, 0.35], hasta: [0.92, 0.12], comba: -0.15 },
        },
      },
      {
        titulo: 'Caigo con los dos pies',
        texto: 'Junto los pies adelante y doblo las rodillas al caer.',
        dibujo: {
          pose: 'atlCaida',
          x: 0.6,
          objetos: [{ tipo: 'colchoneta', x: 0.3, t: 0.75 }],
          flecha: { desde: [0.08, 0.3], hasta: [0.4, 0.45], comba: -0.25 },
        },
      },
    ],
    cancha: [
      'Salto a pies juntos y lo mido con pasos.',
      'Bato con un pie desde la zona marcada.',
      'Corro 5 pasos, bato y caigo con los dos pies.',
      'Hago 3 saltos medidos en el arenero.',
    ],
    juego: '«La rana más lejana»: saltamos a pies juntos por equipos. Gana el equipo que suma más distancia.',
    casa: {
      texto:
        'En un lugar despejado, salta a pies juntos 5 veces. Alguien de tu familia marca con un zapato dónde caes. ¿Pasaste tu primera marca?',
      registro: 'Pasé mi primera marca: ____ de 5',
      pregunta: '¿Con cuántos pies bates y con cuántos caes?',
    },
    registro: {
      ser: 'Esperé mi turno y cuidé la zona de caída.',
      saber: 'Puedo nombrar las 3 partes del salto.',
      hacer: 'Mi mejor salto, comparado con el primero',
    },
  },
  'at4-vortex': {
    concepto:
      'El vortex es un cohete de goma que se lanza lejos. Si no hay, uso una botella con cola de papel. Lo lanzo con el brazo estirado desde atrás.',
    claves: ['lo agarro por atrás', 'brazo estirado', 'lanzo hacia arriba', 'zona libre'],
    pasos: [
      {
        titulo: 'Lo agarro como cohete',
        texto: 'Mi mano toma la parte de atrás. La punta mira adelante.',
        dibujo: { pose: 'gimCubrir', x: 0.38, objetos: [{ tipo: 'testigo', x: 0.66, y: 0.38 }] },
      },
      {
        titulo: 'Llevo el brazo atrás',
        texto: 'El brazo bien estirado atrás. Miro hacia adelante.',
        dibujo: {
          pose: 'atlVortexAtras',
          x: 0.55,
          objetos: [{ tipo: 'testigo', x: 0.31, y: 0.3 }],
          flecha: { desde: [0.7, 0.72], hasta: [0.25, 0.62], comba: -0.25 },
        },
      },
      {
        titulo: 'Lanzo hacia arriba',
        texto: 'Paso el brazo por arriba y suelto el vortex hacia el cielo.',
        dibujo: {
          pose: 'lanzarSoltar',
          x: 0.3,
          objetos: [{ tipo: 'testigo', x: 0.72, y: 0.22 }],
          flecha: { desde: [0.82, 0.18], hasta: [0.96, 0.05], comba: -0.2 },
        },
      },
    ],
    cancha: [
      'Agarro el vortex por atrás, como un cohete.',
      'Lanzo de pie, con el brazo estirado desde atrás.',
      'Lanzo con 3 pasos de impulso.',
      'Hago 3 lanzamientos medidos.',
    ],
    juego: '«Tiro al aro»: lanzo el vortex para que pase por un aro colgado. Gana quien lo pasa más veces.',
    casa: {
      texto:
        'Arma un vortex con una botella vacía y una cola de papel. En el patio, sin nadie adelante, lánzalo 10 veces. Tu familia mira si estiras el brazo.',
      registro: 'Brazo estirado: ____ de 10',
      pregunta: '¿Dónde va tu brazo justo antes de lanzar?',
    },
    registro: {
      ser: 'Lancé sólo cuando la zona estaba libre.',
      saber: 'Puedo explicar cómo se agarra y se lanza el vortex.',
      hacer: 'Mi mejor lanzamiento, comparado con el primero',
    },
  },
  'at4-relevos': {
    concepto:
      'En los relevos, el equipo corre por partes y se pasa el testimonio. Si lo entrego sin parar y sin que caiga, mi equipo gana tiempo.',
    claves: ['estiro la mano atrás', 'entrego sin parar', 'troto y converso', 'pie, pie, otro pie'],
    pasos: [
      {
        titulo: 'Entrego el testimonio',
        texto: 'Mi compañero estira la mano atrás. Se lo pongo en la palma sin parar.',
        dibujo: {
          personas: [
            { pose: 'atlEntrega', x: 0.25 },
            { pose: 'atlRecibe', x: 0.72, pelo: 'largo' },
          ],
          objetos: [{ tipo: 'testigo', x: 0.5, y: 0.48 }],
        },
      },
      {
        titulo: 'Hago el salto triple',
        texto: 'Pie, el mismo pie, el otro pie y caigo con los dos.',
        dibujo: {
          pose: 'atlZancada',
          x: 0.45,
          flechas: [
            { desde: [0.08, 0.95], hasta: [0.3, 0.95], comba: -0.4 },
            { desde: [0.62, 0.95], hasta: [0.92, 0.95], comba: -0.4 },
          ],
        },
      },
      {
        titulo: 'Troto y converso',
        texto: 'Si puedo hablar mientras troto, voy a buen ritmo.',
        dibujo: {
          personas: [
            { pose: 'trotar', x: 0.3 },
            { pose: 'trotar', x: 0.7, pelo: 'largo' },
          ],
        },
      },
    ],
    cancha: [
      'Entrego el testimonio caminando y luego trotando.',
      'Corro relevos de 4 × 30 m con mi equipo.',
      'Salto triple: pie, mismo pie, el otro pie y caída.',
      'Troto y camino 5 minutos, sin parar.',
    ],
    juego: '«Carrera de relevos»: en equipos mixtos. Gana el que llega primero sin que el testimonio caiga.',
    casa: {
      texto:
        'Con un cuaderno enrollado, practica la entrega con alguien de tu familia: 10 veces caminando por el cuarto. Estira la mano atrás para recibir.',
      registro: 'Entregas sin que caiga: ____ de 10',
      pregunta: '¿Cuáles son los 3 apoyos del salto triple?',
    },
    registro: {
      ser: 'Animé a mi equipo.',
      saber: 'Puedo decir los 3 apoyos del salto triple.',
      hacer: 'Entregué el testimonio sin detenerme',
    },
  },
  'at5-relevos': {
    concepto:
      'En un relevo largo, cada corredor corre su posta a ritmo parejo. Mi equipo gana si nadie se agota antes y la entrega es dentro de la zona.',
    claves: ['entrego en la zona', 'no miro atrás', 'ritmo parejo', 'hablo con mi equipo'],
    pasos: [
      {
        titulo: 'Espero en la zona',
        texto: 'Me paro entre los conos. Empiezo a trotar cuando llega mi compañero.',
        dibujo: {
          pose: 'atlRecibe',
          x: 0.5,
          pelo: 'largo',
          objetos: [
            { tipo: 'cono', x: 0.15 },
            { tipo: 'cono', x: 0.88 },
          ],
        },
      },
      {
        titulo: 'Recibo sin mirar atrás',
        texto: 'Estiro la mano atrás. Mi compañero dice «¡ya!» y me lo pone.',
        dibujo: {
          personas: [
            { pose: 'atlEntrega', x: 0.25 },
            { pose: 'atlRecibe', x: 0.72, pelo: 'largo' },
          ],
          objetos: [{ tipo: 'testigo', x: 0.5, y: 0.48 }],
        },
      },
      {
        titulo: 'Corro a ritmo parejo',
        texto: 'No salgo a todo. Guardo fuerza para toda mi posta.',
        dibujo: {
          pose: 'trotar',
          x: 0.38,
          pelo: 'largo',
          objetos: [{ tipo: 'testigo', x: 0.62, y: 0.5 }],
          flecha: { desde: [0.62, 0.15], hasta: [0.92, 0.15] },
        },
      },
    ],
    cancha: [
      'Entrego el testimonio en la zona, sin mirar atrás.',
      'Corro relevos de 4 × 100 m.',
      'Corro relevos de 4 × 200 m, a ritmo parejo.',
    ],
    juego: '«Relevo americano»: mi equipo decide en qué orden corremos. Gana el equipo que llega primero.',
    casa: {
      texto:
        'Con tu familia, armen el orden de un relevo de 4: ¿quién va primero y quién al final? Practiquen la entrega con un cuaderno enrollado, 10 veces.',
      registro: 'Entregas sin que caiga: ____ de 10',
      pregunta: '¿Por qué conviene correr parejo en un relevo largo?',
    },
    registro: {
      ser: 'Hablé con mi equipo para organizarnos.',
      saber: 'Puedo explicar dónde se entrega el testimonio.',
      hacer: 'Entregué el testimonio dentro de la zona',
    },
  },
  'at5-obstaculos': {
    concepto:
      'En la carrera con obstáculos paso por encima sin frenar. La rodilla de la pierna de ataque sube primero, y doy 3 pasos entre un obstáculo y otro.',
    claves: ['no freno', 'rodilla arriba', '3 pasos entre vallas', 'miro adelante'],
    pasos: [
      {
        titulo: 'Llego corriendo',
        texto: 'Corro hacia el obstáculo sin frenar.',
        dibujo: { pose: 'correr', x: 0.3, objetos: [{ tipo: 'valla', x: 0.72 }] },
      },
      {
        titulo: 'Subo la pierna de ataque',
        texto: 'La rodilla sube primero y la pierna pasa por encima.',
        dibujo: { pose: 'atlVallaAtaque', x: 0.42, objetos: [{ tipo: 'valla', x: 0.5 }] },
      },
      {
        titulo: 'Sigo con 3 pasos',
        texto: 'Caigo corriendo y doy 3 pasos hasta el siguiente.',
        dibujo: {
          pose: 'correr',
          x: 0.42,
          objetos: [
            { tipo: 'valla', x: 0.03 },
            { tipo: 'valla', x: 0.77 },
          ],
          flecha: { desde: [0.6, 0.12], hasta: [0.86, 0.12] },
        },
      },
    ],
    cancha: [
      'Paso la pierna de ataque caminando sobre obstáculos bajos.',
      'Troto sobre 4 obstáculos bajos.',
      'Doy 3 pasos entre obstáculo y obstáculo.',
      'Corro 30 m con 4 obstáculos.',
    ],
    marca: 'pinto un círculo por cada obstáculo que no toco.',
    juego: '«Relevos con obstáculos»: corremos por equipos. Gana el equipo que termina primero.',
    casa: {
      texto:
        'Pon 4 cuadernos en el piso, en fila y a 3 pasos uno de otro. Pasa caminando y sube bien la rodilla. Ida y vuelta, 5 veces. Tu familia mira.',
      registro: 'Pasadas sin tocar: ____ de 5',
      pregunta: '¿Cuántos pasos das entre un obstáculo y otro?',
    },
    registro: {
      ser: 'Ayudé a armar y recoger los obstáculos.',
      saber: 'Puedo explicar qué hace la pierna de ataque.',
      hacer: 'Obstáculos que pasé sin tocar',
    },
  },
  'at5-resistencia': {
    concepto:
      'Resistencia es trotar mucho rato sin agotarme. Si puedo decir una frase mientras troto, voy a buen ritmo. Me comparo sólo conmigo.',
    claves: ['la prueba del habla', 'si me ahogo, camino', 'ritmo parejo', 'me comparo conmigo'],
    pasos: [
      {
        titulo: 'Hablo mientras troto',
        texto: 'Digo una frase. Si no puedo, bajo el ritmo.',
        dibujo: {
          personas: [
            { pose: 'trotar', x: 0.3 },
            { pose: 'trotar', x: 0.7, pelo: 'largo' },
          ],
        },
      },
      {
        titulo: 'Camino si hace falta',
        texto: 'Caminar un rato no es rendirse. Después vuelvo a trotar.',
        dibujo: { pose: 'caminar', x: 0.42, flecha: { desde: [0.6, 0.15], hasta: [0.9, 0.15] } },
      },
      {
        titulo: 'Me tomo el pulso',
        texto: 'Dos dedos en el cuello, cuento 15 segundos y multiplico por 4.',
        dibujo: { pose: 'atlPulso', x: 0.4, objetos: [{ tipo: 'cronometro', x: 0.8, y: 0.45 }] },
      },
    ],
    cancha: [
      'Troto diciendo una frase: es la prueba del habla.',
      'Troto 6 minutos; si hace falta, camino.',
      'Me tomo el pulso antes y después.',
      'Troto con mi pareja al mismo ritmo.',
    ],
    juego: '«El reloj humano»: digo cuánto tardaré en una vuelta y la troto. Gana quien más se acerca a su tiempo.',
    casa: {
      texto:
        'Con tu familia, tómense el pulso sentados. Luego marchen en el sitio 2 minutos y tómenlo otra vez. ¿Cuánto subió?',
      registro: 'Pulso: antes ____ después ____',
      pregunta: '¿Qué haces si al trotar no puedes decir una frase?',
    },
    registro: {
      ser: 'Seguí sin compararme con los demás.',
      saber: 'Puedo explicar la prueba del habla.',
      hacer: 'Minutos que troté sin parar (contra mí)',
    },
  },
  'at5-triple': {
    concepto:
      'El salto triple son tres saltos seguidos: pie, el mismo pie y el otro pie, y caigo con los dos. Hoy busco mejorar mi marca del mes pasado.',
    claves: ['pie, mismo pie, otro', 'caigo con los dos', 'brazos ayudan', 'mido con honestidad'],
    pasos: [
      {
        titulo: 'Salto con el mismo pie',
        texto: 'Bato con un pie y caigo sobre ese mismo pie.',
        dibujo: {
          pose: 'atlBatida',
          x: 0.45,
          flecha: { desde: [0.1, 0.95], hasta: [0.88, 0.95], comba: -0.25 },
        },
      },
      {
        titulo: 'Paso al otro pie',
        texto: 'Doy un paso largo y caigo sobre el otro pie.',
        dibujo: {
          pose: 'atlZancada',
          x: 0.45,
          pelo: 'largo',
          flecha: { desde: [0.1, 0.95], hasta: [0.88, 0.95], comba: -0.18 },
        },
      },
      {
        titulo: 'Caigo con los dos',
        texto: 'Salto con los brazos adelante y caigo con los pies juntos.',
        dibujo: {
          pose: 'atlCaida',
          x: 0.6,
          objetos: [{ tipo: 'colchoneta', x: 0.3, t: 0.75 }],
          flecha: { desde: [0.08, 0.3], hasta: [0.4, 0.45], comba: -0.25 },
        },
      },
    ],
    cancha: [
      'Salto triple sin carrera: pie, mismo pie, el otro.',
      'Salto triple con 5 pasos de carrera.',
      'Lanzo el vortex con 3 pasos de impulso.',
      'Hago 3 intentos medidos de cada prueba.',
    ],
    juego: '«Mini competencia»: sumamos la mejor marca de cada integrante. Gana el equipo con la suma más grande.',
    casa: {
      texto:
        'En el patio, pon 3 zapatos en fila, a un paso. Pisa al lado de cada uno: pie, mismo pie, otro pie, y junta los dos. Hazlo 5 veces con tu familia.',
      registro: 'Veces en orden: ____ de 5',
      pregunta: '¿En qué orden van los pies en el salto triple?',
    },
    registro: {
      ser: 'Medí las marcas con honestidad.',
      saber: 'Puedo decir el orden de los pies del triple.',
      hacer: 'Hice el salto triple con los apoyos en orden',
    },
  },
  'at6-resistencia': {
    concepto:
      'En una carrera larga gana quien reparte bien su energía. Corro las vueltas a ritmo parejo y guardo fuerza para un sprint al final.',
    claves: ['salgo tranquilo', 'vueltas parejas', 'prueba del habla', 'sprint al final'],
    pasos: [
      {
        titulo: 'Salgo tranquilo',
        texto: 'No salgo a todo. Troto a un ritmo que puedo mantener.',
        dibujo: { pose: 'trotar', x: 0.45, objetos: [{ tipo: 'linea', x: 0.08, t: 0.8 }] },
      },
      {
        titulo: 'Corro parejo',
        texto: 'Cada vuelta en el mismo tiempo. Puedo decir una frase.',
        dibujo: { pose: 'trotar', x: 0.4, objetos: [{ tipo: 'cronometro', x: 0.82, y: 0.4 }] },
      },
      {
        titulo: 'Hago mi sprint',
        texto: 'En el último minuto acelero con todo hasta la meta.',
        dibujo: {
          pose: 'correr',
          x: 0.32,
          objetos: [{ tipo: 'bandera', x: 0.88 }],
          flecha: { desde: [0.55, 0.15], hasta: [0.84, 0.15] },
        },
      },
    ],
    cancha: [
      'Doy vueltas tratando de tardar lo mismo en cada una.',
      'Aprendo cuándo empezar el sprint final.',
      'Corro 8 minutos con sprint en el último minuto.',
    ],
    juego: '«Carrera por equipos»: gana el equipo con las vueltas más parejas, no el más rápido.',
    casa: {
      texto:
        'En el patio, camina rápido 3 vueltas. Alguien de tu familia mide cada vuelta con un reloj o un celular. ¿Fueron parejas?',
      registro: 'Vueltas: 1.ª ___ 2.ª ___ 3.ª ___',
      pregunta: '¿Por qué conviene guardar fuerza para el final?',
    },
    registro: {
      ser: 'Me comparé conmigo, no con los demás.',
      saber: 'Puedo explicar por qué conviene correr parejo.',
      hacer: 'Mantuve un ritmo parejo en mis vueltas',
    },
  },
  'at6-saltos': {
    concepto:
      'Un buen salto tiene cuatro fases: carrera, batida, vuelo y caída. Ajusto mi carrera para que el pie bata justo en la zona.',
    claves: ['bato en la zona', 'rodillas arriba', 'brazos adelante', 'no caigo atrás'],
    pasos: [
      {
        titulo: 'Bato en la zona',
        texto: 'Mi último paso cae justo en la tabla. Piso fuerte con un pie.',
        dibujo: { pose: 'atlBatida', x: 0.42, objetos: [{ tipo: 'linea', x: 0.3, t: 0.7 }] },
      },
      {
        titulo: 'Vuelo',
        texto: 'Subo las rodillas y llevo los brazos adelante.',
        dibujo: { pose: 'saltoLargo', x: 0.36, flecha: { desde: [0.62, 0.3], hasta: [0.95, 0.75], comba: -0.2 } },
      },
      {
        titulo: 'Caigo adelante',
        texto: 'Pies adelante, y el cuerpo no vuelve atrás.',
        dibujo: {
          pose: 'atlCaida',
          x: 0.55,
          objetos: [{ tipo: 'colchoneta', x: 0.25, t: 0.8 }],
          flecha: { desde: [0.6, 0.3], hasta: [0.9, 0.3] },
        },
      },
    ],
    cancha: [
      'Ajusto mi carrera para batir en la zona.',
      'En el vuelo subo las rodillas y llevo los brazos adelante.',
      'Al caer, pies adelante y el cuerpo no vuelve atrás.',
      'Hago 3 saltos medidos.',
    ],
    marca: 'pinto un círculo por cada batida dentro de la zona.',
    juego: '«Mini competencia»: un compañero es juez de batida. Si pisa fuera de la zona, el salto no vale.',
    casa: {
      texto:
        'En el patio, pon un hilo en el piso. Camina 5 pasos y trata de pisar justo el hilo con el último. Hazlo 10 veces; tu familia cuenta.',
      registro: 'Pisé el hilo: ____ de 10',
      pregunta: '¿Cuáles son las 4 fases del salto?',
    },
    registro: {
      ser: 'Fui juez con honestidad.',
      saber: 'Puedo nombrar las 4 fases del salto.',
      hacer: 'Batidas válidas en la zona',
    },
  },
  'at6-obstaculos': {
    concepto:
      'Para no perder velocidad, paso el obstáculo casi corriendo. La pierna de ataque va estirada adelante y la de arrastre pasa doblada, de lado.',
    claves: ['ataque estirada', 'arrastre de lado', '3 pasos entre vallas', 'me inclino adelante'],
    pasos: [
      {
        titulo: 'Ataco con una pierna',
        texto: 'La pierna de adelante sube estirada. Me inclino un poco.',
        dibujo: { pose: 'atlVallaAtaque', x: 0.42, objetos: [{ tipo: 'valla', x: 0.5 }] },
      },
      {
        titulo: 'Paso la de arrastre',
        texto: 'La otra pierna pasa doblada, de lado, sin tocar.',
        dibujo: {
          pose: 'atlVallaArrastre',
          x: 0.64,
          objetos: [{ tipo: 'valla', x: 0.3 }],
          flecha: { desde: [0.1, 0.62], hasta: [0.44, 0.58], comba: -0.35 },
        },
      },
      {
        titulo: 'Sigo con 3 pasos',
        texto: 'Caigo corriendo y doy 3 pasos hasta el siguiente.',
        dibujo: {
          pose: 'correr',
          x: 0.42,
          objetos: [
            { tipo: 'valla', x: 0.03 },
            { tipo: 'valla', x: 0.77 },
          ],
          flecha: { desde: [0.6, 0.12], hasta: [0.86, 0.12] },
        },
      },
    ],
    cancha: [
      'Practico la pierna de ataque y la de arrastre.',
      'Doy 3 pasos entre obstáculo y obstáculo.',
      'Corro 40 m con 5 obstáculos y me toman el tiempo.',
    ],
    juego: '«Relevos con obstáculos»: corremos por equipos. Gana el equipo que termina primero.',
    casa: {
      texto:
        'Apoya las manos en una pared y pasa la pierna de arrastre doblada, de lado, como sobre una valla. 10 veces cada pierna, despacio. Tu familia mira.',
      pregunta: '¿Qué diferencia hay entre la pierna de ataque y la de arrastre?',
    },
    registro: {
      ser: 'Cuidé el material.',
      saber: 'Puedo explicar la pierna de ataque y la de arrastre.',
      hacer: 'Mi tiempo en 40 m con obstáculos (contra mí)',
    },
  },
  'at6-circuito': {
    concepto:
      'Hoy paso por las tres pruebas del atletismo: carrera, salto y lanzamiento. Comparo mis marcas con las del inicio del mes para ver cuánto mejoré.',
    claves: ['me comparo conmigo', 'técnica primero', 'juez honesto', 'anoto mi marca'],
    pasos: [
      {
        titulo: 'Corro 30 m',
        texto: 'Brazos doblados y mirada al frente.',
        dibujo: {
          pose: 'correr',
          x: 0.32,
          objetos: [{ tipo: 'bandera', x: 0.88 }],
          flecha: { desde: [0.55, 0.15], hasta: [0.84, 0.15] },
        },
      },
      {
        titulo: 'Salto de longitud',
        texto: 'Bato con un pie, vuelo y caigo con los dos.',
        dibujo: { pose: 'saltoLargo', x: 0.36, flecha: { desde: [0.62, 0.3], hasta: [0.95, 0.75], comba: -0.2 } },
      },
      {
        titulo: 'Lanzo el vortex',
        texto: 'Brazo estirado desde atrás y suelto hacia arriba.',
        dibujo: {
          pose: 'lanzarSoltar',
          x: 0.3,
          pelo: 'largo',
          objetos: [{ tipo: 'testigo', x: 0.72, y: 0.22 }],
          flecha: { desde: [0.82, 0.18], hasta: [0.96, 0.05], comba: -0.2 },
        },
      },
    ],
    cancha: [
      'Estación 1: corro 30 m.',
      'Estación 2: hago el salto de longitud.',
      'Estación 3: lanzo el vortex o la botella.',
      'Estación 4: soy juez o anotador.',
    ],
    juego: '«Premiación»: se premia la mayor mejora personal de cada prueba, no la marca más grande.',
    casa: {
      texto:
        'Muestra a tu familia tus marcas del mes y cuéntales en cuál mejoraste más. Enséñales la técnica de una prueba en el patio.',
      pregunta: '¿En cuál de las tres pruebas mejoraste más? ¿Por qué?',
    },
    registro: {
      ser: 'Cumplí mi rol de juez.',
      saber: 'Puedo explicar la técnica de las tres pruebas.',
      hacer: 'Mi técnica en las tres pruebas',
    },
  },
}
