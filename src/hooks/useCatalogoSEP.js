import { useCallback } from 'react'
import {
  fetchContenidos,
  fetchObjetivosAprendizaje,
  fetchSecuenciaCompleta,
  fetchSecuenciasPorContenido,
} from '../lib/catalogoQueries.js'
import { supabase } from '../lib/supabase.js'
import { useCarga } from './useCarga.js'

/**
 * Hook con memoización simple en memoria. Suficiente para una sesión de docente
 * que rara vez cambia de contexto más de una vez por uso.
 */
const cache = new Map()
const esVacio = (v) => v == null || (Array.isArray(v) && v.length === 0)
const cacheGet = async (key, loader) => {
  if (cache.has(key)) return cache.get(key)
  const value = await loader()
  // No cacheamos resultados vacíos: si una consulta salió antes de tener
  // sesión (RLS → []), no queremos "congelar" ese vacío para siempre.
  if (!esVacio(value)) cache.set(key, value)
  return value
}

// Al iniciar/cerrar sesión, invalidamos el caché para no servir vacíos viejos.
supabase.auth.onAuthStateChange(() => cache.clear())

// Todos los hooks delegan la carga en useCarga (loading DERIVADO de la clave,
// sin setState síncrono en efectos). La clave nula desactiva la consulta, así
// que la guarda de "contexto incompleto" desaparece: el vacío se deriva.

// `trimestre` puede ser un número o un arreglo (ver fetchContenidos). Se
// normaliza a una cadena ordenada para que [1,2] y [2,1] compartan caché y no
// se pidan dos veces lo mismo.
const claveTrimestre = (t) =>
  Array.isArray(t) ? [...new Set(t.map(Number))].sort((a, b) => a - b).join('-') : String(t ?? '')

const claveContexto = (prefijo, c) => {
  const tri = claveTrimestre(c?.trimestre)
  return c?.nivel && c?.area && c?.grado && tri
    ? `${prefijo}:${c.nivel}:${c.area}:${c.grado}:${tri}`
    : null
}

export function useContenidos(contexto) {
  const clave = claveContexto('cont', contexto)
  const { data, error, loading } = useCarga(clave, () =>
    cacheGet(clave, () => fetchContenidos(contexto)),
  )
  return { contenidos: data ?? [], loading, error }
}

export function useObjetivos(contexto) {
  const clave = claveContexto('obj', contexto)
  const { data } = useCarga(clave, () => cacheGet(clave, () => fetchObjetivosAprendizaje(contexto)))
  return data ?? []
}

export function useSecuencias(contenidoId) {
  const clave = contenidoId ? `sec:${contenidoId}` : null
  const { data, loading } = useCarga(clave, () =>
    cacheGet(clave, () => fetchSecuenciasPorContenido(contenidoId)),
  )
  return { secuencias: data ?? [], loading }
}

export function useSecuenciaCompleta(secuencia) {
  const clave = secuencia ? `seccompl:${secuencia.id}` : null
  const { data, loading } = useCarga(clave, () =>
    cacheGet(clave, () => fetchSecuenciaCompleta(secuencia)),
  )
  return { completa: data, loading }
}

export function useLimpiarCacheCatalogo() {
  return useCallback(() => cache.clear(), [])
}

/** Invalida el caché de secuencias de un contenido específico. */
export function invalidarSecuenciasContenido(contenidoId) {
  if (!contenidoId) return
  cache.delete(`sec:${contenidoId}`)
}
