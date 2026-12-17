import { useEffect, useState } from 'react'
import { fetchTalleres } from '../../lib/talleresQueries.js'
import { talleresVigentes } from '../../lib/talleresFamilia.js'
import { conPrimerTaller } from '../../lib/talleresOferta.js'

/** Los talleres publicados y sin vencer, el primero adelante; [] mientras no exista la tabla. */
export function useTalleres() {
  const [talleres, setTalleres] = useState(null)
  useEffect(() => {
    let vivo = true
    fetchTalleres()
      .then((l) => vivo && setTalleres(conPrimerTaller(talleresVigentes(l))))
      .catch(() => vivo && setTalleres([]))
    return () => {
      vivo = false
    }
  }, [])
  return talleres
}
