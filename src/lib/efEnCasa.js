/**
 * La práctica de Educación Física para hacer EN CASA, sin cancha ni grupo
 * (pedido del usuario, 30-09-2026: «pule Educación Física primaria»).
 *
 * POR QUÉ UNA POR DEPORTE. Con una sola fórmula salía «Practica «El enroque»
 * con un globo» o «Practica «Peso y talla» contra una pared», y la meta de la
 * guía es de la cancha: «rescata a sus compañeros» no lo puede hacer quien
 * está solo en su casa. Aquí cada deporte o juego trae su práctica casera:
 *
 *   · Pasos cortos, con número: cuántas veces, cuánta distancia, qué anotar.
 *   · Con lo que hay en una casa: globo, pelota de papel con cinta, zapatos de
 *     arco, un balde, un cuaderno de paleta, una frazada.
 *   · Lo que se anota (___ de 10, mi mejor marca) es lo que se ve en la foto o
 *     el video: así la entrega se califica sola.
 *   · A los pequeños (1.º a 3.º), menos repeticiones y más juego con alguien de
 *     la casa.
 *
 * Las familias son las de las guías de clase (guiasClase/) y, para los temas
 * sin guía —casi todo 1.º a 3.º—, los asuntos del programa de Primaria:
 * corporeidad, equilibrio, saltos, lanzamientos, juegos tradicionales, ritmo.
 */

