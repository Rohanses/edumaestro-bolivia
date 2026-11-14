/**
 * «Primero la base» (dueño, 04-11-2026, de la propuesta aprobada): la
 * Estrategia Nacional dice que lo consolidado en un grado es la base del
 * siguiente. Si el niño se traba en 🌱 Le cuesta, el mapa le ofrece el
 * aprendizaje del mismo dominio del grado anterior, para afirmar eso primero.
 *
 * En Matemática el par sale de PREVIOS (escrito a mano, con su porqué). En
 * Lenguaje sale de los ids del Anexo 1 (`cyl-4-cl-f0` → `cyl-3-cl-f0`): cada
 * dominio sigue al mismo del grado anterior.
 */
import { APRENDIZAJES } from '../familiaAprendizajesIndice.js'

/** Días distintos que jugó en 🌱 sin subir (la prueba de inicio no cuenta). */
export const DIAS_TRABADO = 3

export function diasEnLeCuesta(pr) {
  if ((pr?.nivel ?? 'N') !== 'N') return 0
  const dias = new Set(
    (pr?.historial ?? [])
      .filter((h) => h.nivel === 'N' && !h.inicio && !h.casa && typeof h.solo === 'number')
      .map((h) => h.fecha),
  )
  return dias.size
}

export const trabado = (pr) => diasEnLeCuesta(pr) >= DIAS_TRABADO

/**
 * Mapa de aprendizajes previos de Matemática (06-11-2026). El par por número
 * de id fallaba donde el Anexo 1 cambia de orden: para multiplicar (3.°)
 * ofrecía sumar y restar de 2.°, cuando lo que prepara es «comprensión básica
 * de la multiplicación»; para los enteros (6.°) ofrecía fracciones. Aquí cada
 * aprendizaje dice cuál lo prepara y por qué, en palabras del papá.
 *
 * La idea viene de los mapas de prerrequisitos de matemática abiertos; sus
 * datos no se usan (licencia no comercial): el mapa está escrito a mano sobre
 * los aprendizajes del Anexo 1.
 */
