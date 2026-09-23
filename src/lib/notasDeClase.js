import { PESOS } from './cuadernoPDC.js'

/**
 * Lo que el maestro marca en cada clase, y cómo se vuelve nota.
 *
 * POR QUÉ. La hoja del día trae tres cosas por evaluar y 37 estudiantes: marcar
 * uno por uno en 80 minutos de cancha no se puede. El usuario lo dijo claro
 * (23-09-2026) y pidió una forma ágil. Aquí están las reglas de ese registro:
 *   · se marca POR EXCEPCIÓN —«todos cumplieron» y después los que no—,
 *   · el conteo se lleva con un número (7 de 10), no con diez casillas,
 *   · y cada marca se convierte a puntaje sobre el peso de su dimensión.
 *
 * Ser 10 · Saber 45 · Hacer 40 (RM 0001/2026). Un estudiante sin marcas no
 * tiene nota: en blanco no es cero.
 */

/** Cuánto vale cada forma de marcar, de 0 a 1. */
export const VALOR_COTEJO = { S: 1, P: 0.6, N: 0 }
export const VALOR_NIVELES = { 1: 0.4, 2: 0.7, 3: 1 }

/** Lo que se marca por defecto con «todos cumplieron». */
export const POR_DEFECTO = { cotejo: 'S', niveles: '3', conteo: null }

/** De la marca cruda al 0–1. `null` si no hay nada marcado o no se entiende. */
export function fraccion(producto, marca) {
  if (marca === '' || marca === null || marca === undefined) return null
  if (producto?.medicion === 'conteo') {
    const n = Number(marca)
    const meta = Number(producto.meta) || 1
    if (!Number.isFinite(n) || n < 0) return null
    return Math.min(1, n / meta)
  }
  if (producto?.medicion === 'cotejo') return VALOR_COTEJO[String(marca).toUpperCase()] ?? null
  const v = VALOR_NIVELES[String(marca)]
  return v ?? null
}

/** Pone una marca sin tocar lo demás (estado inmutable de React). */
export function ponerNota(notas, { cursoId, fecha, clave, productoId, valor }) {
  if (!cursoId || !fecha || !clave || !productoId) return notas
  const delDia = { ...(notas?.[cursoId]?.[fecha] ?? {}) }
  const delEstudiante = { ...(delDia[clave] ?? {}) }
  if (valor === '' || valor === null || valor === undefined) delete delEstudiante[productoId]
  else delEstudiante[productoId] = valor
  if (Object.keys(delEstudiante).length) delDia[clave] = delEstudiante
  else delete delDia[clave]
  return { ...notas, [cursoId]: { ...(notas?.[cursoId] ?? {}), [fecha]: delDia } }
}

/**
 * «Todos cumplieron»: pone el valor de siempre a quien no tenga nada marcado.
 * No pisa lo que el maestro ya puso, que es lo que hace segura la excepción.
 */
export function completarClase(notas, { cursoId, fecha, curso, producto, claveDe }) {
  if (!producto) return notas
  const valor = producto.medicion === 'conteo' ? String(producto.meta ?? '') : POR_DEFECTO[producto.medicion]
  if (!valor) return notas
  let salida = notas
  for (const estudiante of curso?.students ?? []) {
    const clave = claveDe(estudiante)
    if (notas?.[cursoId]?.[fecha]?.[clave]?.[producto.id] === undefined) {
      salida = ponerNota(salida, { cursoId, fecha, clave, productoId: producto.id, valor })
    }
  }
  return salida
}

/**
 * El puntaje de un estudiante por dimensión, con todo lo marcado en el periodo.
 * Devuelve { ser, saber, hacer } en puntos (o null donde no hay nada marcado).
 */
export function puntajePorDimension({ notas, cursoId, clave, clases = [] }) {
  const suma = { ser: [], saber: [], hacer: [] }
  for (const clase of clases) {
    const delDia = notas?.[cursoId]?.[clase.fecha]?.[clave]
    if (!delDia) continue
    for (const producto of clase.productos ?? []) {
      if (!producto) continue
      const f = fraccion(producto, delDia[producto.id])
      if (f !== null) suma[producto.dimension]?.push(f)
    }
  }
  const resultado = {}
  for (const [dimension, lista] of Object.entries(suma)) {
    resultado[dimension] = lista.length
      ? Math.round((lista.reduce((a, b) => a + b, 0) / lista.length) * PESOS[dimension])
      : null
  }
  return resultado
}

/** Cuántos estudiantes tienen ya alguna marca en esa clase. */
export const marcadosEnClase = (notas, cursoId, fecha) =>
  Object.keys(notas?.[cursoId]?.[fecha] ?? {}).length

/** Lo que se ve en la hoja impresa y en el resumen: «7/10», «Sí», «2». */
export function textoDeMarca(producto, marca) {
  if (marca === '' || marca === null || marca === undefined) return ''
  if (producto?.medicion === 'conteo') return `${marca}/${producto.meta}`
  if (producto?.medicion === 'cotejo') return { S: 'Sí', P: 'En proceso', N: 'No' }[String(marca).toUpperCase()] ?? ''
  return String(marca)
}