/** La práctica en casa de cada asunto. `p`: es de los pequeños. */
const PRACTICAS = [
  {
    asunto: 'ajedrez',
    re: /ajedrez|enroque|jaque|pe[oó]n|alfil/i,
    // Se juega sentado: sirve igual a quien está enfermo.
    quieto: true,
    pasos: (titulo) => [
      'Juega una partida con alguien de tu casa. Si no tienen tablero, dibújalo en un cartón.',
      titulo.length > 40
        ? 'Muestra a alguien de tu casa la jugada de esta semana. Repítela 3 veces.'
        : `Muestra a alguien de tu casa la jugada «${titulo}». Repítela 3 veces.`,
    ],
    anotar: 'Anota quién ganó y cuántas jugadas duró: ___',
  },
  {
    asunto: 'tenis de mesa',
    re: /tenis de mesa|ping/i,
    material: 'una pelota de papel y un cuaderno de paleta',
    pasos: (_, p) => [
      'Haz una pelota de papel con cinta. Tu paleta es un cuaderno o una tapa.',
      `Golpea la pelota hacia arriba con la paleta, sin que caiga. Intenta ${p ? 3 : 5} veces.`,
    ],
    anotar: 'Anota tu mejor marca: ___ golpes seguidos.',
  },
  {
    asunto: 'voleibol',
    re: /v[oó]ley|voleibol|voleo/i,
    pasos: (_, p) => [
      'Infla un globo. Golpéalo hacia arriba con los dedos juntos, como en clase.',
      `Cuenta cuántas veces lo golpeas sin que caiga. Intenta ${p ? 3 : 5} veces.`,
    ],
    anotar: 'Anota tu mejor marca: ___ toques seguidos.',
  },
  {
    asunto: 'baloncesto',
    re: /b[aá]squet|baloncesto|dribl|bandeja/i,
    pasos: (_, p) => [
      `Haz botar una pelota ${p ? 10 : 20} veces con la mano derecha y ${p ? 10 : 20} con la izquierda.`,
      'Pon un balde o una caja a 3 pasos. Lanza la pelota 10 veces para meterla.',
    ],
    anotar: 'Anota cuántas entraron: ___ de 10.',
  },
  {
    asunto: 'balonmano',
    re: /balonmano|handball/i,
    pasos: () => [
      'Pega una hoja en la pared: ese es tu arco. Párate a 3 pasos.',
      'Lanza una pelota pequeña con una mano, 10 veces, apuntando a la hoja.',
    ],
    anotar: 'Anota cuántas dieron en la hoja: ___ de 10.',
  },
  {
    asunto: 'fútbol',
    re: /f[uú]tbol|futsal|cabece|pase con el pie/i,
    pasos: (_, p) => [
      'Pon dos zapatos como arco, a 3 pasos de ti. Usa una pelota o una de papel con cinta.',
      `Patea con el borde de adentro del pie, ${p ? 5 : 10} veces, para meterla en el arco.`,
    ],
    anotar: (p) => `Anota cuántos goles hiciste: ___ de ${p ? 5 : 10}.`,
  },
  {
    asunto: 'natación',
    re: /nataci/i,
    pasos: () => [
      'Acostado(a) boca abajo en la cama, mueve los brazos como nadando, 20 veces.',
      'Ahora patea suave con las piernas estiradas, 20 veces. Respira despacio.',
    ],
    anotar: 'Anota qué estilo practicaste: ___',
  },
  {
    asunto: 'atletismo',
    re: /atletismo|carrera|velocidad|salto (de )?longitud|lanzamiento|vortex|obst[aá]culo|posta|relevo/i,
    // Cada prueba, la suya: con una sola, «Carrera con obstáculos» terminaba en
    // una práctica de salto.
    pasos: (nombre, p) => {
      const n = p ? 3 : 5
      if (/obst[aá]culo|valla/i.test(nombre))
        return [
          'Pon 4 zapatos en fila, a 2 pasos uno de otro.',
          `Corre y salta sobre ellos sin tocarlos. Hazlo ${n} veces.`,
        ]
      if (/lanza|vortex|bala|jabalina/i.test(nombre))
        return [
          'Haz una pelota de papel con cinta. Lánzala con una mano, por encima del hombro.',
          `Lánzala lo más lejos que puedas, ${n} veces, y pide que marquen tu mejor tiro.`,
        ]
      if (/carrera|velocidad|posta|relevo|salida/i.test(nombre))
        return [
          'Marca una salida y una llegada, a 10 pasos. Corre lo más rápido que puedas.',
          `Hazlo ${n} veces. Pide a alguien de tu casa que cuente cuánto tardas.`,
        ]
      return [
        'Marca una línea en el suelo. Salta con los pies juntos lo más lejos que puedas.',
        `Hazlo ${n} veces y pide que marquen tu salto más largo.`,
      ]
    },
    anotar: (_, nombre) =>
      /obst[aá]culo|valla/i.test(nombre)
        ? 'Anota cuántos pasaste sin tocar en tu mejor vuelta: ___ de 4.'
        : /lanza|vortex|bala|jabalina/i.test(nombre)
          ? 'Anota cuántos pasos mide tu mejor tiro: ___'
          : /carrera|velocidad|posta|relevo|salida/i.test(nombre)
            ? 'Anota tu mejor tiempo (contando 1, 2, 3…): ___'
            : 'Anota cuántos pasos mide tu mejor salto: ___',
  },
  {
    asunto: 'gimnasia',
    re: /gimnasia|rollo|voltereta|acrob|formaci[oó]n|aer[oó]bic|suelo/i,
    pasos: (_, p) => [
      'Haz «el avión»: en un pie, con los brazos abiertos. Cuenta hasta 10 con cada pie.',
      p
        ? 'Sobre una frazada, rueda de lado como un tronco, 5 veces, con un adulto cerca.'
        : 'Sobre una frazada y con un adulto cerca, haz 5 rollos adelante con el mentón al pecho.',
    ],
    anotar: 'Anota cuántos segundos aguantas en «el avión»: ___',
  },
  {
    asunto: 'salud',
    re: /salud|higiene|nutrici|alimenta|peso|talla|hidrata|postura|cuidado del cuerpo/i,
    quieto: true,
    pasos: () => [
      'Pide que marquen tu altura en la pared con un lápiz y que la midan.',
      'Escribe lo que comiste hoy y encierra lo que te da energía para jugar.',
    ],
    anotar: 'Anota tu altura: ___ cm, y cuántos vasos de agua tomaste hoy: ___',
  },
  {
    asunto: 'cuerpo',
    re: /cuerpo|corpor|esquema|lateralidad|imagen corporal/i,
    pasos: (_, p) => [
      `Juega a «Simón dice» con alguien de tu casa: tócate ${p ? 5 : 10} partes del cuerpo.`,
      'Haz 5 movimientos con el lado derecho y 5 con el izquierdo: mano, pie, brazo.',
    ],
    anotar: 'Anota cuántas partes del cuerpo nombraste: ___',
  },
  {
    asunto: 'equilibrio',
    re: /equilibrio|coordina/i,
    pasos: (_, p) => [
      'Pon una cinta o una cuerda en el suelo. Camina encima, ida y vuelta, sin salirte.',
      `Párate en un pie y cuenta hasta ${p ? 5 : 10}. Luego con el otro pie.`,
    ],
    anotar: 'Anota cuántas veces cruzaste sin salirte: ___ de 5.',
  },
  {
    asunto: 'saltos',
    re: /salt|brinc|soga|cuerda/i,
    pasos: (_, p) => [
      `Salta ${p ? 5 : 10} veces con los pies juntos y ${p ? 5 : 10} en un pie.`,
      'Si tienes una soga o cuerda, salta con ella 10 veces.',
    ],
    anotar: 'Anota cuántos saltos seguidos hiciste: ___',
  },
  {
    asunto: 'lanzar y atrapar',
    re: /lanz|atrap|recepci|pelota|bal[oó]n/i,
    pasos: () => [
      'Haz una pelota de papel con cinta. Lánzala hacia arriba y atrápala con las dos manos.',
      'Luego lánzala a alguien de tu casa y que te la devuelva, 10 veces.',
    ],
    anotar: 'Anota cuántas atrapaste: ___ de 10.',
  },
  {
    asunto: 'reacción',
    re: /persecuci|reacci|pilla|atrapadas|agilidad/i,
    pasos: (_, p) => [
      'Juega con alguien de tu casa: cuando diga «¡ya!», corre a tocar la pared y vuelve.',
      `Háganlo ${p ? 5 : 8} veces. Cambien: ahora tú dices «¡ya!».`,
    ],
    anotar: 'Anota cuántas veces llegaste primero: ___',
  },
  {
    asunto: 'ritmo',
    re: /ritm|danz|baile|bail|m[uú]sica|coreograf/i,
    pasos: () => [
      'Pon una canción que te guste y marca el ritmo con palmas.',
      'Inventa 4 pasos de baile para esa canción y enséñaselos a alguien de tu casa.',
    ],
    anotar: 'Anota el nombre de la canción: ___',
  },
  {
    asunto: 'juegos',
    re: /juego|ronda|tradicional|cooperativ|popular|recreativ|feria/i,
    pasos: () => [
      'Pregunta a alguien de tu casa a qué jugaba de niño(a). Aprendan ese juego.',
      'Jueguen juntos 10 minutos en un lugar despejado.',
    ],
    anotar: 'Anota el nombre del juego y su regla más importante: ___',
  },
  {
    asunto: 'condición física',
    re: /capacidad|condici[oó]n|resistencia|fuerza|flexib|circuito/i,
    pasos: (_, p) => [
      `Haz este circuito: ${p ? 5 : 10} saltos, ${p ? 5 : 10} sentadillas y cuenta hasta 10 en un pie.`,
      'Descansa 1 minuto y repítelo 2 veces más.',
    ],
    anotar: 'Anota cuántas sentadillas haces en 30 segundos: ___',
  },
]

