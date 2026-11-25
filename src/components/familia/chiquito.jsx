/** Botón 🔊 para volver a oír, grande, para el que todavía no lee. Va aparte
 * de chiquitoVoz.js para que el archivo sólo exporte componentes (fast refresh). */
import { decir, useChico } from './chiquitoVoz.js'

export function BotonOir({ texto, children = 'Escuchar otra vez' }) {
  const chico = useChico()
  if (!chico || !texto) return null
  return (
    <button type="button" className="oir oir-chico" onClick={() => decir(texto)}>
      🔊 {children}
    </button>
  )
}
