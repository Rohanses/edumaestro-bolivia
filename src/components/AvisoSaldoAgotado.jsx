import { useState } from 'react'
import Modal from './ui/Modal.jsx'
import Button from './ui/Button.jsx'
import { useAuth } from '../hooks/useAuth.js'
import { creditosDe, esIlimitado } from '../lib/planes.js'
import { useRecarga } from '../hooks/recargaContext.js'
import { track } from '../lib/analytics.js'

/**
 * Aparece en el momento exacto en que el maestro se queda sin créditos.
 *
 * POR QUÉ AQUÍ Y NO EN CADA PÁGINA. Los créditos se pueden agotar guardando un
 * PDC regular, uno de Especial, Modular o Multigrado, o gastando en el
 * Cuaderno. Poner el aviso en cada uno de esos flujos son cinco sitios que se
 * desincronizan al primer flujo nuevo. Aquí vigila el saldo del perfil, venga
 * de donde venga el gasto.
 *
 * Y POR QUÉ EN ESE MOMENTO. Hasta ahora el maestro se enteraba de que no le
 * quedaban créditos al ir a empezar el PDC siguiente —cuando ya no está
 * comprando nada, sólo topándose con una puerta cerrada—. Justo después de
 * guardar acaba de recibir lo que vino a buscar, y es cuando la recarga tiene
 * sentido para él. De 63 maestros que agotaron su saldo, uno solo llegó a la
 * pantalla de recarga: no la estaban encontrando en el momento oportuno.
 *
 * El estado se ajusta DURANTE EL RENDER comparando con el valor anterior, que
 * es el patrón de React para esto. Con un efecto sería otro set-state-in-effect
 * y el proyecto los dejó a cero.
 */
export default function AvisoSaldoAgotado() {
  const { profile } = useAuth()
  const { abrirRecarga } = useRecarga()
  const creditos = creditosDe(profile)

  const [anterior, setAnterior] = useState(creditos)
  const [cerrado, setCerrado] = useState(true) // al entrar ya sin saldo, no molesta

  if (anterior !== creditos) {
    setAnterior(creditos)
    // Se arma al bajar a cero desde un saldo que había, y se rearma al recargar
    // para que la próxima vez que se agote vuelva a avisar.
    if (creditos === 0 && anterior > 0) setCerrado(false)
    if (creditos > 0) setCerrado(true)
  }

  const abierto = !cerrado && creditos === 0 && profile && !esIlimitado(profile)
  if (!abierto) return null

  const cerrar = () => setCerrado(true)
  const irARecargar = () => {
    track('aviso_saldo_agotado_recargar')
    setCerrado(true)
    // Abre la recarga aquí mismo. Mandarlo a otra página era pedirle que
    // abandonara lo que acababa de terminar para ir a buscar cómo pagar.
    abrirRecarga('aviso-agotado')
  }

  return (
    <Modal
      open
      onClose={cerrar}
      title="Usaste tu último crédito"
      footer={
        <div className="flex flex-col-reverse gap-2 sm:flex-row sm:justify-end">
          <Button variant="secondary" onClick={cerrar} className="w-full sm:w-auto">
            Ahora no
          </Button>
          <Button onClick={irARecargar} className="w-full sm:w-auto">
            Recargar créditos
          </Button>
        </div>
      }
    >
      <div className="space-y-3 text-sm text-slate-600">
        <p>
          Tu plan quedó guardado y lo puedes descargar las veces que quieras: lo que ya
          hiciste es tuyo. Sus evaluaciones, actividades y cuadernillos también siguen siendo
          gratis.
        </p>
        <p>
          Para armar el <strong>siguiente</strong> PDC necesitas recargar. Hay paquetes{' '}
          <strong>desde Bs. 15</strong>, tus créditos no vencen y entran al instante, apenas
          subes el comprobante.
        </p>
      </div>
    </Modal>
  )
}
