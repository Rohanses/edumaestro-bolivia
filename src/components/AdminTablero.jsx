import Card from './ui/Card.jsx'

/**
 * El tablero del panel: embudo, curvas y dinero.
 *
 * POR QUÉ SIN LIBRERÍA DE GRÁFICOS. La CSP del sitio bloquea todo lo externo y
 * el bundle ya avisa de chunks grandes; para seis barras y dos series de 30
 * puntos, `div`s con altura y un `polyline` de SVG hacen el mismo trabajo sin
 * sumar 200 KB al panel.
 *
 * QUÉ SE MUESTRA Y QUÉ NO. Los contadores del plan Pro se fueron: ese modelo
 * murió el 28-08 y el panel seguía enseñando «Pro activos» y «Por vencer en 7
 * días» como si mandaran. Lo que queda es lo que cambia decisiones — dónde se
 * cae la gente, cuánta entra cada día y cuánto dinero real entró.
 */
export default function AdminTablero({ datos, pagosFamiliaPendientes = 0, familias = null }) {
  if (!datos) {
    return <Card className="h-40 animate-pulse bg-slate-100" />
  }

  const e = datos.embudo ?? {}
  const d = datos.dinero ?? {}
  const pasos = [
    { k: 'Se registran', n: e.registrados ?? 0 },
    { k: 'Empiezan un PDC', n: e.empezaron ?? 0 },
    { k: 'Lo guardan', n: e.guardaron ?? 0 },
    { k: 'Lo descargan', n: e.descargaron ?? 0 },
    { k: 'Se quedan sin créditos', n: e.sin_saldo ?? 0 },
    { k: 'Pagan', n: e.pagaron ?? 0 },
  ]
  const tope = Math.max(...pasos.map((p) => p.n), 1)
  // Los pagos del Pase familia van en otra tabla y el tablero de la base sólo
  // contaba los de maestros: un pago de familia esperaba sin que se viera aquí.
  const pagos = (datos.comprobantes_pendientes ?? 0) + (pagosFamiliaPendientes ?? 0)

  return (
    <div className="space-y-3">
      <div className="grid grid-cols-2 gap-2 sm:grid-cols-4">
        <Dato titulo="Maestros" valor={datos.usuarios} pie={`+${datos.usuarios_30d} en 30 días`} />
        <Dato titulo="PDC creados" valor={datos.pdcs} pie={`+${datos.pdcs_30d} en 30 días`} />
        <Dato
          titulo="Bs. este mes"
          valor={Number(d.bs_mes ?? 0)}
          pie={`Bs. ${Number(d.bs_total ?? 0)} en total`}
          destacado
        />
        <Dato
          titulo="Por atender"
          valor={pagos + (datos.reportes_abiertos ?? 0)}
          pie={`${pagos} pagos · ${datos.reportes_abiertos ?? 0} mensajes`}
        />
      </div>

      {/* Las familias se cuentan aparte: «Maestros» y el embudo son sólo de
          maestros, y una familia no compra PDC. */}
      {familias ? (
        <PanelFamilias f={familias} />
      ) : (
        datos.familias && (
          <div className="grid grid-cols-2 gap-2 sm:grid-cols-4">
            <Dato
              titulo="Familias"
              valor={datos.familias.cuentas ?? 0}
              pie={`+${datos.familias.cuentas_30d ?? 0} en 30 días`}
            />
            <Dato
              titulo="Con su hijo vinculado"
              valor={datos.familias.vinculadas ?? 0}
              pie={`${datos.familias.registros_7d ?? 0} actividades en 7 días`}
            />
          </div>
        )
      )}

      {/* El embudo: dónde se cae la gente. Cada barra lleva el % respecto al
          paso ANTERIOR, que es el que dice dónde está el agujero. */}
      <Card className="p-4">
        <h3 className="mb-3 text-sm font-semibold text-slate-700">Dónde se queda la gente</h3>
        <div className="space-y-2">
          {pasos.map((p, i) => {
            const previo = i > 0 ? pasos[i - 1].n : null
            const pct = previo ? Math.round((p.n / Math.max(previo, 1)) * 100) : null
            // «Se quedan sin créditos» no es una pérdida del embudo sino el
            // momento de vender: no se mide contra el paso anterior.
            const esMuro = p.k.startsWith('Se quedan')
            return (
              <div key={p.k} className="flex items-center gap-3">
                <span className="w-40 shrink-0 text-xs text-slate-600">{p.k}</span>
                <div className="h-6 flex-1 overflow-hidden rounded-lg bg-slate-100">
                  <div
                    className={`flex h-full items-center justify-end rounded-lg px-2 text-[11px] font-semibold text-white ${
                      esMuro ? 'bg-amber-500' : 'bg-primary'
                    }`}
                    style={{ width: `${Math.max(6, Math.round((p.n / tope) * 100))}%` }}
                  >
                    {p.n}
                  </div>
                </div>
                <span className="w-12 shrink-0 text-right text-[11px] text-slate-400">
                  {pct !== null && !esMuro ? `${pct}%` : ''}
                </span>
              </div>
            )
          })}
        </div>
      </Card>

      <div className="grid gap-3 sm:grid-cols-2">
        <Serie titulo="Altas por día (30 días)" serie={datos.altas_dia} />
        <Serie titulo="PDC por día (30 días)" serie={datos.pdcs_dia} />
      </div>

      <div className="grid gap-3 sm:grid-cols-2">
        <Card className="p-4">
          <h3 className="mb-3 text-sm font-semibold text-slate-700">PDC por nivel</h3>
          <Reparto datos={datos.pdcs_por_nivel} />
        </Card>

        <Card className="p-4">
          <h3 className="mb-3 text-sm font-semibold text-slate-700">Créditos</h3>
          <dl className="space-y-1.5 text-sm">
            <Fila k="Vendidos" v={d.vendidos} />
            <Fila k="Regalados (bienvenida y ajustes)" v={d.regalados} />
            <Fila k="Consumidos" v={d.consumidos} />
            <Fila k="En circulación (sin gastar)" v={d.en_circulacion} destacado />
          </dl>
          <p className="mt-2 text-xs text-slate-500">
            Lo que está en circulación es trabajo ya pagado que los maestros aún no usaron.
          </p>
        </Card>
      </div>
    </div>
  )
}

