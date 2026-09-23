/**
 * Qué se evalúa en CADA clase, y cómo se mide.
 *
 * POR QUÉ. En el cuaderno la nota salía de criterios redactados como frases
 * («ejecuta transiciones ofensivas»): el maestro tenía que inventar, clase por
 * clase, qué mirar y con qué puntaje. Y en Educación Física la calificación
 * terminaba saliendo sólo de la ejecución, así que el estudiante que dibuja
 * bien la cancha o explica las reglas no tenía dónde demostrarlo (lo planteó el
 * usuario, 2026-09-23).
 *
 * Aquí cada producto dice TRES cosas: qué hace el estudiante, dónde queda
 * (cancha o cuaderno) y cómo se cuenta (conteo, cotejo o tres niveles). Eso es
 * lo que se imprime en la hoja del día y lo que después suma a su dimensión.
 *
 * El catálogo empieza por Educación Física de Primaria —el área del usuario, y
 * la que peor resuelta estaba— con una base común para las demás. Ser 10 ·
 * Saber 45 · Hacer 40 (RM 0001/2026): la dimensión de cada producto decide a
 * qué columna del registro va.
 */

/** Ciclos de Primaria, como los usa el catálogo de actividades. */
export const CICLOS = [
  { id: 1, grados: [1, 2], nombre: '1° y 2°' },
  { id: 2, grados: [3, 4], nombre: '3° y 4°' },
  { id: 3, grados: [5, 6], nombre: '5° y 6°' },
]

export const cicloDeGrado = (grado) => {
  const n = Number(String(grado ?? '').match(/\d+/)?.[0])
  return CICLOS.find((c) => c.grados.includes(n))?.id ?? 2
}

/** Cómo se marca cada producto en la hoja y en la app. */
export const MEDICIONES = {
  conteo: { etiqueta: 'Cuántas logra', ejemplo: '7 de 10' },
  cotejo: { etiqueta: 'Sí · En proceso · No', ejemplo: 'Sí' },
  niveles: { etiqueta: '1, 2 o 3', ejemplo: '2' },
}

/**
 * Educación Física de Primaria. Mitad cancha, mitad cuaderno.
 * `temas` es opcional: cuando el tema del día casa, ese producto sube al frente.
 */
