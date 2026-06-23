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

  const deletePDC = useCallback(async (id) => {
    const { error: err } = await supabase.from('pdcs').delete().eq('id', id)
    if (err) throw err
    setPdcs((prev) => prev.filter((p) => p.id !== id))
  }, [])

  return { pdcs, loading, error, fetchPDCs, savePDC, deletePDC }
}
