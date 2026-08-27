import { useCallback, useState } from 'react'
import { supabase } from '../lib/supabase.js'

export function usePDC() {
  const [pdcs, setPdcs] = useState([])
  const [loading, setLoading] = useState(false)
  const [error, setError] = useState(null)

  const fetchPDCs = useCallback(async ({ limit } = {}) => {
    setLoading(true)
    setError(null)
    let query = supabase.from('pdcs').select('*').order('created_at', { ascending: false })
    if (limit) query = query.limit(limit)
    const { data, error: err } = await query
    if (err) setError(err)
    else setPdcs(data ?? [])
    setLoading(false)
    return data ?? []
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
