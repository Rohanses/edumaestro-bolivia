/**
 * DIAGRAMAS DEL ÁREA: la cancha, el pentagrama, la digitación del instrumento.
 *
 * POR QUÉ ESTO Y NO ICONOS. Un dibujito de un balón no enseña nada; una cancha
 * con sus zonas, sí. En Educación Física se trabaja sobre el campo de juego y
 * las posiciones, y en Música sobre el pentagrama y la digitación: son los
 * apoyos visuales propios de cada área, los mismos que usan los diagnósticos
 * oficiales («PINTA SOLO LA CLAVE DE SOL», y en 12 de 38 documentos aparece el
 * instrumento y su ejecución).
 *
 * Y POR QUÉ VECTORIAL. Un diagrama es geometría: sale nítido a cualquier
 * tamaño, pesa bytes —estas hojas se mandan por WhatsApp—, se puede dejar hueco
 * para que el niño lo colorée y no depende de ningún archivo que pueda faltar.
 *
 * Cada diagrama declara además sus PUNTOS de anclaje: son los que la dinámica
 * de «señala en el dibujo» usa para poner las casillas, así el dato de la
 * actividad no repite coordenadas que el dibujo ya conoce.
 */

import { DEPARTAMENTOS, PROPORCION_BOLIVIA } from './mapaBolivia.js'

const TRAZO = [51, 65, 85]
const SUAVE = [148, 163, 184]

/**
 * Los helpers de trazo.
 *
 * jsPDF no dibuja arcos, así que se aproximan por segmentos. La clave está en
 * ENTREGARLOS COMO UN SOLO PATH (`doc.lines`) y no como líneas sueltas: con
 * `doc.line` cada segmento lleva su propio remate y la curva sale con dientes
 * de sierra, que a 6× de zoom se ven como pelos.
 */
const puntosArco = (cx, cy, r, a0, a1, pasos = 28) =>
  Array.from({ length: pasos + 1 }, (_, i) => {
    const a = a0 + ((a1 - a0) * i) / pasos
    return [cx + r * Math.cos(a), cy + r * Math.sin(a)]
  })

/** Espiral: el radio crece con el ángulo. Es la base de la clave de sol. */
const puntosEspiral = (cx, cy, r0, r1, a0, a1, pasos = 44) =>
  Array.from({ length: pasos + 1 }, (_, i) => {
    const t = i / pasos
    const a = a0 + (a1 - a0) * t
    const r = r0 + (r1 - r0) * t
    return [cx + r * Math.cos(a), cy + r * Math.sin(a)]
  })

/** Curva cuadrática discretizada, para tallos y rabos. */
const puntosCurva = (p0, p1, p2, pasos = 16) =>
  Array.from({ length: pasos + 1 }, (_, i) => {
    const t = i / pasos
    const u = 1 - t
    return [
      u * u * p0[0] + 2 * u * t * p1[0] + t * t * p2[0],
      u * u * p0[1] + 2 * u * t * p1[1] + t * t * p2[1],
    ]
  })

/** Dibuja una lista de puntos como un trazo único. */
function trazar(doc, puntos, cerrado = false) {
  if (puntos.length < 2) return
  const rel = puntos.slice(1).map((p, i) => [p[0] - puntos[i][0], p[1] - puntos[i][1]])
  doc.lines(rel, puntos[0][0], puntos[0][1], [1, 1], 'S', cerrado)
}

/** Arco suelto, ya como path único. */
const arco = (doc, cx, cy, r, a0, a1, pasos = 28) =>
  trazar(doc, puntosArco(cx, cy, r, a0, a1, pasos))

/**
 * Media cancha de básquet, que es la vista con la que se enseña: entera y en
 * una hoja A4 las zonas quedan demasiado chicas para colorearlas.
 */