/** Para lo que no casa con ninguno: un circuito en el patio. */
const PARA_TODO = {
  asunto: 'circuito',
  pasos: () => [
    'Arma un circuito en tu patio: gatear bajo una silla, saltar un zapato y correr 5 pasos.',
    'Hazlo 3 veces, cada vez un poco más rápido.',
  ],
  anotar: 'Anota en cuántas vueltas no te equivocaste: ___ de 3.',
}

export const CALENTAR = 'Calienta 5 minutos: mueve brazos, cintura y piernas, y trota en tu lugar.'

/**
 * Lo de casa para un tema. Primero la familia de la guía (es la más segura:
 * «Capacidades en juegos cooperativos» es de capacidades aunque diga «juegos»),
 * después el título del tema.
 */
export function practicaEnCasa({ tema = '', familia = '', titulo = '', pequeno = false } = {}) {
  const casa =
    (familia && PRACTICAS.find((x) => x.re.test(familia))) ||
    PRACTICAS.find((x) => x.re.test(`${titulo} ${tema}`)) ||
    PARA_TODO
  const nombre = titulo || tema
  return {
    asunto: casa.asunto,
    quieto: Boolean(casa.quieto),
    pasos: casa.pasos(nombre, pequeno),
    anotar: typeof casa.anotar === 'function' ? casa.anotar(pequeno, nombre) : casa.anotar,
  }
}
