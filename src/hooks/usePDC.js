import { useCallback, useState } from 'react'
import { supabase } from '../lib/supabase.js'
import { guardarPDCs, leerPDCs } from '../lib/respaldoLocal.js'
import { soloPropios } from '../lib/pdcsPropios.js'
import { errorPdcOtro, esPdcOtro } from '../lib/pdcEsOtro.js'
import {
  COLUMNAS_RESUMEN,
  completarLista,
  enTramos,
  planDeSincronizacion,
  sinMarcas,
} from '../lib/sincronizarPDCs.js'

/**
 * El historial al día bajando sólo lo nuevo o cambiado: un resumen liviano de
 * todos y, completos, sólo los que no están igual en el respaldo del equipo.
 * Si algo falla, lanza: quien llama vuelve a pedir la lista entera.
 */
async function sincronizar(uid, respaldo) {
  const { data: resumen, error } = await supabase
    .from('pdcs')
    .select(COLUMNAS_RESUMEN)
    .eq('user_id', uid)
    .order('created_at', { ascending: false })
  if (error || !resumen) throw error ?? new Error('sin resumen')
  const plan = planDeSincronizacion(soloPropios(resumen, uid), respaldo)
  const tramos = await Promise.all(
    enTramos(plan.traer).map(async (ids) => {
      const { data, error: e } = await supabase.from('pdcs').select('*').in('id', ids)
      if (e || !data) throw e ?? new Error('sin datos')
      return data
    }),
  )
  return { lista: completarLista(plan, tramos.flat()), cambio: plan.cambio }
}

export function usePDC() {
  const [pdcs, setPdcs] = useState([])
  const [loading, setLoading] = useState(false)
  const [error, setError] = useState(null)

  /**
   * Trae el historial y lo deja guardado en el equipo del maestro.
   *
   * POR QUÉ IMPORTA: `descargarPDCGuardado()` arma el .docx entero en el
   * navegador y volver a descargar no cobra créditos (el cobro está en el
   * trigger de INSERT). Con esto, el maestro sin señal todavía puede sacar el
   * PDC que tiene que entregar firmado.
   */
  const fetchPDCs = useCallback(async ({ limit, userId, alInstante = false } = {}) => {
    setLoading(true)
    setError(null)
    // Siempre sólo los del maestro: a un admin la base le deja leer los de
    // todos (ver lib/pdcsPropios.js).
    let uid = userId
    if (!uid) {
      try {
        uid = (await supabase.auth.getSession()).data.session?.user?.id
      } catch {
        uid = undefined
      }
    }

    // El respaldo del equipo: con él se muestra la lista al instante (si la
    // pantalla lo pide) y se baja sólo lo nuevo (lib/sincronizarPDCs.js).
    const respaldo = uid && !limit ? soloPropios(await leerPDCs(uid).catch(() => []), uid) : []
    if (alInstante && respaldo.length > 0) {
      setPdcs(respaldo.map(sinMarcas))
      setLoading(false)
    }

    let data = null
    let err = null
    let yaGuardado = false
    if (respaldo.length > 0) {
      try {
        const r = await sincronizar(uid, respaldo)
        data = r.lista
        yaGuardado = !r.cambio
      } catch {
        data = null // se intenta abajo con la lista completa, como antes
      }
    }
    if (!data) {
      let query = supabase.from('pdcs').select('*').order('created_at', { ascending: false })
      if (uid) query = query.eq('user_id', uid)
      if (limit) query = query.limit(limit)
      try {
        ;({ data, error: err } = await query)
      } catch (e) {
        err = e // sin red, supabase-js puede lanzar en vez de devolver error
      }
    }

    if (!err && data) {
      const propios = soloPropios(data, uid)
      setPdcs(propios)
      // `reemplazar` sólo con la lista completa: con `limit` se barrería el
      // resto del historial del respaldo.
      if (!yaGuardado) guardarPDCs(uid, propios, { reemplazar: !limit }).catch(() => {})
      setLoading(false)
      return propios
    }

    // No llegó. Antes esto dejaba la pantalla vacía con un error; ahora se
    // muestra lo guardado y la vista avisa de que es el respaldo.
    // El respaldo de antes del arreglo podía tener PDC de otros docentes.
    const guardados = respaldo.length
      ? respaldo
      : soloPropios(await leerPDCs(uid).catch(() => []), uid)
    if (guardados.length > 0) setPdcs(guardados)
    else setError(err)
    setLoading(false)
    return guardados
  }, [])

  const savePDC = useCallback(async (pdc) => {
    const { data, error: err } = await supabase.from('pdcs').insert(pdc).select().single()
    if (err) throw err
    setPdcs((prev) => [data, ...prev])
    return data
  }, [])

  // Actualiza un PDC ya guardado. El cobro vive en los triggers de INSERT
  // (`limitar_pdc_free` y `premiar_referido`), asi que actualizar NO vuelve a
  // cobrar: es lo que deja corregir el plan sin pagar dos veces. `user_id` se
  // deja fuera a proposito, para no tocar de quien es la fila.
  const updatePDC = useCallback(async (id, cambios) => {
    const { user_id: _ignorado, ...campos } = cambios
    const { data, error: err } = await supabase
      .from('pdcs')
      .update(campos)
      .eq('id', id)
      .select()
      .single()
    if (err) throw esPdcOtro(err) ? errorPdcOtro(err) : err
    setPdcs((prev) => prev.map((p) => (p.id === id ? data : p)))
    return data
  }, [])

  const deletePDC = useCallback(async (id) => {
    const { error: err } = await supabase.from('pdcs').delete().eq('id', id)
    if (err) throw err
    setPdcs((prev) => prev.filter((p) => p.id !== id))
  }, [])

  return { pdcs, loading, error, fetchPDCs, savePDC, updatePDC, deletePDC }
}