function canchaBasquet(doc, x, y, w, h) {
  const anchoZona = w * 0.32
  const largoZona = h * 0.36
  doc.setDrawColor(...TRAZO)
  doc.setLineWidth(0.7)
  doc.rect(x, y, w, h)

  // Tablero y aro, arriba al centro.
  doc.setLineWidth(1)
  doc.line(x + w / 2 - w * 0.09, y + 1.5, x + w / 2 + w * 0.09, y + 1.5)
  doc.circle(x + w / 2, y + 3.6, 2.1, 'S')

  // Zona de tiro libre (la «botella») y su semicírculo.
  doc.setLineWidth(0.7)
  doc.rect(x + w / 2 - anchoZona / 2, y, anchoZona, largoZona)
  arco(doc, x + w / 2, y + largoZona, anchoZona / 2, Math.PI, 0)

  // Línea de tres puntos: dos rectas y el arco que las une.
  const r3 = w * 0.40
  const rectaHasta = y + h * 0.16
  doc.line(x + w / 2 - r3, y, x + w / 2 - r3, rectaHasta)
  doc.line(x + w / 2 + r3, y, x + w / 2 + r3, rectaHasta)
  arco(doc, x + w / 2, rectaHasta, r3, Math.PI, 0)

  // Medio campo, al fondo.
  doc.setLineDashPattern([1.2, 1.2], 0)
  doc.setDrawColor(...SUAVE)
  doc.line(x, y + h, x + w, y + h)
  doc.setLineDashPattern([], 0)
}

/** Las cinco figuras que se leen en Primaria, con su duración en pulsos. */
const FIGURAS_MUSICALES = [
  { clave: 'redonda', nombre: 'redonda', pulsos: 4 },
  { clave: 'blanca', nombre: 'blanca', pulsos: 2 },
  { clave: 'negra', nombre: 'negra', pulsos: 1 },
  { clave: 'corchea', nombre: 'corchea', pulsos: 0.5 },
]

/** Una figura musical suelta, centrada en (cx, cy). `alto` es el de la cabeza. */
export function dibujarFiguraMusical(doc, clave, cx, cy, alto = 3) {
  const rx = alto * 0.62
  const ry = alto * 0.45
  doc.setDrawColor(...TRAZO)
  doc.setFillColor(...TRAZO)
  doc.setLineWidth(0.5)

  const hueca = clave === 'redonda' || clave === 'blanca'
  doc.ellipse(cx, cy, rx, ry, hueca ? 'S' : 'F')
  if (clave === 'redonda') return

  // La plica va a la derecha de la cabeza y hacia arriba, como se escribe.
  const xp = cx + rx
  const yp = cy - alto * 2.6
  doc.setLineWidth(0.6)
  doc.line(xp, cy, xp, yp)
  if (clave === 'corchea') {
    // El corchete: una banderita, no una raya.
    doc.lines([[alto * 0.9, alto * 0.5], [-alto * 0.9, alto * 0.5]], xp, yp, [1, 1], 'F', true)
  }
}

/**
 * La clave de sol, en UN trazo continuo.
 *
 * El dibujo más difícil del repertorio, y el que el diagnóstico oficial pide
 * pintar («PINTA SOLO LA CLAVE DE SOL»). Tres intentos enseñaron lo que hacía
 * falta: (1) su parte de abajo no es un círculo sino una ESPIRAL, (2) el rabo,
 * la espiral, el tallo y el bucle de arriba son la MISMA línea —dibujarlos por
 * separado deja trazos desconectados que no se leen— y (3) todo va en un solo
 * path, o los segmentos sacan dientes de sierra.
 *
 * `y` es la línea superior del pentagrama y `paso` la distancia entre líneas.
 */
function claveDeSol(doc, x, y, paso) {
  const sol = y + paso * 3 // la segunda línea desde abajo: la nota sol
  doc.setDrawColor(...TRAZO)
  doc.setLineWidth(0.75)
  doc.setLineJoin('round')
  doc.setLineCap('round')

  const cima = y - paso * 1.1
  // Espiral: del centro hacia fuera, vuelta y media, y sale por arriba.
  const esp = puntosEspiral(x, sol, paso * 0.1, paso * 1.15, Math.PI * 0.6, -Math.PI * 1.3)
  const fin = esp[esp.length - 1]
  // Tallo: sigue subiendo desde donde acabó la espiral.
  const tallo = puntosCurva(fin, [x + paso * 0.95, sol - paso * 2.2], [x + paso * 0.1, cima])
  // Bucle de arriba: cierra a la izquierda del tallo.
  const bucle = puntosArco(x - paso * 0.3, cima + paso * 0.42, paso * 0.44, -Math.PI * 0.35, Math.PI * 1.1, 22)
  // Rabo: baja del centro de la espiral y termina en gancho.
  const rabo = puntosCurva(
    esp[0],
    [x + paso * 0.55, sol + paso * 2.1],
    [x - paso * 1.05, sol + paso * 2.9],
  )

  // El orden importa: rabo → espiral → tallo → bucle es el recorrido real del
  // trazo, y así las uniones caen donde deben.
  trazar(doc, [...rabo.slice().reverse(), ...esp, ...tallo, ...bucle])
  doc.setLineJoin('miter')
  doc.setLineCap('butt')
}

