import { useState } from 'react'
import Card from './ui/Card.jsx'
import Badge from './ui/Badge.jsx'
import { hrefWhatsAppSoporte } from '../lib/soporteWhatsApp.js'

/**
 * Tablero de VENTAS: lo que mueve dinero, no lo que da gusto mirar.
 *
 * Cada bloque está aquí porque los datos lo pidieron:
 *   · CERO recompras de 10 pagos → el KPI de recompra va en cabecera, en rojo,
 *     hasta que alguien compre dos veces.
 *   · Del alta al primer pago pasan 2 días → quien no paga en la primera semana
 *     casi nunca vuelve, así que la lista de oportunidades importa MÁS que
 *     cualquier promedio.
 *   · La cohorte del 10-08 convirtió al 1,5 % y la del 31-08 al 16 %. Sin
 *     cohortes ese salto queda enterrado en el promedio global.
 *   · De 66 sin créditos, 9 abrieron la recarga: el embudo del pago es otro
 *     distinto del embudo del producto, y es donde falta el dinero.
 */
export default function AdminVentas({ datos }) {
  const [verTodas, setVerTodas] = useState(false)

  if (!datos) return <Card className="h-40 animate-pulse bg-slate-100" />

  const mes = datos.mes ?? {}
  const ep = datos.embudo_pago ?? {}
  const oportunidades = datos.oportunidades ?? []
  const mostradas = verTodas ? oportunidades : oportunidades.slice(0, 8)

  return (
    <div className="space-y-3">
      {/* Cabecera: el mes contra el anterior. Un número sin comparación no dice
          si algo va bien o mal. */}
      <div className="grid grid-cols-2 gap-2 lg:grid-cols-4">
        <Kpi
          titulo="Este mes"
          valor={`Bs. ${num(mes.bs)}`}
          delta={delta(mes.bs, mes.bs_previo)}
          pie={`${num(mes.pagos)} pago${num(mes.pagos) === 1 ? '' : 's'} · mes pasado Bs. ${num(mes.bs_previo)}`}
          destacado
        />
        <Kpi
          titulo="Ticket medio"
          valor={`Bs. ${num(datos.ticket_medio)}`}
          pie={`${num(datos.pagos_total)} pagos · Bs. ${num(datos.bs_total)} histórico`}
        />
        <Kpi
          titulo="Compradores"
          valor={num(datos.compradores)}
          pie={`pagan a los ${num(datos.dias_hasta_pago)} días de registrarse`}
        />
        <Kpi
          titulo="Vuelven a comprar"
          valor={num(datos.recompradores)}
          pie={
            num(datos.recompradores) === 0
              ? 'nadie ha comprado dos veces'
              : 'compraron más de una vez'
          }
          alerta={num(datos.recompradores) === 0}
        />
      </div>

      <Card className="p-4">
        <h3 className="mb-3 text-sm font-semibold text-slate-700">Ingresos por día (30 días)</h3>
        <Barras serie={datos.bs_dia} prefijo="Bs. " />
      </Card>

      <div className="grid gap-3 lg:grid-cols-2">
        {/* El embudo del PAGO. El del producto termina en la descarga; este
            empieza donde el maestro se queda sin créditos. */}
        <Card className="p-4">
          <h3 className="mb-1 text-sm font-semibold text-slate-700">Camino hasta el pago</h3>
          <p className="mb-3 text-xs text-slate-500">
            Dónde se pierde el dinero, desde que alguien se queda sin créditos.
          </p>
          <Escalones
            pasos={[
              { k: 'Se quedan sin créditos', n: ep.sin_saldo ?? 0 },
              { k: 'Abren la recarga', n: ep.abrieron ?? 0 },
              { k: 'Envían comprobante', n: ep.enviaron ?? 0 },
              { k: 'Pago confirmado', n: ep.aprobados ?? 0 },
            ]}
          />
        </Card>

        {/* Cohortes: la única forma honesta de saber si un cambio funcionó. */}
        <Card className="p-4">
          <h3 className="mb-1 text-sm font-semibold text-slate-700">
            Conversión por semana de alta
          </h3>
          <p className="mb-3 text-xs text-slate-500">
            De cada tanda de maestros nuevos, cuántos acabaron pagando.
          </p>
          <div className="space-y-1.5">
            {(datos.cohortes ?? []).map((c) => {
              const pct = c.altas ? Math.round((c.pagaron / c.altas) * 100) : 0
              return (
                <div key={c.semana} className="flex items-center gap-2">
                  <span className="w-20 shrink-0 text-[11px] text-slate-500">{c.semana}</span>
                  <div className="h-4 flex-1 overflow-hidden rounded bg-slate-100">
                    <div
                      className={`h-full rounded ${pct >= 10 ? 'bg-success' : 'bg-primary/60'}`}
                      style={{ width: `${Math.max(2, Math.min(100, pct * 5))}%` }}
                    />
                  </div>
                  <span className="w-24 shrink-0 text-right text-[11px] text-slate-500">
                    {c.pagaron}/{c.altas} · <strong className="text-slate-700">{pct}%</strong>
                  </span>
                </div>
              )
            })}
          </div>
          <p className="mt-2 text-[11px] text-slate-400">
            La barra se llena al 20 %: por encima de eso, la semana fue excelente.
          </p>
        </Card>
      </div>

      <Card className="p-4">
        <h3 className="mb-3 text-sm font-semibold text-slate-700">Qué paquete se lleva la gente</h3>
        {(datos.por_paquete ?? []).length === 0 ? (
          <p className="text-sm text-slate-500">Todavía no hay pagos registrados.</p>
        ) : (
          <div className="space-y-1.5">
            {(datos.por_paquete ?? []).map((p) => (
              <div key={p.paquete} className="flex items-center justify-between gap-2 text-sm">
                <span className="text-slate-600">{p.paquete}</span>
                <span className="text-slate-500">
                  {p.pagos} pago{p.pagos === 1 ? '' : 's'} ·{' '}
                  <strong className="text-slate-800">Bs. {num(p.bs)}</strong>
                </span>
              </div>
            ))}
          </div>
        )}
      </Card>

      {/* La lista de trabajo. Es la parte del tablero que se convierte en
          dinero: gente que YA descargó un documento (sabe para qué sirve) y se
          está quedando sin créditos. */}
      <Card className="p-4">
        <div className="mb-1 flex items-center justify-between gap-2">
          <h3 className="text-sm font-semibold text-slate-700">A quién escribir hoy</h3>
          <Badge variant="amber">{oportunidades.length}</Badge>
        </div>
        <p className="mb-3 text-xs text-slate-500">
          Ya descargaron su documento y les quedan 2 créditos o menos. Ordenados por trabajo hecho:
          el de nueve PDC vale mucho más que el que se registró y no volvió.
        </p>

        {oportunidades.length === 0 ? (
          <p className="text-sm text-slate-500">Nadie en esta situación ahora mismo.</p>
        ) : (
          <div className="space-y-1.5">
            {mostradas.map((o) => (
              <div
                key={o.id}
                className="flex flex-wrap items-center justify-between gap-2 rounded-xl border border-border bg-surface px-3 py-2"
              >
                <div className="min-w-0">
                  <p className="truncate text-sm font-medium text-slate-800">{o.nombre}</p>
                  <p className="text-[11px] text-slate-500">
                    {o.pdcs} PDC · {o.descargas} descarga{Number(o.descargas) === 1 ? '' : 's'} · ⚡
                    {o.creditos}
                  </p>
                </div>
                <div className="flex shrink-0 items-center gap-2 text-xs">
                  {o.telefono ? (
                    <a
                      href={hrefWhatsAppSoporte({
                        telefono: o.telefono,
                        mensaje: 'tu trabajo en PDCFast',
                      })}
                      target="_blank"
                      rel="noopener noreferrer"
                      className="font-medium text-[#25D366] hover:underline"
                    >
                      WhatsApp
                    </a>
                  ) : (
                    <a
                      href={`mailto:${o.email}`}
                      className="font-medium text-primary hover:underline"
                    >
                      Correo
                    </a>
                  )}
                </div>
              </div>
            ))}
            {oportunidades.length > mostradas.length && (
              <button
                type="button"
                onClick={() => setVerTodas(true)}
                className="w-full rounded-xl border border-dashed border-border py-2 text-xs font-medium text-slate-500 hover:bg-surface"
              >
                Ver las {oportunidades.length - mostradas.length} restantes
              </button>
            )}
          </div>
        )}
      </Card>
    </div>
  )
}

