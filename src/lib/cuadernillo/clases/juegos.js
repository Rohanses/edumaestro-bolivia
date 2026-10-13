/**
 * La página ilustrada de cada clase de juegos tradicionales y cooperativos
 * (ver ../paginaClase.js). Una entrada por guía, con el mismo id de
 * guiasClase/capacidadesJuegos.js.
 */

// Poses que no están en figuras.js (misma forma que POSES).
export const poses = {
  // Girar la cuerda grupal: un brazo adelante haciendo círculos.
  jueGirar: { t: 0, bA: [-10, 10], bD: [75, 30], pA: [-10, 5], pD: [12, 5] },
  // Dar la mano para rescatar: brazo estirado al frente.
  jueDarMano: { t: 8, bA: [-25, 20], bD: [85, 0], pA: [-18, 10], pD: [22, 10] },
}

export default {
  'ju4-cuerda': {
    concepto:
      'El salto de cuerda grupal es un juego de nuestros abuelos. Dos giran la cuerda y los demás entran a saltar al ritmo, sin detenerla.',
    claves: ['miro la cuerda', 'entro cuando baja', 'salto con pies juntos', 'giro con paciencia'],
    pasos: [
      {
        titulo: 'Miro y entro',
        texto: 'Espero que la cuerda baje y entro corriendo sin tocarla.',
        dibujo: {
          pose: 'correr',
          x: 0.35,
          pelo: 'largo',
          flecha: { desde: [0.55, 0.3], hasta: [0.9, 0.55], comba: -0.25 },
        },
      },
      {
        titulo: 'Salto al ritmo',
        texto: 'Salto con los pies juntos cada vez que pasa la cuerda. Cuento mis saltos.',
        dibujo: { pose: 'saltarCuerda', x: 0.5, extras: [{ tipo: 'cuerdaSaltar', arriba: false }] },
      },
      {
        titulo: 'Giro para los demás',
        texto: 'Cuando me toca, giro la cuerda parejo para que mis compañeros salten.',
        dibujo: {
          pose: 'jueGirar',
          x: 0.35,
          flecha: { desde: 'manoD', hasta: [0.85, 0.35], comba: 0.5 },
        },
      },
    ],
    cancha: [
      'Entro a la cuerda que gira sin tocarla.',
      'Salto 5 veces y salgo.',
      'Entramos de a dos y luego de a tres.',
      'Salto al ritmo de rimas tradicionales.',
    ],
    marca: 'pinto un círculo por cada salto seguido.',
    juego: '«La cuerda más larga»: gana el equipo que logra que más compañeros salten a la vez.',
    casa: {
      texto:
        'Pregunta a tu familia a qué jugaban de niños y qué rimas cantaban para saltar la cuerda. Aprende una y enséñala en la clase.',
      pregunta: '¿En qué momento conviene entrar a la cuerda que gira?',
    },
    registro: {
      ser: 'Giré la cuerda para los demás con paciencia.',
      saber: 'Puedo explicar cuándo entrar y cuándo salir.',
      hacer: 'Saltos seguidos en la cuerda grupal',
    },
  },

  'ju5-pisada': {
    concepto:
      'La pisada es un juego tradicional por equipos: atacamos para pisar la línea o la sombra del rival y defendemos la nuestra. Gana la táctica, no el empujón.',
    claves: ['piso, no empujo', 'cuido a mi equipo', 'ataco y defiendo', 'cumplo la táctica'],
    pasos: [
      {
        titulo: 'Defiendo mi línea',
        texto: 'Me pongo atento delante de mi línea para que no la pisen.',
        dibujo: { pose: 'defensa', x: 0.4, objetos: [{ tipo: 'linea', x: 0.05, t: 1.3 }] },
      },
      {
        titulo: 'Piso sin empujar',
        texto: 'Doy un paso largo y piso la línea del rival, sin tocarlo.',
        dibujo: {
          pose: 'estocada',
          x: 0.35,
          pelo: 'largo',
          objetos: [{ tipo: 'linea', x: 0.55, t: 1.2 }],
          flecha: { desde: [0.3, 0.55], hasta: [0.65, 0.85], comba: -0.3 },
        },
      },
      {
        titulo: 'Acordamos la táctica',
        texto: 'Con mi equipo decidimos quién ataca y quién defiende.',
        dibujo: {
          personas: [
            { pose: 'saludar', x: 0.3 },
            { pose: 'parado', x: 0.68, espejo: true, pelo: 'largo' },
          ],
        },
      },
    ],
    cancha: [
      'Aprendo las reglas: piso la línea o la sombra del rival sin empujar.',
      'Juego la pisada en parejas.',
      'Juego por equipos: unos defienden y otros atacan.',
      'Con mi equipo acordamos una táctica.',
    ],
    juego:
      '«La pisada en equipo»: gana el equipo que logra más pisadas; en el medio tiempo cambiamos de táctica.',
    casa: {
      texto:
        'Juega a pisar sombras con tu familia en el patio o en un lugar seguro, sin calle. Que nadie empuje: sólo vale pisar.',
      pregunta: '¿Cuál es la regla más importante de la pisada? ¿Por qué?',
    },
    registro: {
      ser: 'Jugué sin empujar.',
      saber: 'Puedo explicar la táctica de mi equipo.',
      hacer: 'Participé en ataque y en defensa',
    },
  },

  'ju5-rescate': {
    concepto:
      'En el rescate de territorio nadie se queda atrás. Si atrapan a un compañero, lo rescato tocándole la mano. Es el ayni: hoy te ayudo, mañana me ayudas.',
    claves: [
      'nadie se queda atrás',
      'rescato con la mano',
      'miro a mi equipo',
      'seguimos la estrategia',
    ],
    pasos: [
      {
        titulo: 'Si me atrapan, espero',
        texto: 'Me quedo quieto con la mano estirada hasta que me rescaten.',
        dibujo: { pose: 'jueDarMano', x: 0.45, pelo: 'largo' },
      },
      {
        titulo: 'Rescato a mi compañero',
        texto: 'Corro y le toco la mano: ya puede volver a jugar.',
        dibujo: {
          personas: [
            { pose: 'jueDarMano', x: 0.28 },
            { pose: 'jueDarMano', x: 0.72, espejo: true, pelo: 'largo' },
          ],
        },
      },
      {
        titulo: 'Planeamos juntos',
        texto: 'En la pausa acordamos una estrategia para rescatar a todos.',
        dibujo: {
          personas: [
            { pose: 'saludar', x: 0.3, pelo: 'largo' },
            { pose: 'parado', x: 0.68, espejo: true },
          ],
        },
      },
    ],
    cancha: [
      'Aprendo la regla: rescato a los atrapados tocándoles la mano.',
      'Jugamos al rescate por equipos.',
      'En la pausa acordamos una estrategia.',
      'Jugamos la segunda ronda con la estrategia.',
    ],
    juego:
      '«Rescate de territorio»: con todo el curso; ganamos si al final no queda nadie atrapado.',
    casa: {
      texto:
        'Cuéntale a tu familia cómo jugamos al rescate. Pregúntales cuándo se ayudan entre vecinos o parientes (ayni) y escribe un ejemplo.',
      pregunta: '¿Cuál fue nuestra estrategia y funcionó?',
    },
    registro: {
      ser: 'Hice ayni: apoyé a mis compañeros.',
      saber: 'Puedo explicar la estrategia de mi equipo.',
      hacer: 'Rescaté a mis compañeros',
    },
  },
}