function Dato({ titulo, valor, pie, destacado }) {
  return (
    <Card className={`p-3 ${destacado ? 'border-primary/30 bg-primary/5' : ''}`}>
      <p className="text-xs text-slate-500">{titulo}</p>
      <p className="text-2xl font-bold text-slate-900">{valor ?? 0}</p>
      {pie && <p className="text-[11px] text-slate-500">{pie}</p>}
    </Card>
  )
}

function Fila({ k, v, destacado }) {
  return (
    <div className="flex items-baseline justify-between gap-2">
      <dt className="text-slate-600">{k}</dt>
      <dd className={`font-semibold ${destacado ? 'text-primary' : 'text-slate-800'}`}>
        ⚡ {Number(v ?? 0)}
      </dd>
    </div>
  )
}

/**
 * Una serie de 30 días como barras. Los días vacíos vienen incluidos desde la
 * base a propósito: sin ellos la curva une dos picos separados por una semana
 * muerta y parece actividad sostenida.
 */
function Serie({ titulo, serie }) {
  const puntos = Array.isArray(serie) ? serie : []
  const tope = Math.max(...puntos.map((p) => Number(p.n) || 0), 1)
  const total = puntos.reduce((a, p) => a + (Number(p.n) || 0), 0)
  return (
    <Card className="p-4">
      <div className="mb-3 flex items-baseline justify-between">
        <h3 className="text-sm font-semibold text-slate-700">{titulo}</h3>
        <span className="text-xs text-slate-500">{total} en total</span>
      </div>
      <div className="flex h-24 items-end gap-[3px]">
        {puntos.map((p) => (
          <div
            key={p.d}
            title={`${p.d}: ${p.n}`}
            className="flex-1 rounded-t bg-primary/70 transition-colors hover:bg-primary"
            style={{ height: `${Math.max(2, Math.round(((Number(p.n) || 0) / tope) * 100))}%` }}
          />
        ))}
      </div>
      <div className="mt-1 flex justify-between text-[10px] text-slate-400">
        <span>hace 30 días</span>
        <span>hoy</span>
      </div>
    </Card>
  )
}