/** Pentagrama con su clave; `notas` coloca cabezas en los grados que se pidan. */
function pentagrama(doc, x, y, w, h, opciones = {}) {
  const paso = h / 4
  doc.setDrawColor(...TRAZO)
  doc.setLineWidth(0.5)
  for (let i = 0; i < 5; i++) doc.line(x, y + i * paso, x + w, y + i * paso)
  if (opciones.clave !== false) claveDeSol(doc, x + paso * 2.2, y, paso)

  // Compás: la doble barra final, para que se lea como una frase musical.
  doc.setLineWidth(0.9)
  doc.line(x + w - 1.2, y, x + w - 1.2, y + h)
  doc.line(x + w, y, x + w, y + h)

  // Las notas van por GRADO (0 = primera línea de abajo, 1 = primer espacio…).
  for (const n of opciones.notas ?? []) {
    const cy = y + h - (n.grado * paso) / 2
    dibujarFiguraMusical(doc, n.figura ?? 'negra', x + w * n.x, cy, paso * 0.72)
  }
}

/**
 * Quena: seis agujeros al frente y uno atrás. El agujero NEGRO está tapado y el
 * blanco libre, que es como se enseña la digitación en cualquier método.
 */
function quena(doc, x, y, w, h, opciones = {}) {
  const tapados = new Set(opciones.tapados ?? [])
  const cx = x + w / 2
  doc.setDrawColor(...TRAZO)
  doc.setLineWidth(0.7)
  doc.setFillColor(255, 255, 255)
  doc.roundedRect(cx - w * 0.13, y, w * 0.26, h, w * 0.13, w * 0.13, 'FD')
  // La embocadura, arriba.
  doc.line(cx - w * 0.13, y + h * 0.06, cx + w * 0.13, y + h * 0.06)

  const primero = y + h * 0.22
  const ultimo = y + h * 0.82
  for (let i = 0; i < 6; i++) {
    const cy = primero + ((ultimo - primero) * i) / 5
    doc.setFillColor(...(tapados.has(i + 1) ? TRAZO : [255, 255, 255]))
    doc.circle(cx, cy, w * 0.075, 'FD')
    doc.setFontSize(6)
    doc.setTextColor(...SUAVE)
    doc.text(String(i + 1), cx + w * 0.17, cy + 0.8)
  }
  // El agujero posterior, el del pulgar: se dibuja al lado y se rotula.
  doc.setFillColor(...(tapados.has(7) ? TRAZO : [255, 255, 255]))
  doc.circle(cx - w * 0.28, primero + (ultimo - primero) * 0.2, w * 0.06, 'FD')
  doc.setFontSize(5.5)
  doc.text('atrás', cx - w * 0.42, primero + (ultimo - primero) * 0.2 + 3)
}

/**
 * El mapa de Bolivia con sus nueve departamentos.
 *
 * Es el dibujo que más temas sirve de todo Primaria: 306 de Ciencias Sociales
 * hablan de departamentos, regiones, pisos ecológicos o límites, y hasta ahora
 * sólo podían preguntarse con texto. Un mapa que el niño colorea y señala es
 * exactamente el material con el que se enseña esta área.
 *
 * El contorno NO se dibuja a ojo: sale de los límites oficiales, simplificado
 * (ver `mapaBolivia.js`). Un mapa inventado se lo caza cualquier maestro de
 * Sociales, y esto se entrega firmado.
 */
