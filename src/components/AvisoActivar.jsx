import Card from './ui/Card.jsx'
import { hrefContactoAdmin } from '../constants/legal.js'
import { useRecarga } from '../hooks/recargaContext.js'

/**
 * Aviso de "sin créditos": el docente agotó su saldo (o los de bienvenida)
 * y necesita recargar para generar PDC nuevos. Sus PDC anteriores y derivados
 * (evaluaciones, re-descargas) siguen disponibles.
 * variant: 'pantalla' (bloque grande) | 'banner' (compacto).
 *
 * Recargar abre el modal de pago sobre esta misma pantalla. Antes era un enlace
 * a /suscripcion: el maestro tenía que abandonar el PDC a medias para ir a
 * buscar cómo pagar, y por el camino se perdían casi todos.
 */
export default function AvisoActivar({ variant = 'pantalla' }) {
  const { abrirRecarga } = useRecarga()

  if (variant === 'banner') {
    return (
      <div className="flex flex-wrap items-center justify-between gap-2 rounded-xl border border-amber-200 bg-amber-50 px-3.5 py-2.5 text-sm text-amber-800">
        <span>Te quedaste sin créditos. Recarga con QR para seguir generando PDC.</span>
        <button
          type="button"
          onClick={() => abrirRecarga('banner-sin-creditos')}
          className="shrink-0 font-semibold text-primary hover:underline"
        >
          Recargar créditos →
        </button>
      </div>
    )
  }

  return (
    <Card className="p-6 text-center space-y-4">
      <p className="text-4xl" aria-hidden="true">
        ⚡
      </p>
      <h2 className="text-lg font-semibold text-slate-800">Te quedaste sin créditos</h2>
      <p className="text-sm text-slate-600">
        Cada PDC nuevo usa entre 1 y 4 créditos según cuántas materias lleve (sus evaluaciones,
        actividades y re-descargas son gratis). Recarga pagando con QR desde tu app bancaria:
        hay paquetes desde Bs. 15 y tu saldo no vence nunca.
      </p>
      <div className="flex flex-col items-center gap-2 pt-1">
        <button
          type="button"
          onClick={() => abrirRecarga('pantalla-sin-creditos')}
          className="btn-grad inline-flex items-center justify-center gap-2 rounded-xl px-6 py-3 text-base font-medium text-white"
        >
          Recargar créditos con QR
        </button>
        <a
          href={hrefContactoAdmin()}
          target="_blank"
          rel="noopener noreferrer"
          className="inline-block py-2 text-sm font-medium text-primary hover:underline"
        >
          o escríbenos por WhatsApp
        </a>
      </div>
    </Card>
  )
}