function Reparto({ datos }) {
  const filas = Object.entries(datos ?? {}).sort((a, b) => b[1] - a[1])
  const tope = Math.max(...filas.map(([, n]) => n), 1)
  if (filas.length === 0) return <p className="text-sm text-slate-500">Sin datos.</p>
  return (
    <div className="space-y-1.5">
      {filas.map(([nivel, n]) => (
        <div key={nivel} className="flex items-center gap-2">
          <span className="w-24 shrink-0 truncate text-xs text-slate-600">{nivel}</span>
          <div className="h-4 flex-1 overflow-hidden rounded bg-slate-100">
            <div
              className="h-full rounded bg-primary/70"
              style={{ width: `${Math.max(4, Math.round((n / tope) * 100))}%` }}
            />
          </div>
          <span className="w-10 shrink-0 text-right text-xs text-slate-500">{n}</span>
        </div>
      ))}
    </div>
  )
}

/**
 * Las familias en tres preguntas: cuántas hay, si están usando la app y si
 * pagan. Los hijos se cuentan por su pase (prueba de 3 días, pase pagado o
 * promo, vencido): es lo que dice cuántos se quedan cuando se reabra el espacio.
 */
export function PanelFamilias({ f }) {
  const hijos = Number(f.hijos ?? 0)
  const partes = [
    { k: 'En prueba', n: Number(f.hijos_prueba ?? 0), c: 'bg-amber-400' },
    { k: 'Con pase o promo', n: Number(f.hijos_pase ?? 0), c: 'bg-success' },
    { k: 'Vencidos', n: Number(f.hijos_vencidos ?? 0), c: 'bg-slate-300' },
  ]
  return (
    <Card className="p-4">
      <div className="mb-3 flex items-baseline justify-between gap-2">
        <h3 className="text-sm font-semibold text-slate-700">👪 Espacio familia</h3>
        {Number(f.pagos_pendientes ?? 0) > 0 && (
          <span className="rounded-full bg-amber-100 px-2 py-0.5 text-[11px] font-semibold text-amber-800">
            {f.pagos_pendientes} pagos por revisar
          </span>
        )}
      </div>
      <div className="grid grid-cols-2 gap-2 sm:grid-cols-4">
        <Dato
          titulo="Cuentas de familia"
          valor={f.cuentas ?? 0}
          pie={`+${f.cuentas_30d ?? 0} en 30 días`}
        />
        <Dato
          titulo="Con al menos un hijo"
          valor={f.con_hijo ?? 0}
          pie={`${hijos} hijos registrados`}
        />
        <Dato
          titulo="Usaron en 7 días"
          valor={f.activas_7d ?? 0}
          pie={`${f.jugaron_7d ?? 0} hijos jugaron · ${f.casa_7d ?? 0} en casa`}
        />
        <Dato
          titulo="Bs. de familias este mes"
          valor={Number(f.bs_mes ?? 0)}
          pie={`Bs. ${Number(f.bs_total ?? 0)} en total`}
          destacado
        />
      </div>
      <p className="mb-1.5 mt-4 text-xs font-medium text-slate-600">Los hijos según su pase</p>
      <div className="flex h-6 overflow-hidden rounded-lg bg-slate-100">
        {partes.map((p) =>
          p.n > 0 ? (
            <div
              key={p.k}
              className={`flex items-center justify-center text-[11px] font-semibold text-white ${p.c}`}
              style={{ width: `${(p.n / Math.max(hijos, 1)) * 100}%` }}
              title={`${p.k}: ${p.n}`}
            >
              {p.n}
            </div>
          ) : null,
        )}
      </div>
      <div className="mt-2 flex flex-wrap gap-x-4 gap-y-1 text-xs text-slate-600">
        {partes.map((p) => (
          <span key={p.k} className="inline-flex items-center gap-1.5">
            <span className={`h-2.5 w-2.5 rounded-full ${p.c}`} aria-hidden="true" />
            {p.k}: <strong>{p.n}</strong>
          </span>
        ))}
      </div>
      <p className="mt-3 text-xs text-slate-500">
        Promo hasta diciembre: {f.familias_promo ?? 0} familias ({f.hijos_promo ?? 0} hijos). Pases
        pagados con créditos en 30 días: {f.creditos_pase_30d ?? 0} créditos.
      </p>
    </Card>
  )
}