const num = (v) => Number(v ?? 0)

/** Variación contra el periodo anterior. Sin base previa no se inventa un %. */
function delta(actual, previo) {
  const a = num(actual)
  const p = num(previo)
  if (!p) return a > 0 ? { txt: 'nuevo', sube: true } : null
  const pct = Math.round(((a - p) / p) * 100)
  if (pct === 0) return null
  return { txt: `${pct > 0 ? '+' : ''}${pct}%`, sube: pct > 0 }
}

function Kpi({ titulo, valor, pie, delta: d, destacado, alerta }) {
  return (
    <Card
      className={`p-3 ${destacado ? 'border-primary/30 bg-primary/5' : ''} ${
        alerta ? 'border-amber-300 bg-amber-50' : ''
      }`}
    >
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

function Escalones({ pasos }) {
  const tope = Math.max(...pasos.map((p) => p.n), 1)
  return (
    <div className="space-y-2">
      {pasos.map((p, i) => {
        const previo = i > 0 ? pasos[i - 1].n : null
        const pct = previo ? Math.round((p.n / Math.max(previo, 1)) * 100) : null
        return (
          <div key={p.k} className="flex items-center gap-3">
            <span className="w-36 shrink-0 text-xs text-slate-600">{p.k}</span>
            <div className="h-6 flex-1 overflow-hidden rounded-lg bg-slate-100">
              <div
                className="flex h-full items-center justify-end rounded-lg bg-primary px-2 text-[11px] font-semibold text-white"
                style={{ width: `${Math.max(8, Math.round((p.n / tope) * 100))}%` }}
              >
                {p.n}
              </div>
            </div>
            <span className="w-10 shrink-0 text-right text-[11px] text-slate-400">
              {pct !== null ? `${pct}%` : ''}
            </span>
          </div>
        )
      })}
    </div>
  )
}

function Barras({ serie, prefijo = '' }) {
  const puntos = Array.isArray(serie) ? serie : []
  const tope = Math.max(...puntos.map((p) => num(p.n)), 1)
  const total = puntos.reduce((a, p) => a + num(p.n), 0)
  return (
    <>
      <div className="flex h-24 items-end gap-[3px]">
        {puntos.map((p) => (
          <div
            key={p.d}
            title={`${p.d}: ${prefijo}${num(p.n)}`}
            className={`flex-1 rounded-t transition-colors ${
              num(p.n) > 0 ? 'bg-success/70 hover:bg-success' : 'bg-slate-100'
            }`}
            style={{ height: `${Math.max(2, Math.round((num(p.n) / tope) * 100))}%` }}
          />
        ))}
      </div>
      <div className="mt-1 flex justify-between text-[10px] text-slate-400">
        <span>hace 30 días</span>
        <span>
          {prefijo}
          {total} en el periodo
        </span>
      </div>
    </>
  )
}
