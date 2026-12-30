import { Link } from 'react-router-dom'
import { ICONOS, fechaCorta } from './iconosH.jsx'
import { describirMovimiento } from '../lib/movimientosCreditos.js'
import { Buho } from './buho/Buho.jsx'

export function Icono({ d, className = 'h-5 w-5' }) {
  return (
    <svg
      className={className}
      fill="none"
      viewBox="0 0 24 24"
      stroke="currentColor"
      strokeWidth={1.8}
      aria-hidden="true"
    >
      {d}
    </svg>
  )
}

export /** Una fila de lista «tipo movimiento»: ícono, qué es, y a la derecha la acción o el monto. */
function Fila({ icono, tono, titulo, detalle, children }) {
  return (
    <div className="flex items-center gap-3 border-t border-border py-3 first:border-t-0">
      <span
        className={`flex h-10 w-10 shrink-0 items-center justify-center rounded-xl font-bold ${tono}`}
      >
        {icono}
      </span>
      <div className="min-w-0 flex-1">
        <p className="truncate text-sm font-semibold text-slate-900">{titulo}</p>
        {detalle && <p className="truncate text-xs text-slate-500">{detalle}</p>}
      </div>
      {children}
    </div>
  )
}

/** Gastos y recargas de créditos como en el extracto del banco: + entra, − sale. */
export function ListaMovimientos({ movimientos, vacio }) {
  if (!movimientos?.length) return <p className="py-3 text-sm text-slate-500">{vacio}</p>
  return movimientos.map((m) => {
    const { titulo, detalle, entra } = describirMovimiento(m)
    return (
      <Fila
        key={m.id}
        icono={<Icono d={entra ? ICONOS.sube : ICONOS.baja} className="h-4 w-4" />}
        tono={entra ? 'bg-success/15 text-success' : 'bg-slate-100 text-slate-600'}
        titulo={titulo}
        detalle={[fechaCorta(m.created_at), detalle].filter(Boolean).join(' · ')}
      >
        <span
          className={`shrink-0 text-sm font-extrabold tabular-nums ${
            m.cantidad > 0 ? 'text-success' : 'text-danger'
          }`}
        >
          {m.cantidad > 0 ? `+${m.cantidad}` : `−${Math.abs(m.cantidad)}`}
        </span>
      </Fila>
    )
  })
}

/**
 * La cabecera azul de las pantallas del diseño H. Lo que va debajo sube sobre
 * ella con `-mt-14` (como la tarjeta de accesos del Inicio), así que deja ese
 * colchón abajo; con `sinFlotante` no deja ese hueco. En el celular llega hasta los
 * bordes, como en la app del banco.
 */
export function CabeceraAzul({
  titulo,
  subtitulo,
  accion,
  sinFlotante = false,
  buho = false,
  children,
}) {
  // Con el estilo del búho la cabecera es su saludo: el búho y su burbuja con
  // el título, sobre el fondo de la pantalla (que ya es `.chat-buho`).
  if (buho)
    return (
      <header className="pt-1">
        <div className="flex items-start justify-between gap-3">
          <div className="flex min-w-0 items-end gap-2">
            <Buho tamano={52} />
            <div className="burbuja-del-buho min-w-0 px-4 py-2.5">
              <h1 className="buho-tinta text-xl font-extrabold leading-tight">{titulo}</h1>
              {subtitulo && (
                <p className="buho-suave mt-0.5 text-sm font-semibold leading-snug">{subtitulo}</p>
              )}
            </div>
          </div>
          {accion}
        </div>
        {children}
      </header>
    )
  return (
    <header
      className={`cabecera-inicio -mx-4 -mt-6 rounded-b-[28px] px-5 pt-5 md:mx-0 md:mt-0 md:rounded-3xl md:px-8 ${
        sinFlotante ? 'pb-6' : 'pb-16'
      }`}
    >
      <div className="flex items-start justify-between gap-3">
        <div className="min-w-0">
          <h1 className="text-2xl font-extrabold text-white">{titulo}</h1>
          {subtitulo && <p className="mt-0.5 text-sm text-white/80">{subtitulo}</p>}
        </div>
        {accion}
      </div>
      {children}
    </header>
  )
}

/** Acceso redondo (como los de la app del banco): un enlace con `to`, o un botón con `onClick`. */
export function AccesoRedondo({ to, onClick, etiqueta, icono, tono, ...rest }) {
  const clase =
    'group flex flex-col items-center gap-2 rounded-2xl px-1 py-1 text-center text-xs font-semibold text-slate-600'
  const contenido = (
    <>
      <span
        className={`flex h-12 w-12 items-center justify-center rounded-full transition-transform group-hover:-translate-y-0.5 sm:h-14 sm:w-14 ${tono}`}
      >
        <Icono d={icono} />
      </span>
      {etiqueta}
    </>
  )
  return to ? (
    <Link to={to} className={clase} {...rest}>
      {contenido}
    </Link>
  ) : (
    <button type="button" onClick={onClick} className={clase} {...rest}>
      {contenido}
    </button>
  )
}