const EDUCACION_FISICA = [
  // ── Hacer · cancha ────────────────────────────────────────────────────────
  {
    id: 'ef-voleo',
    dimension: 'hacer',
    donde: 'cancha',
    titulo: 'Voleo de dedos',
    consigna: 'Ejecuta 10 voleos de dedos seguidos sin que caiga el balón.',
    medicion: 'conteo',
    meta: 10,
    ciclos: [2, 3],
    temas: /v[oó]ley|voleibol|voleo|saque|bloqueo/i,
  },
  {
    id: 'ef-saque',
    dimension: 'hacer',
    donde: 'cancha',
    titulo: 'Saque bajo',
    consigna: 'Realiza 10 saques bajos; cuenta los que pasan la red dentro de la cancha.',
    medicion: 'conteo',
    meta: 10,
    ciclos: [2, 3],
    temas: /v[oó]ley|voleibol|saque/i,
  },
  {
    id: 'ef-conduccion',
    dimension: 'hacer',
    donde: 'cancha',
    titulo: 'Conducción del balón',
    consigna: 'Conduce el balón por el circuito de conos sin perderlo; cuenta los conos superados.',
    medicion: 'conteo',
    meta: 8,
    ciclos: [1, 2, 3],
    temas: /f[uú]tbol|futsal|sal[oó]n|conducci|dribl|regate|b[aá]squet|balonmano/i,
  },
  {
    id: 'ef-pase',
    dimension: 'hacer',
    donde: 'cancha',
    titulo: 'Pases en pareja',
    consigna: 'Con tu pareja, completa 10 pases seguidos sin que el balón toque el suelo.',
    medicion: 'conteo',
    meta: 10,
    ciclos: [1, 2, 3],
    temas: /pase|f[uú]tbol|b[aá]squet|balonmano|v[oó]ley|voleibol/i,
  },
  {
    id: 'ef-tiro',
    dimension: 'hacer',
    donde: 'cancha',
    titulo: 'Tiro al arco o al aro',
    consigna: 'Realiza 10 intentos al arco o al aro; cuenta los que entran.',
    medicion: 'conteo',
    meta: 10,
    ciclos: [2, 3],
    temas: /f[uú]tbol|b[aá]squet|tiro|encest|arco|gol/i,
  },
  {
    id: 'ef-circuito',
    dimension: 'hacer',
    donde: 'cancha',
    titulo: 'Circuito de habilidades',
    consigna: 'Completa las estaciones del circuito (saltar, correr, esquivar, lanzar).',
    medicion: 'conteo',
    meta: 5,
    ciclos: [1, 2, 3],
  },
  {
    id: 'ef-salto',
    dimension: 'hacer',
    donde: 'cancha',
    titulo: 'Saltos con coordinación',
    consigna: 'Salta la cuerda 10 veces seguidas manteniendo el ritmo.',
    medicion: 'conteo',
    meta: 10,
    ciclos: [1, 2],
    temas: /salto|cuerda|coordinaci|ritmo|gimnas/i,
  },
  {
    id: 'ef-equilibrio',
    dimension: 'hacer',
    donde: 'cancha',
    titulo: 'Equilibrio y postura',
    consigna: 'Recorre la línea manteniendo el equilibrio y sostén la postura 10 segundos.',
    medicion: 'cotejo',
    ciclos: [1, 2],
    temas: /equilibri|postura|gimnas|psicomotr/i,
  },
  {
    id: 'ef-partido',
    dimension: 'hacer',
    donde: 'cancha',
    titulo: 'Aplica la regla en el juego',
    consigna: 'En el mini partido, aplica la regla trabajada hoy sin que el maestro la recuerde.',
    medicion: 'cotejo',
    ciclos: [2, 3],
    temas: /partido|torneo|juego|regla|t[aá]ctic|sistema/i,
  },
  {
    id: 'ef-rutina',
    dimension: 'hacer',
    donde: 'cancha',
    titulo: 'Rutina en grupo',
    consigna: 'Con tu grupo, arma y presenta una rutina corta con lo trabajado.',
    medicion: 'niveles',
    ciclos: [2, 3],
    temas: /rutina|danza|gimnas|expresi|coreograf/i,
  },
  {
    id: 'ef-calentamiento',
    dimension: 'hacer',
    donde: 'cancha',
    titulo: 'Dirige el calentamiento',
    consigna: 'Dirige a tu grupo en tres ejercicios de calentamiento, nombrando la parte del cuerpo.',
    medicion: 'niveles',
    ciclos: [2, 3],
    temas: /calentamiento|preparaci|cuerpo/i,
  },
  {
    id: 'ef-ajedrez-mov',
    dimension: 'hacer',
    donde: 'cancha',
    titulo: 'Mueve las piezas',
    consigna: 'Mueve correctamente la pieza del día en 5 jugadas propuestas.',
    medicion: 'conteo',
    meta: 5,
    ciclos: [2, 3],
    temas: /ajedrez|pieza|caballo|alfil|torre|peón|peon/i,
  },

  // ── Saber · cuaderno ──────────────────────────────────────────────────────
  {
    id: 'ef-cuaderno-reglas',
    dimension: 'saber',
    donde: 'cuaderno',
    titulo: 'Ficha de reglas',
    consigna: 'Escribe en tu cuaderno 5 reglas del deporte de hoy, con un dibujo que explique una.',
    medicion: 'conteo',
    meta: 5,
    ciclos: [2, 3],
    temas: /regla|deporte|partido|torneo/i,
  },
  {
    id: 'ef-cuaderno-cancha',
    dimension: 'saber',
    donde: 'cuaderno',
    titulo: 'Dibuja y rotula la cancha',
    consigna: 'Dibuja la cancha en tu cuaderno y rotula sus zonas y medidas.',
    medicion: 'niveles',
    ciclos: [2, 3],
    temas: /cancha|campo|zona|posici|sistema|t[aá]ctic|v[oó]ley|f[uú]tbol|b[aá]squet/i,
  },
  {
    id: 'ef-cuaderno-pasos',
    dimension: 'saber',
    donde: 'cuaderno',
    titulo: 'Los pasos de la técnica',
    consigna: 'Escribe con tus palabras los 3 pasos de la técnica de hoy, en orden.',
    medicion: 'conteo',
    meta: 3,
    ciclos: [1, 2, 3],
  },
  {
    id: 'ef-cuaderno-dibujo',
    dimension: 'saber',
    donde: 'cuaderno',
    titulo: 'Dibujo del movimiento',
    consigna: 'Dibuja en tu cuaderno el movimiento que practicamos y señala qué parte del cuerpo trabaja.',
    medicion: 'niveles',
    ciclos: [1, 2],
  },
  {
    id: 'ef-cuaderno-pulsaciones',
    dimension: 'saber',
    donde: 'cuaderno',
    titulo: 'Tabla de pulsaciones',
    consigna: 'Anota tus pulsaciones antes y después de la actividad y explica la diferencia.',
    medicion: 'niveles',
    ciclos: [3],
    temas: /resistencia|condici|pulsaci|coraz[oó]n|salud|aer[oó]bic/i,
  },
  {
    id: 'ef-cuaderno-higiene',
    dimension: 'saber',
    donde: 'cuaderno',
    titulo: 'Cuidado del cuerpo',
    consigna: 'Escribe 3 hábitos de higiene o hidratación que debes cumplir al hacer deporte.',
    medicion: 'conteo',
    meta: 3,
    ciclos: [1, 2, 3],
    temas: /higien|salud|cuerpo|aliment|hidrat|postur/i,
  },
  {
    id: 'ef-cuaderno-crucigrama',
    dimension: 'saber',
    donde: 'cuaderno',
    titulo: 'Palabras del deporte',
    consigna: 'Completa la lista de 6 palabras del deporte de hoy con su significado.',
    medicion: 'conteo',
    meta: 6,
    ciclos: [2, 3],
  },
  {
    id: 'ef-cuaderno-medidas',
    dimension: 'saber',
    donde: 'cuaderno',
    titulo: 'Mi ficha personal',
    consigna: 'Registra tu peso, talla y una marca personal, y compárala con la del mes pasado.',
    medicion: 'niveles',
    ciclos: [2, 3],
    temas: /medida|peso|talla|marca|evaluaci[oó]n inicial|diagn[oó]stic/i,
  },
  {
    id: 'ef-cuaderno-explica',
    dimension: 'saber',
    donde: 'cuaderno',
    titulo: 'Explica a un compañero',
    consigna: 'Explica en voz alta la técnica del día a un compañero, usando tus propias palabras.',
    medicion: 'niveles',
    ciclos: [1, 2, 3],
  },

  // ── Ser · observable en la clase ──────────────────────────────────────────
  {
    id: 'ef-juego-limpio',
    dimension: 'ser',
    donde: 'cancha',
    titulo: 'Juego limpio',
    consigna: 'Respeta las reglas, acepta el resultado y no se burla de sus compañeros.',
    medicion: 'cotejo',
    ciclos: [1, 2, 3],
  },
  {
    id: 'ef-material',
    dimension: 'ser',
    donde: 'cancha',
    titulo: 'Cuida el material',
    consigna: 'Usa bien el material, lo devuelve y ayuda a guardarlo.',
    medicion: 'cotejo',
    ciclos: [1, 2, 3],
  },
  {
    id: 'ef-coopera',
    dimension: 'ser',
    donde: 'cancha',
    titulo: 'Coopera con su equipo',
    consigna: 'Anima, pasa el balón y ayuda a quien le cuesta.',
    medicion: 'cotejo',
    ciclos: [1, 2, 3],
  },
  {
    id: 'ef-uniforme',
    dimension: 'ser',
    donde: 'cancha',
    titulo: 'Viene preparado',
    consigna: 'Trae su ropa deportiva, su agua y llega a tiempo a la clase.',
    medicion: 'cotejo',
    ciclos: [1, 2, 3],
  },
]

