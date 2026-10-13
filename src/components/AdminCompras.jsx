import { useState } from 'react'
import Card from './ui/Card.jsx'
import Badge from './ui/Badge.jsx'
import { hrefWhatsAppSoporte } from '../lib/soporteWhatsApp.js'
import { formatoFecha } from '../lib/planes.js'

/**
 * Compras y descargas en una sola pantalla (pedido del 13-10-2026).
 *
 * Por qué existe aparte de «Ventas»: ese tablero sale de `admin_ventas`, que
 * sólo lee comprobantes de QR. Las ventas directas por WhatsApp (13 al
 * 13-10, Bs. 375) quedaban fuera, y con ellas 6 de las recompras: el KPI
 * decía «nadie compró dos veces» cuando sí había. Aquí se suman las dos vías.
 *
 * Las descargas van agrupadas por los dos productos que importan, planes de
 * clase y Cuaderno, con personas distintas al lado de las veces: 40 descargas
 * de una sola maestra no son un producto con público.
 */
export default function AdminCompras({
  resumen,
  compras,
  descargas,
  personas,
  pdcsPorPersona,
  dias,
}) {
  const [verTodas, setVerTodas] = useState(false)
  const mostradas = verTodas ? compras : compras.slice(0, 10)
  const d = delta(resumen.bsMes, resumen.bsPrevio)

  return (
    <div className="space-y-4">
      <div className="grid grid-cols-2 gap-3 lg:grid-cols-4">
        <Kpi
          titulo="Ingresos totales"
          valor={`Bs. ${resumen.bsTotal}`}
          pie={`${resumen.n} compras · QR ${resumen.porVia.QR?.n ?? 0} · directas ${resumen.porVia.Directa?.n ?? 0}`}
          destacado
        />
        <Kpi
          titulo="Este mes"
          valor={`Bs. ${resumen.bsMes}`}
          delta={d}
          pie={`${resumen.nMes} compra${resumen.nMes === 1 ? '' : 's'} · mes pasado Bs. ${resumen.bsPrevio}`}
        />
        <Kpi
          titulo="Compradores"
          valor={resumen.compradores}
          pie={`${resumen.recompradores} volvieron a comprar`}
        />
        <Kpi titulo="Ticket medio" valor={`Bs. ${resumen.ticket}`} pie="por compra" />
      </div>

      <div className="grid gap-4 lg:grid-cols-2">
        {descargas.map((g) => (
          <Card key={g.grupo} className="p-5">
            <div className="mb-1 flex items-baseline justify-between gap-2">
              <h3 className="text-base font-bold text-slate-900">{g.grupo}</h3>
              <span className="text-xs text-slate-500">últimos {dias} días</span>
            </div>
            <p className="mb-3 text-sm text-slate-600">
              <strong className="text-slate-900">{g.veces}</strong> descargas de{' '}
              <strong className="text-slate-900">{g.personas}</strong> maestro
              {g.personas === 1 ? '' : 's'}
            </p>
            <ListaBarras
              filas={g.items.filter((i) => i.veces > 0)}
              vacio="Nadie descargó nada de esto en el periodo."
            />
            {g.items.some((i) => i.veces === 0) && (
              <p className="mt-3 text-[11px] text-slate-400">
                Sin descargas:{' '}
                {g.items
                  .filter((i) => i.veces === 0)
                  .map((i) => i.nombre)
                  .join(' · ')}
              </p>
            )}
          </Card>
        ))}
      </div>

      <div className="grid gap-4 lg:grid-cols-2">
        <Card className="p-5">
          <h3 className="mb-3 text-base font-bold text-slate-900">Qué paquete compran</h3>
          {resumen.porPaquete.length === 0 ? (
            <p className="text-sm text-slate-500">Todavía no hay compras.</p>
          ) : (
            <div className="space-y-2">
              {resumen.porPaquete.map((p) => (
                <div key={p.paquete} className="flex items-center justify-between gap-2 text-sm">
                  <span className="text-slate-700">{p.paquete}</span>
                  <span className="text-slate-500">
                    {p.n} compra{p.n === 1 ? '' : 's'} ·{' '}
                    <strong className="text-slate-900">Bs. {p.bs}</strong>
                  </span>
                </div>
              ))}
            </div>
          )}
        </Card>
        <Card className="p-5">
          <h3 className="mb-1 text-base font-bold text-slate-900">Cómo pagan</h3>
          <p className="mb-3 text-xs text-slate-500">
            QR: suben el comprobante en la app. Directa: la cargaste tú desde Usuarios después de un
            pago por WhatsApp.
          </p>
          <div className="space-y-2 text-sm">
            {['QR', 'Directa'].map((via) => (
              <div key={via} className="flex items-center justify-between gap-2">
                <span className="text-slate-700">
                  {via === 'QR' ? 'Con QR en la app' : 'Venta directa'}
                </span>
                <span className="text-slate-500">
                  {resumen.porVia[via]?.n ?? 0} ·{' '}
                  <strong className="text-slate-900">Bs. {resumen.porVia[via]?.bs ?? 0}</strong>
                </span>
              </div>
            ))}
          </div>
        </Card>
      </div>

      <Card className="p-5">
        <div className="mb-1 flex items-center justify-between gap-2">
          <h3 className="text-base font-bold text-slate-900">Historial de compras</h3>
          <Badge variant="blue">{compras.length}</Badge>
        </div>
        <p className="mb-3 text-xs text-slate-500">
          De la más nueva a la más vieja. Al lado, cuántos créditos le quedan hoy y cuántos PDC hizo
          en los últimos {dias} días: quien sigue activo y está por quedarse sin saldo es a quien
          conviene escribirle.
        </p>
        {compras.length === 0 ? (
          <p className="text-sm text-slate-500">Todavía no hay compras.</p>
        ) : (
          <div className="divide-y divide-border">
            {mostradas.map((c) => {
              const p = personas.get(c.user_id)
              const saldo = p?.creditos ?? null
              const recientes = pdcsPorPersona.get(c.user_id) ?? 0
              return (
                <div key={c.id} className="py-2.5">
                  <div className="flex items-center gap-2">
                    <p className="min-w-0 flex-1 truncate text-sm font-semibold text-slate-900">
                      {p?.nombre_completo || p?.email || 'Cuenta sin nombre'}
                    </p>
                    <Badge variant={c.via === 'QR' ? 'blue' : 'purple'}>{c.via}</Badge>
                  </div>
                  <div className="mt-0.5 flex flex-wrap items-center gap-x-3 gap-y-1 text-xs text-slate-500">
                    <span>
                      {formatoFecha(String(c.fecha).slice(0, 10))} · {c.paquete} ·{' '}
                      <strong className="text-slate-700">Bs. {c.bs}</strong>
                    </span>
                    <span
                      className={`font-semibold ${
                        saldo !== null && saldo <= 2 ? 'text-danger' : 'text-slate-600'
                      }`}
                      title="Créditos que le quedan hoy"
                    >
                      ⚡ {saldo ?? '—'} hoy
                    </span>
                    <span title={`PDC en ${dias} días`}>
                      {recientes} PDC en {dias} días
                    </span>
                    {p?.telefono ? (
                      <a
                        href={hrefWhatsAppSoporte({
                          telefono: p.telefono,
                          mensaje: 'tu compra en PDCFast',
                        })}
                        target="_blank"
                        rel="noopener noreferrer"
                        className="ml-auto font-medium text-[#25D366] hover:underline"
                      >
                        WhatsApp
                      </a>
                    ) : (
                      p?.email && (
                        <a
                          href={`mailto:${p.email}`}
                          className="ml-auto font-medium text-primary hover:underline"
                        >
                          Correo
                        </a>
                      )
                    )}
                  </div>
                </div>
              )
            })}
          </div>
        )}
        {compras.length > mostradas.length && (
          <button
            type="button"
            onClick={() => setVerTodas(true)}
            className="mt-2 w-full rounded-xl border border-dashed border-border py-2 text-xs font-medium text-slate-500 hover:bg-surface"
          >
            Ver las {compras.length - mostradas.length} restantes
          </button>
        )}
      </Card>
    </div>
  )
}

