import { useCallback, useState } from 'react'
import { supabase } from '../lib/supabase.js'
import { guardarPDCs, leerPDCs } from '../lib/respaldoLocal.js'
import { soloPropios } from '../lib/pdcsPropios.js'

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
  const fetchPDCs = useCallback(async ({ limit, userId } = {}) => {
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
    let query = supabase.from('pdcs').select('*').order('created_at', { ascending: false })
    if (uid) query = query.eq('user_id', uid)
    if (limit) query = query.limit(limit)

    let data = null
    let err = null
    try {
      ;({ data, error: err } = await query)
    } catch (e) {
      err = e // sin red, supabase-js puede lanzar en vez de devolver error
    }

    if (!err && data) {
      const propios = soloPropios(data, uid)
      setPdcs(propios)
      // `reemplazar` sólo con la lista completa: con `limit` se barrería el
      // resto del historial del respaldo.
      guardarPDCs(uid, propios, { reemplazar: !limit }).catch(() => {})
      setLoading(false)
      return propios
    }

    // No llegó. Antes esto dejaba la pantalla vacía con un error; ahora se
    // muestra lo guardado y la vista avisa de que es el respaldo.
    // El respaldo de antes del arreglo podía tener PDC de otros docentes.
    const guardados = soloPropios(await leerPDCs(uid).catch(() => []), uid)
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
    if (err) throw err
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
