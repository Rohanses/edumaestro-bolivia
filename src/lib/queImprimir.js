/**
 * Qué se imprime del cuaderno: cada parte se elige por separado (pedido del
 * usuario, 08-10-2026: «que se pueda seleccionar qué queremos imprimir»).
 *
 * POR QUÉ. Las opciones vivían escondidas en «Más opciones» y la portada, el
 * registro y el centralizador salían siempre; los PDC, las guías y las
 * evaluaciones iban todos juntos o ninguno, y el cuadernillo se bajaba aparte
 * mes por mes. Ahora todo sale en UNA descarga con lo que se marque.
 *
 * Las claves son las de `config` del cuaderno: lo que ya estaba guardado
 * (conHorario, conAvance…) se respeta. Una clave sin valor toma su valor por
 * defecto, y el viejo «conAnexos: false» apaga todo lo del grupo «pdc».
 */
export const PARTES = [
  // ── El cuaderno ──
  { clave: 'conPortada', grupo: 'cuaderno', etiqueta: 'Portada y datos del cuaderno', porDefecto: true },
  { clave: 'conHorario', grupo: 'cuaderno', etiqueta: 'Horario', porDefecto: true },
  { clave: 'conFiliacion', grupo: 'cuaderno', etiqueta: 'Filiación de estudiantes', porDefecto: false },
  {
    clave: 'conRegistro',
    grupo: 'cuaderno',
    etiqueta: 'Registro de evaluación (asistencia y notas)',
    porDefecto: true,
  },
  // En el Excel la autoevaluación es una columna del registro: la hoja aparte es del PDF.
  { clave: 'conAutoevaluacion', grupo: 'cuaderno', etiqueta: 'Autoevaluación (en la misma hoja del registro)', porDefecto: true, soloPdf: true },
  { clave: 'conCentralizador', grupo: 'cuaderno', etiqueta: 'Centralizador de los trimestres', porDefecto: true },
  { clave: 'conAvance', grupo: 'cuaderno', etiqueta: 'Avance de contenidos', porDefecto: true, conPdc: true },
  {
    clave: 'conClases',
    grupo: 'cuaderno',
    etiqueta: 'Una hoja por clase (plan del día y lista)',
    porDefecto: true,
    conPdc: true,
    soloPdf: true,
  },
  // Sólo sale si hubo alguna clase extra en el trimestre (08-11-2026).
  { clave: 'conClasesExtra', grupo: 'cuaderno', etiqueta: 'Clases y actividades fuera de horario (si hubo)', porDefecto: true },
  // ── De tus PDC (van al final, trimestre por trimestre) ──
  { clave: 'anexoPdc', grupo: 'pdc', etiqueta: 'Los PDC elegidos', porDefecto: true, conPdc: true },
  { clave: 'anexoGuias', grupo: 'pdc', etiqueta: 'Guía del maestro de cada mes', porDefecto: true, conPdc: true },
  {
    clave: 'anexoCuadernillo',
    grupo: 'pdc',
    etiqueta: 'Cuadernillo del estudiante (para fotocopiar)',
    porDefecto: false,
    conPdc: true,
  },
  {
    clave: 'anexoEvaluaciones',
    grupo: 'pdc',
    etiqueta: 'Evaluación de cada PDC (con clave y planilla)',
    porDefecto: true,
    conPdc: true,
  },
  { clave: 'anexoFinal', grupo: 'pdc', etiqueta: 'Evaluación final del trimestre', porDefecto: true, conPdc: true },
  { clave: 'anexoProyecto', grupo: 'pdc', etiqueta: 'Proyecto de demostración', porDefecto: true, conPdc: true },
]

// Lo que se llena o se modifica va en el PDF y en el Excel (con fórmulas); los
// PDC, las guías, el cuadernillo y las evaluaciones, sólo en el PDF (usuario,
// 08-10-2026).
export const GRUPOS = [
  { id: 'cuaderno', titulo: 'El cuaderno', archivos: 'PDF y Excel' },
  { id: 'pdc', titulo: 'De tus PDC (al final, trimestre por trimestre)', archivos: 'Sólo PDF' },
]

const porClave = Object.fromEntries(PARTES.map((p) => [p.clave, p]))

/** ¿Va esta parte? Lo que el maestro marcó o, si nunca lo tocó, su valor por defecto. */
export function elegido(config = {}, clave) {
  const parte = porClave[clave]
  if (!parte) return false
  const valor = config?.[clave]
  if (valor !== undefined && valor !== null) return Boolean(valor)
  // Antes había un solo interruptor para todo lo de los PDC.
  if (parte.grupo === 'pdc' && config?.conAnexos === false) return false
  return parte.porDefecto
}

/** Las partes que se pueden elegir: sin PDC conectados, las que salen de ellos no aplican. */
export const partesDisponibles = ({ conPdc = true } = {}) => PARTES.filter((p) => conPdc || !p.conPdc)

/** Atajos: lo que se marca con un toque. */
export const ATAJOS = [
  { id: 'todo', etiqueta: 'Todo', marca: () => true },
  { id: 'registro', etiqueta: 'Solo el registro', marca: (p) => ['conPortada', 'conRegistro', 'conAutoevaluacion', 'conCentralizador'].includes(p.clave) },
  { id: 'pdc', etiqueta: 'Solo PDC y guías', marca: (p) => ['anexoPdc', 'anexoGuias'].includes(p.clave) },
  { id: 'evaluaciones', etiqueta: 'Solo evaluaciones', marca: (p) => ['anexoEvaluaciones', 'anexoFinal'].includes(p.clave) },
]

/** Los cambios de `config` que aplica un atajo (sólo sobre las partes disponibles). */
export function aplicarAtajo(id, disponibles = PARTES) {
  const atajo = ATAJOS.find((a) => a.id === id)
  if (!atajo) return {}
  return Object.fromEntries(disponibles.map((p) => [p.clave, Boolean(atajo.marca(p))]))
}

/**
 * Las opciones que entienden el PDF y el Excel a partir de lo elegido. Lo que no
 * se ofrece (sin PDC: avance y hojas de clase) cuenta como no elegido.
 */
export function opcionesDelPdf(config = {}, disponibles = PARTES) {
  const hay = new Set(disponibles.map((p) => p.clave))
  const si = (clave) => hay.has(clave) && elegido(config, clave)
  return {
    portada: si('conPortada'),
    horario: si('conHorario'),
    filiacion: si('conFiliacion'),
    registro: si('conRegistro'),
    autoevaluacion: si('conAutoevaluacion'),
    centralizador: si('conCentralizador'),
    avance: si('conAvance'),
    clases: si('conClases'),
    clasesExtra: si('conClasesExtra'),
  }
}

/** ¿Hay algo del cuaderno en sí, o sólo cosas de los PDC? */
export const algoDelCuaderno = (config, disponibles = PARTES) =>
  disponibles.some((p) => p.grupo === 'cuaderno' && elegido(config, p.clave))

/** ¿Se eligió algo? */
export const algoElegido = (config, disponibles = PARTES) => disponibles.some((p) => elegido(config, p.clave))

/**
 * Cuántas páginas sale lo marcado, con lo que contó el PDF parte por parte
 * (crearCuadernoPdf con `conteo` y los anexos). Todo sale en UN PDF, así que a
 * doble cara son las páginas entre dos.
 */
export function hojasElegidas(config = {}, disponibles = PARTES, conteo = {}) {
  const paginas = disponibles.reduce((t, p) => t + (elegido(config, p.clave) ? Number(conteo?.[p.clave]) || 0 : 0), 0)
  return { paginas, dobleCara: Math.ceil(paginas / 2) }
}
