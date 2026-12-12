import { useEffect, useState } from 'react'
import { fetchTalleres } from '../../lib/talleresQueries.js'
import { talleresVigentes } from '../../lib/talleresFamilia.js'

/** Los talleres publicados y sin vencer; [] mientras no exista la tabla. */
export function useTalleres() {
  const [talleres, setTalleres] = useState(null)
  useEffect(() => {
    let vivo = true
    fetchTalleres()
      .then((l) => vivo && setTalleres(talleresVigentes(l)))
      .catch(() => vivo && setTalleres([]))
    return () => {
      vivo = false
    }
  }, [])
  return talleres
}
