// «Mis sesiones» de Perú: se guardan en el propio equipo (localStorage), no en la cuenta.
//
// POR QUÉ en el equipo: la prueba de Perú no tiene tablas propias para sesiones y
// cambiar la base pide un «sí» aparte del dueño. Con esto el docente no pierde lo
// escrito si cierra la pestaña, y puede volver a abrir una sesión para la semana
// siguiente. El costo: no pasa de un equipo a otro (lo dice la pantalla).

import { sesionVacia } from './sesionPeru.js'

export const CLAVE_LISTA = 'peru-sesiones'
export const CLAVE_BORRADOR = 'peru-borrador'
export const CLAVE_DOCENTE = 'peru-docente'
export const MAX_SESIONES = 30

const almacen = (s) => s ?? (typeof localStorage === 'undefined' ? null : localStorage)

function leer(clave, porDefecto, storage) {
  try {
    const v = almacen(storage)?.getItem(clave)
    return v ? JSON.parse(v) : porDefecto
  } catch {
    return porDefecto
  }
}

function escribir(clave, valor, storage) {
  try {
    almacen(storage)?.setItem(clave, JSON.stringify(valor))
    return true
  } catch {
    return false // lleno o en modo privado: la sesión sigue en pantalla
  }
}

export const nuevoId = () => `s${Date.now().toString(36)}${Math.random().toString(36).slice(2, 6)}`

/**
 * Completa con la forma actual una sesión guardada con una versión anterior,
 * para que un campo nuevo nunca llegue como `undefined` al formulario o al Word.
 */
export function completar(s) {
  const base = sesionVacia()
  const x = s && typeof s === 'object' ? s : {}
  return {
    ...base,
    ...x,
    datos: { ...base.datos, ...x.datos },
    contexto: { ...base.contexto, ...x.contexto },
    eib: { ...base.eib, ...x.eib },
    enfoque: { ...base.enfoque, ...x.enfoque },
    preparacion: { ...base.preparacion, ...x.preparacion },
    momentos: {
      inicio: { ...base.momentos.inicio, ...x.momentos?.inicio },
      desarrollo: { ...base.momentos.desarrollo, ...x.momentos?.desarrollo },
      cierre: { ...base.momentos.cierre, ...x.momentos?.cierre },
    },
    propositos: (Array.isArray(x.propositos) && x.propositos.length
      ? x.propositos
      : base.propositos
    ).map((p) => ({ ...base.propositos[0], ...p })),
    reflexion: Array.isArray(x.reflexion) ? x.reflexion : base.reflexion,
  }
}

/** Lista de sesiones guardadas, la más reciente primero. */
export function listarSesiones(storage) {
  const l = leer(CLAVE_LISTA, [], storage)
  return Array.isArray(l) ? l.filter((e) => e?.id && e.sesion) : []
}

/** Guarda (o actualiza) una sesión. Devuelve la lista nueva. */
export function guardarSesion(id, sesion, storage, ahora = new Date()) {
  const entrada = {
    id,
    guardada: ahora.toISOString(),
    titulo: sesion.titulo?.trim() || 'Sesión sin título',
    area: sesion.datos?.area ?? '',
    grado: sesion.datos?.grado ?? '',
    sesion,
  }
  const lista = [entrada, ...listarSesiones(storage).filter((e) => e.id !== id)].slice(
    0,
    MAX_SESIONES,
  )
  escribir(CLAVE_LISTA, lista, storage)
  return lista
}

export function borrarSesion(id, storage) {
  const lista = listarSesiones(storage).filter((e) => e.id !== id)
  escribir(CLAVE_LISTA, lista, storage)
  return lista
}

/** Lo que el docente está escribiendo ahora, para no perderlo al cerrar. */
export const leerBorrador = (storage) => {
  const b = leer(CLAVE_BORRADOR, null, storage)
  return b?.id && b.sesion ? { id: b.id, sesion: completar(b.sesion) } : null
}
export const guardarBorrador = (id, sesion, storage) =>
  escribir(CLAVE_BORRADOR, { id, sesion }, storage)

// Los datos que no cambian de una sesión a otra (IE, UGEL, docente, sección).
const DE_DOCENTE = ['institucion', 'ugel', 'docente', 'seccion']

export function recordarDocente(sesion, storage) {
  const d = Object.fromEntries(DE_DOCENTE.map((k) => [k, sesion.datos?.[k] ?? '']))
  if (Object.values(d).some((v) => String(v).trim())) escribir(CLAVE_DOCENTE, d, storage)
}

/** Sesión nueva con los datos del docente ya puestos (si los dio antes). */
export function sesionNueva(storage, base = sesionVacia()) {
  const d = leer(CLAVE_DOCENTE, {}, storage) || {}
  const datos = { ...base.datos }
  for (const k of DE_DOCENTE) if (!String(datos[k] ?? '').trim() && d[k]) datos[k] = d[k]
  return { ...base, datos }
}

/** Copia para otra fecha: mismo contenido, sin fecha. */
export function copiaDe(sesion) {
  const c = completar(JSON.parse(JSON.stringify(sesion)))
  c.datos.fecha = ''
  return c
}