function mapaBolivia(doc, x, y, w, h, { rotulados = [], nombresVisibles = true } = {}) {
  const escala = ([px, py]) => [x + px * w, y + py * h]

  doc.setDrawColor(...TRAZO)
  doc.setLineWidth(0.55)
  // Sin la unión redondeada, cada vértice cerrado del contorno dispara su
  // remate en punta y la frontera sale con dientes de sierra: se vio en el
  // primer tiro, sobre todo entre La Paz y Beni.
  doc.setLineJoin('round')
  doc.setLineCap('round')
  for (const dep of Object.values(DEPARTAMENTOS)) {
    trazar(doc, dep.contorno.map(escala), true)
  }
  doc.setLineJoin('miter')
  doc.setLineCap('butt')

  if (!nombresVisibles) return
  doc.setFont('helvetica', 'bold')
  doc.setTextColor(...TRAZO)
  for (const [clave, dep] of Object.entries(DEPARTAMENTOS)) {
    if (rotulados.length > 0 && !rotulados.includes(clave)) continue
    // El nombre no va en el centro geométrico sino donde el departamento es
    // más ancho: el centroide de Chuquisaca cae en su parte estrecha y el
    // rótulo quedaba reducido a una «C».
    const [cx, cy] = escala(dep.rotulo ?? dep.centro)
    const disponible = w * (dep.anchoRel ?? 0.2)
    let tam = 6.5
    doc.setFontSize(tam)
    while (tam > 4.5 && doc.getTextWidth(dep.nombre) > disponible) {
      tam -= 0.5
      doc.setFontSize(tam)
    }
    const texto = doc.getTextWidth(dep.nombre) > disponible ? dep.nombre[0] : dep.nombre
    doc.text(texto, cx, cy + tam * 0.12, { align: 'center' })
  }
}

// Los primarios y el sector que ocupan. Entre dos primarios va siempre el
// secundario que sale de mezclarlos: es lo que hace resoluble la hoja sin haber
// memorizado nada.
const PRIMARIOS = [
  { nombre: 'ROJO', sector: 0 },
  { nombre: 'AMARILLO', sector: 2 },
  { nombre: 'AZUL', sector: 4 },
]

/**
 * Círculo cromático de seis sectores, con los tres primarios rotulados y los
 * tres secundarios en blanco.
 *
 * Es como se enseña y como se puede resolver: el niño deduce que en el hueco
 * entre ROJO y AMARILLO va el naranja porque los tiene a los lados, no porque
 * se lo sepa de memoria. Da servicio a nueve temas del catálogo de Primaria
 * («El círculo cromático y las sensaciones del color», «Obtención de los
 * colores del círculo cromático», «Saturación del color»…).
 */
function circuloCromatico(doc, x, y, w, h, { sinRotulos = false } = {}) {
  const cx = x + w / 2
  const cy = y + h / 2
  const R = Math.min(w, h) * 0.46
  const r = R * 0.4
  const paso = Math.PI / 3

  doc.setDrawColor(...TRAZO)
  doc.setLineWidth(0.7)
  doc.circle(cx, cy, R, 'S')
  doc.circle(cx, cy, r, 'S')

  // Los radios van en el BORDE de cada sector —a medio paso de su centro—; si
  // fueran por el centro, la raya partiría el rótulo en dos.
  for (let i = 0; i < 6; i++) {
    const a = -Math.PI / 2 + paso * (i + 0.5)
    doc.line(cx + r * Math.cos(a), cy + r * Math.sin(a), cx + R * Math.cos(a), cy + R * Math.sin(a))
  }

  if (sinRotulos) return
  doc.setFont('helvetica', 'bold')
  doc.setFontSize(7.5)
  doc.setTextColor(...TRAZO)
  const rm = (R + r) / 2
  for (const { nombre, sector } of PRIMARIOS) {
    const a = -Math.PI / 2 + paso * sector
    // El +0.9 centra la línea de texto en el anillo: jsPDF ancla en la base.
    doc.text(nombre, cx + rm * Math.cos(a), cy + rm * Math.sin(a) + 0.9, { align: 'center' })
  }
}