/** Base para las demás áreas, para que la hoja del día nunca salga vacía. */
const COMUNES = [
  {
    id: 'gen-cuaderno',
    dimension: 'saber',
    donde: 'cuaderno',
    titulo: 'Trabajo del cuaderno',
    consigna: 'Resuelve en tu cuaderno la actividad del tema de hoy.',
    medicion: 'niveles',
    ciclos: [1, 2, 3],
  },
  {
    id: 'gen-practica',
    dimension: 'hacer',
    donde: 'aula',
    titulo: 'Práctica de la clase',
    consigna: 'Aplica lo trabajado hoy en la actividad propuesta.',
    medicion: 'niveles',
    ciclos: [1, 2, 3],
  },
  {
    id: 'gen-participa',
    dimension: 'ser',
    donde: 'aula',
    titulo: 'Participa y respeta',
    consigna: 'Participa, escucha a sus compañeros y cuida el material.',
    medicion: 'cotejo',
    ciclos: [1, 2, 3],
  },
]

const ES_EDUCACION_FISICA = /educaci[oó]n f[ií]sica|deport|recreaci/i

/** El catálogo que corresponde al área (por ahora, Educación Física o el común). */
export function catalogoDeArea(area) {
  return ES_EDUCACION_FISICA.test(String(area ?? '')) ? [...EDUCACION_FISICA, ...COMUNES] : COMUNES
}

const puntua = (p, tema) => {
  let n = 0
  if (p.temas && tema && p.temas.test(tema)) n += 10 // habla del tema del día
  if (p.donde === 'cuaderno') n += 1 // desempata a favor de lo que queda escrito
  return n
}

/**
 * Los productos sugeridos para UNA clase: uno de Hacer, uno de Saber y uno de
 * Ser. Se prefiere el que habla del tema del día; si ninguno casa, entra el
 * primero del ciclo. El maestro puede cambiarlos.
 *
 * `usados` (ids de las clases anteriores del mes) evita repetir lo mismo las
 * cuatro semanas: un mes entero marcando «voleo de dedos» no evalúa nada nuevo.
 */
export function productosParaClase({ area, grado, tema, usados = [] } = {}) {
  const ciclo = cicloDeGrado(grado)
  const delCiclo = catalogoDeArea(area).filter((p) => p.ciclos.includes(ciclo))
  return ['hacer', 'saber', 'ser'].map((dimension) => {
    const dela = delCiclo.filter((p) => p.dimension === dimension)
    const nuevos = dela.filter((p) => !usados.includes(p.id))
    const lista = nuevos.length ? nuevos : dela
    return [...lista].sort((a, b) => puntua(b, tema) - puntua(a, tema))[0] ?? null
  })
}

/** Cómo se rotula la casilla del producto en la hoja impresa. */
export function comoSeMarca(producto) {
  if (!producto) return ''
  if (producto.medicion === 'conteo') return `de ${producto.meta}`
  if (producto.medicion === 'cotejo') return 'S / P / N'
  return '1 · 2 · 3'
}
