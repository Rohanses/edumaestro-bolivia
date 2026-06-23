import { useCallback, useEffect, useState } from 'react'
import {
  fetchContenidos,
  fetchObjetivosAprendizaje,
  fetchSecuenciaCompleta,
  fetchSecuenciasPorContenido,
} from '../lib/catalogoQueries.js'
import { supabase } from '../lib/supabase.js'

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

export function useContenidos(contexto) {
  const [contenidos, setContenidos] = useState([])
  const [loading, setLoading] = useState(false)
  const [error, setError] = useState(null)

  useEffect(() => {
    if (!contexto?.nivel || !contexto?.area || !contexto?.grado || !contexto?.trimestre) {
      setContenidos([])
      return
    }
    const key = `cont:${contexto.nivel}:${contexto.area}:${contexto.grado}:${contexto.trimestre}`
    setLoading(true)
    setError(null)
    cacheGet(key, () => fetchContenidos(contexto))
      .then(setContenidos)
      .catch(setError)
      .finally(() => setLoading(false))
  }, [contexto?.nivel, contexto?.area, contexto?.grado, contexto?.trimestre])

  return { contenidos, loading, error }
}

export function useObjetivos(contexto) {
  const [objetivos, setObjetivos] = useState([])

  useEffect(() => {
    if (!contexto?.nivel || !contexto?.area || !contexto?.grado || !contexto?.trimestre) {
      setObjetivos([])
      return
    }
    const key = `obj:${contexto.nivel}:${contexto.area}:${contexto.grado}:${contexto.trimestre}`
    cacheGet(key, () => fetchObjetivosAprendizaje(contexto))
      .then(setObjetivos)
      .catch(console.error)
  }, [contexto?.nivel, contexto?.area, contexto?.grado, contexto?.trimestre])

  return objetivos
}

export function useSecuencias(contenidoId) {
  const [secuencias, setSecuencias] = useState([])
  const [loading, setLoading] = useState(false)

  useEffect(() => {
    if (!contenidoId) {
      setSecuencias([])
      return
    }
    setLoading(true)
    cacheGet(`sec:${contenidoId}`, () => fetchSecuenciasPorContenido(contenidoId))
      .then(setSecuencias)
      .catch(console.error)
      .finally(() => setLoading(false))
  }, [contenidoId])

  return { secuencias, loading }
}

export function useSecuenciaCompleta(secuencia) {
  const [completa, setCompleta] = useState(null)
  const [loading, setLoading] = useState(false)

  useEffect(() => {
    if (!secuencia) {
      setCompleta(null)
      return
    }
    setLoading(true)
    cacheGet(`seccompl:${secuencia.id}`, () => fetchSecuenciaCompleta(secuencia))
      .then(setCompleta)
      .catch(console.error)
      .finally(() => setLoading(false))
  }, [secuencia?.id])

  return { completa, loading }
}

export function useLimpiarCacheCatalogo() {
  return useCallback(() => cache.clear(), [])
}

/** Invalida el caché de secuencias de un contenido específico. */
export function invalidarSecuenciasContenido(contenidoId) {
  if (!contenidoId) return
  cache.delete(`sec:${contenidoId}`)
}