// ── El repertorio ───────────────────────────────────────────────────────────
const DIAGRAMAS = {
  canchaBasquet: {
    dibujar: canchaBasquet,
    proporcion: 0.85,
    anchoRel: 0.5, // alto = ancho × proporción
    // Dónde caen las casillas de «señala en el dibujo», en coordenadas
    // relativas al recuadro del diagrama. Viven aquí y no en la actividad
    // porque son del dibujo: si la cancha cambia, cambian con ella.
    puntos: [
      { nombre: 'el aro', x: 0.66, y: 0.05 },
      { nombre: 'la zona de tiro libre', x: 0.5, y: 0.26 },
      { nombre: 'la línea de tres puntos', x: 0.11, y: 0.14 },
      { nombre: 'el medio campo', x: 0.78, y: 0.97 },
    ],
  },
  pentagrama: {
    dibujar: pentagrama,
    proporcion: 0.3,
    anchoRel: 0.82,
    puntos: [
      { nombre: 'la clave de sol', x: 0.14, y: 0.52 },
      { nombre: 'la primera línea', x: 0.3, y: 1 },
      { nombre: 'el cuarto espacio', x: 0.5, y: 0.12 },
      { nombre: 'la doble barra final', x: 0.96, y: 0.5 },
    ],
  },
  mapaBolivia: {
    dibujar: mapaBolivia,
    proporcion: PROPORCION_BOLIVIA,
    anchoRel: 0.46,
    // Los cuatro que un niño de Primaria ubica primero, repartidos por el país
    // para que las casillas no se amontonen. Salen del centro de cada
    // departamento, que el propio mapa ya conoce.
    puntos: [
      { nombre: 'La Paz', x: DEPARTAMENTOS.lapaz.centro[0], y: DEPARTAMENTOS.lapaz.centro[1] },
      { nombre: 'Beni', x: DEPARTAMENTOS.beni.centro[0], y: DEPARTAMENTOS.beni.centro[1] },
      {
        nombre: 'Santa Cruz',
        x: DEPARTAMENTOS.santacruz.centro[0],
        y: DEPARTAMENTOS.santacruz.centro[1],
      },
      { nombre: 'Tarija', x: DEPARTAMENTOS.tarija.centro[0], y: DEPARTAMENTOS.tarija.centro[1] },
    ],
  },
  circuloCromatico: {
    dibujar: circuloCromatico,
    proporcion: 1,
    anchoRel: 0.4,
    // Los tres secundarios, en el centro de su anillo. El radio medio es
    // 0.322·w (entre 0.46·w y 0.184·w), y de ahí salen estos relativos.
    puntos: [
      { nombre: 'el color NARANJA', x: 0.779, y: 0.339 },
      { nombre: 'el color VERDE', x: 0.5, y: 0.822 },
      { nombre: 'el color VIOLETA', x: 0.221, y: 0.339 },
    ],
  },
  quena: {
    dibujar: quena,
    proporcion: 2.4,
    anchoRel: 0.16,
    puntos: [
      { nombre: 'la embocadura', x: 0.5, y: 0.06 },
      { nombre: 'el primer agujero', x: 0.5, y: 0.22 },
      { nombre: 'el agujero del pulgar', x: 0.22, y: 0.34 },
      { nombre: 'el sexto agujero', x: 0.5, y: 0.82 },
    ],
  },
}

export const FIGURAS_MUSICALES_LISTA = FIGURAS_MUSICALES

/** ¿Existe ese diagrama? Lo usa el generador para no pedir lo que no hay. */
export const hayDiagrama = (nombre) => Boolean(DIAGRAMAS[nombre])

// Ningún diagrama puede pasar de aquí: por encima, una sola actividad se come
// la hoja y el maestro paga una fotocopia por ejercicio.
const ALTO_MAX = 92

/**
 * Ancho con el que se dibuja el diagrama dentro de un ancho útil.
 * Cada uno declara la fracción que le sienta —una cancha se ve bien a media
 * hoja, una quena a un sexto— y si aun así se pasa de alto, se reduce.
 */
export function anchoDiagrama(nombre, anchoUtil, tope = 1) {
  const d = DIAGRAMAS[nombre]
  if (!d) return 0
  const ancho = anchoUtil * Math.min(d.anchoRel ?? 0.6, tope)
  const alto = ancho * d.proporcion
  return alto > ALTO_MAX ? ALTO_MAX / d.proporcion : ancho
}

/** Alto que ocupará el diagrama para un ancho dado. */
export const altoDiagrama = (nombre, ancho) =>
  ancho * (DIAGRAMAS[nombre]?.proporcion ?? 0.6)

/** Los puntos que se pueden señalar en ese diagrama. */
export const puntosDiagrama = (nombre) => DIAGRAMAS[nombre]?.puntos ?? []

/** Dibuja el diagrama en el recuadro dado y devuelve su alto real. */
export function dibujarDiagrama(doc, nombre, x, y, ancho, opciones = {}) {
  const d = DIAGRAMAS[nombre]
  if (!d) return 0
  const alto = altoDiagrama(nombre, ancho)
  d.dibujar(doc, x, y, ancho, alto, opciones)
  return alto
}