/** Variación contra el mes anterior. Sin base previa no se inventa un %. */
function delta(actual, previo) {
  if (!previo) return actual > 0 ? { txt: 'nuevo', sube: true } : null
  const pct = Math.round(((actual - previo) / previo) * 100)
  if (pct === 0) return null
  return { txt: `${pct > 0 ? '+' : ''}${pct}%`, sube: pct > 0 }
}

function Kpi({ titulo, valor, pie, delta: d, destacado }) {
  return (
    <Card className={`p-4 ${destacado ? 'border-primary/30 bg-primary/5' : ''}`}>
      <p className="text-xs text-slate-500">{titulo}</p>
      <div className="flex items-baseline gap-2">
        <p className="text-2xl font-bold text-slate-900">{valor}</p>
        {d && (
          <span className={`text-xs font-semibold ${d.sube ? 'text-success' : 'text-danger'}`}>
            {d.sube ? '▲' : '▼'} {d.txt}
          </span>
        )}
      </div>
      {pie && <p className="text-[11px] text-slate-500">{pie}</p>}
    </Card>
  )
}

function ListaBarras({ filas, vacio }) {
  if (!filas.length) return <p className="text-sm text-slate-500">{vacio}</p>
  const tope = Math.max(...filas.map((f) => f.veces), 1)
  return (
    <div className="space-y-2">
      {filas.map((f) => (
        <div key={f.evento}>
          <div className="flex items-baseline justify-between gap-2 text-xs">
            <span className="text-slate-700">{f.nombre}</span>
            <span className="shrink-0 text-slate-500">
              <strong className="text-slate-900">{f.veces}</strong> · {f.personas} maestro
              {f.personas === 1 ? '' : 's'}
            </span>
          </div>
          <div className="mt-1 h-2 overflow-hidden rounded-full bg-slate-100">
            <div
              className="h-full rounded-full bg-primary"
              style={{ width: `${Math.max(3, Math.round((f.veces / tope) * 100))}%` }}
            />
          </div>
        </div>
      ))}
    </div>
  )
}