export const PREVIOS = {
  'mat-2-n-f0': [
    'mat-1-n-f1',
    'Para resolver problemas de sumas y restas, primero tiene que sumar y restar bien.',
  ],
  'mat-2-n-f1': [
    'mat-1-n-f1',
    'Multiplicar es sumar varias veces lo mismo, y dividir es repartir quitando: sale de sumar y restar.',
  ],
  'mat-2-g-f0': ['mat-1-g-f0', 'Para describir una figura, primero tiene que reconocerla.'],
  'mat-2-g-f1': [
    'mat-1-g-f1',
    'Antes de medir con metro y centímetro, tiene que saber comparar qué es más largo o más corto.',
  ],
  'mat-2-e-f0': [
    'mat-1-e-f0',
    'Para describir una secuencia, primero tiene que seguir una simple.',
  ],
  'mat-2-e-f1': ['mat-1-e-f1', 'Las tablas y gráficos empiezan por leer pictogramas.'],
  'mat-3-n-f0': [
    'mat-2-n-f1',
    'Para multiplicar y dividir con soltura, primero tiene que entender qué es multiplicar (grupos iguales) y dividir (repartir).',
  ],
  'mat-3-n-f1': [
    'mat-2-n-f0',
    'Sumar fracciones con el mismo denominador es sumar las partes: si suma y resta bien, le será fácil.',
  ],
  'mat-3-g-f0': [
    'mat-2-g-f0',
    'Para representar figuras y cuerpos, tiene que conocer sus elementos: caras, lados y vértices.',
  ],
  'mat-3-g-f1': ['mat-2-g-f1', 'Para estimar medidas, primero tiene que medir con la regla.'],
  'mat-3-e-f0': [
    'mat-2-e-f0',
    'Para armar una secuencia, primero tiene que describir de cuánto en cuánto va.',
  ],
  'mat-3-e-f1': [
    'mat-2-e-f1',
    'Para interpretar un gráfico, primero tiene que leer los datos que muestra.',
  ],
  'mat-4-n-f0': [
    'mat-3-n-f0',
    'Es el mismo aprendizaje con números más grandes: afirmar las tablas de 3.° le da la base.',
  ],
  'mat-4-n-f1': [
    'mat-3-n-f1',
    'Para multiplicar fracciones, tiene que entender qué es una fracción y sumarlas con el mismo denominador.',
  ],
  'mat-4-g-f0': [
    'mat-3-g-f0',
    'Para clasificar figuras y cuerpos, tiene que conocer sus elementos.',
  ],
  'mat-4-g-f1': ['mat-3-g-f1', 'Medir otras magnitudes empieza por estimar y comparar longitudes.'],
  'mat-4-e-f0': [
    'mat-3-e-f0',
    'Para encontrar la regla de una secuencia, primero tiene que representarla.',
  ],
  'mat-4-e-f1': [
    'mat-3-e-f1',
    'Para leer tablas y gráficos más completos, primero tiene que interpretar los sencillos.',
  ],
  'mat-5-n-f0': [
    'mat-4-n-f0',
    'En las operaciones combinadas hay multiplicaciones y divisiones: tienen que salirle solas.',
  ],
  'mat-5-n-f1': [
    'mat-4-n-f1',
    'Para sumar fracciones con distinto denominador, tiene que manejar bien las fracciones de 4.°.',
  ],
  'mat-5-g-f0': [
    'mat-4-g-f0',
    'Ángulos y paralelas se ven en las figuras: tiene que conocerlas y clasificarlas.',
  ],
  'mat-5-g-f1': ['mat-4-g-f1', 'Para convertir unidades, primero tiene que saber medir con ellas.'],
  'mat-5-e-f0': [
    'mat-4-e-f0',
    'Para encontrar patrones, primero tiene que usar reglas sencillas de formación.',
  ],
  'mat-5-e-f1': ['mat-4-e-f1', 'Los gráficos de barras se leen como las tablas de 4.°.'],
  'mat-6-n-f0': [
    'mat-5-n-f0',
    'Los problemas de 6.° mezclan operaciones: tiene que resolver bien las combinadas.',
  ],
  'mat-6-n-f1': [
    'mat-5-n-f0',
    'Para operar con enteros (positivos y negativos), primero tienen que salirle las operaciones con naturales.',
  ],
  'mat-6-g-f0': [
    'mat-4-g-f1',
    'El área y el perímetro son medidas: tiene que saber medir y sumar longitudes.',
  ],
  'mat-6-g-f1': [
    'mat-5-g-f1',
    'Es el mismo aprendizaje: afirmar las conversiones de 5.° le da la base.',
  ],
  'mat-6-e-f0': [
    'mat-5-e-f0',
    'Para aplicar una regla de patrón, primero tiene que identificarla.',
  ],
  'mat-6-e-f1': [
    'mat-5-e-f1',
    'Los gráficos circulares se entienden mejor después de los de barras.',
  ],
}

/** Por qué ese aprendizaje es la base, para que el papá lo entienda. */
export function porqueBase(id) {
  const p = PREVIOS[id]
  if (p) return p[1]
  const b = baseDe(id)
  return b
    ? `Lo de ${b.grado}.° prepara lo de este año: con eso afirmado, avanzará más rápido.`
    : ''
}

/**
 * Si la base también le cuesta: el escalón siguiente hacia atrás. Así el papá
 * no se queda sin salida cuando lo de 2.° tampoco sale.
 */
export function baseDeLaBase(id, prog = {}) {
  const b = baseDe(id)
  if (!b || !trabado(prog[b.id])) return null
  return baseDe(b.id)
}

/** El aprendizaje del grado anterior que sirve de base, o null en 1.°. */
export function baseDe(id) {
  const previo = PREVIOS[id]?.[0]
  if (previo) return APRENDIZAJES.find((a) => a.id === previo) ?? null
  const m = /^(\w+)-(\d)-(\w+)-f(\d+)$/.exec(id ?? '')
  if (!m) return null
  const [, area, g, dom, f] = m
  const ant = Number(g) - 1
  if (ant < 1) return null
  const delDominio = APRENDIZAJES.filter(
    (a) =>
      a.nivel === 'Primaria' &&
      a.grado === ant &&
      a.area === area &&
      a.id.startsWith(`${area}-${ant}-${dom}-`),
  )
  return delDominio.find((a) => a.id === `${area}-${ant}-${dom}-f${f}`) ?? delDominio[0] ?? null
}
