/**
 * Juntar el cuaderno de este equipo con el de la cuenta antes de subirlo.
 *
 * POR QUÉ. El cuaderno se sube ENTERO y antes ganaba el último equipo que
 * subía: si el celular pasó lista y luego se abría la computadora con una copia
 * vieja, la computadora subía su copia y la lista del celular desaparecía de la
 * cuenta (el dueño perdió la del 5.° B del 20-11-2026 y pidió «un buen sistema
 * de registro y respaldo»).
 *
 * CÓMO. Sólo se juntan las asistencias y las notas de clase, que son lo que se
 * registra día a día y no se puede rehacer. Se junta POR DÍA: un día que este
 * equipo no tiene se trae de la cuenta; un día que este equipo sí tiene manda lo
 * de aquí (quizá el maestro borró una marca a propósito). Así un equipo viejo
 * nunca borra un día que otro registró, y lo corregido aquí no revive.
 *
 * Con varias unidades educativas, cada unidad se junta con LA MISMA unidad de
 * la cuenta: la «activa» de un equipo puede ser otra en el otro.
 */

/** Los campos con forma { curso: { fecha: {...} } } que se juntan por día. */
export const CAMPOS_POR_DIA = ['marcas', 'notas']

/** Junta dos { curso: { fecha: día } }: los días de `aqui` mandan. */
export function juntarPorDia(aqui = {}, nube = {}) {
  let salida = aqui ?? {}
  let cambio = false
  for (const [curso, dias] of Object.entries(nube ?? {})) {
    if (!dias || typeof dias !== 'object') continue
    for (const [fecha, dia] of Object.entries(dias)) {
      if (salida?.[curso]?.[fecha] !== undefined) continue
      if (!dia || typeof dia !== 'object' || !Object.keys(dia).length) continue
      if (!cambio) {
        salida = { ...salida }
        cambio = true
      }
      salida[curso] = { ...(salida[curso] ?? {}), [fecha]: dia }
    }
  }
  return salida
}

/** Cuántos días trae `nube` que `aqui` no tenía (para avisar al maestro). */
export function diasQueFaltan(aqui = {}, nube = {}) {
  let n = 0
  for (const [curso, dias] of Object.entries(nube ?? {})) {
    for (const [fecha, dia] of Object.entries(dias ?? {})) {
      if (aqui?.[curso]?.[fecha] === undefined && dia && Object.keys(dia).length) n += 1
    }
  }
  return n
}

/**
 * Dos cuadernos de gestiones distintas no se juntan (lib/nuevaGestion.js): al
 * empezar 2027, el celular que todavía tenía 2026 devolvía sus días al cuaderno
 * nuevo, y con los mismos cursos la asistencia del año pasado reaparecía.
 */
const otraGestion = (aqui, nube) => {
  const a = String(aqui?.config?.gestion ?? '').trim()
  const b = String(nube?.config?.gestion ?? '').trim()
  return Boolean(a && b && a !== b)
}

function juntarEstado(aqui = {}, nube = {}) {
  const salida = { ...aqui }
  let traidos = 0
  if (otraGestion(aqui, nube)) return { estado: salida, traidos }
  for (const campo of CAMPOS_POR_DIA) {
    if (!nube?.[campo]) continue
    traidos += diasQueFaltan(aqui?.[campo], nube[campo])
    salida[campo] = juntarPorDia(aqui?.[campo], nube[campo])
  }
  return { estado: salida, traidos }
}

/**
 * Junta el paquete de este equipo con el de la cuenta.
 * Devuelve `{ paquete, traidos }`: `traidos` = días que sólo estaban en la cuenta.
 */
export function fusionarPaquetes(aqui, nube) {
  if (!aqui || !nube || typeof nube !== 'object') return { paquete: aqui, traidos: 0 }
  let traidos = 0
  let paquete = aqui
  const activaAqui = aqui.unidades?.activa ?? null
  const activaNube = nube.unidades?.activa ?? null
  // La unidad activa: sólo si es la misma en los dos equipos.
  if (activaAqui === activaNube) {
    const r = juntarEstado(aqui, nube)
    paquete = { ...paquete, ...r.estado }
    traidos += r.traidos
  }
  // Las demás unidades, cada una con la suya (y la activa de la cuenta, si aquí
  // está guardada entre las otras).
  const otrasAqui = aqui.unidades?.otras
  if (otrasAqui && typeof otrasAqui === 'object') {
    const otras = { ...otrasAqui }
    for (const [id, u] of Object.entries(otrasAqui)) {
      const deNube = id === activaNube ? nube : nube.unidades?.otras?.[id]?.estado
      if (!deNube || !u?.estado) continue
      const r = juntarEstado(u.estado, deNube)
      if (r.traidos) {
        otras[id] = { ...u, estado: r.estado }
        traidos += r.traidos
      }
    }
    paquete = { ...paquete, unidades: { ...paquete.unidades, otras } }
  }
  // La activa de aquí guardada en la cuenta como «otra».
  if (activaAqui && activaAqui !== activaNube) {
    const deNube = nube.unidades?.otras?.[activaAqui]?.estado
    if (deNube) {
      const r = juntarEstado(paquete, deNube)
      paquete = { ...paquete, ...r.estado }
      traidos += r.traidos
    }
  }
  return { paquete, traidos }
}
