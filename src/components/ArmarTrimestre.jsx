import { useState } from 'react'
import { DEPORTES_SUGERIDOS, MAX_DEPORTES, deportesDelGrado, repartirMeses } from '../lib/armarTrimestre.js'

// Como los dice el maestro (el catálogo dice «Baloncesto» y «Fútbol»).
const NOMBRE = { baloncesto: 'Básquet', futbol: 'Fútbol / futsal' }
const ordinal = (m) => (m === 0 ? '1.er mes' : '2.º mes')

/**
 * «Armar mi trimestre» (pedido del usuario, 08-10-2026): por cada CURSO al que
 * le faltan PDC, el maestro marca de 2 a 4 deportes (3 sugeridos) en el orden en
 * que los va a trabajar y la app arma los PDC que faltan, con los temas que
 * casan con las guías de clase. Ve antes cómo queda cada PDC y cuánto cuesta.
 *
 * @param unidades [{ clave, etiqueta, grado, periodo, faltan: [num], usados: Set }]
 * @param onArmar  (unidad, deportes, { conProyecto }) => Promise
 * @param ocupado  la clave de la unidad que se está armando, o null
 */
export default function ArmarTrimestre({ unidades = [], area, onArmar, ocupado = null, progreso = '', hayProyecto = () => false }) {
  const [elegidos, setElegidos] = useState({})
  const [proyecto, setProyecto] = useState({})
  if (!unidades.length) return null

  const alternar = (clave, id) =>
    setElegidos((actual) => {
      const lista = actual[clave] ?? []
      if (lista.includes(id)) return { ...actual, [clave]: lista.filter((x) => x !== id) }
      if (lista.length >= MAX_DEPORTES) return actual
      return { ...actual, [clave]: [...lista, id] }
    })

  return (
    <div id="armar-trimestre" className="scroll-mt-4 space-y-3 rounded-xl border border-primary/30 bg-primary/5 p-3">
      <div>
        <p className="text-sm font-semibold text-slate-900">Armar mi trimestre</p>
        <p className="text-xs leading-5 text-slate-600">
          Elige los deportes que vas a trabajar y la app arma los PDC que faltan, mes por mes, con las guías,
          el cuadernillo y las evaluaciones listos. Los PDC que ya hiciste no se tocan.
        </p>
      </div>
      {unidades.map((u) => {
        const deportes = deportesDelGrado({ area, grado: u.grado }).map((d) => ({ ...d, nombre: NOMBRE[d.id] ?? d.nombre }))
        const lista = elegidos[u.clave] ?? []
        const plan = repartirMeses({ elegidos: lista, faltan: u.faltan, deportes, usados: u.usados })
        const nombre = (id) => deportes.find((d) => d.id === id)?.nombre ?? id
        const conProyecto = proyecto[u.clave] ?? false
        const armando = ocupado === u.clave
        return (
          <div key={u.clave} className="rounded-lg border border-slate-200 bg-card p-3">
            <p className="text-sm font-medium text-slate-800">
              {u.etiqueta} · {u.periodo}
            </p>
            <p className="mb-2 text-xs text-slate-500">
              {u.faltan.length === 1 ? `Falta el PDC ${u.faltan[0]}.` : `Faltan los PDC ${u.faltan.join(', ').replace(/, (\d)$/, ' y $1')}.`}{' '}
              Marca los deportes en el orden en que los trabajarás: lo sugerido son {DEPORTES_SUGERIDOS}, como trae
              el programa (hasta {MAX_DEPORTES}).
            </p>
            <div className="flex flex-wrap gap-1.5">
              {deportes.map((d) => {
                const i = lista.indexOf(d.id)
                const activo = i >= 0
                return (
                  <button
                    key={d.id}
                    type="button"
                    aria-pressed={activo}
                    onClick={() => alternar(u.clave, d.id)}
                    disabled={armando}
                    className={`rounded-full border px-3 py-1.5 text-xs font-semibold transition ${
                      activo ? 'border-primary bg-primary text-white' : 'border-slate-300 bg-card text-slate-700 hover:border-primary'
                    }`}
                  >
                    {activo ? `${i + 1}. ` : ''}
                    {d.nombre}
                    <span className={`ml-1 font-normal ${activo ? 'text-white/80' : 'text-slate-400'}`}>
                      · {d.meses === 1 ? '1 mes' : `${d.meses} meses`}
                    </span>
                  </button>
                )
              })}
            </div>
            {plan.length ? (
              <ul className="mt-2 space-y-0.5 text-xs text-slate-700">
                {plan.map((p) => (
                  <li key={p.num}>
                    <span className="font-semibold">PDC {p.num}:</span>{' '}
                    {p.partes
                      .map((x) =>
                        x.guias.length < 4
                          ? `${nombre(x.deporte)} (2 semanas)`
                          : `${nombre(x.deporte)}${(deportes.find((d) => d.id === x.deporte)?.meses ?? 1) > 1 ? ` (${ordinal(x.mes)})` : ''}`,
                      )
                      .join(' + ')}
                  </li>
                ))}
              </ul>
            ) : null}
            {lista.length > DEPORTES_SUGERIDOS ? (
              <p className="mt-1 text-xs text-amber-700">
                Con {lista.length} deportes, algunos quedan en 2 clases: alcanza para conocerlos, no para aprenderlos.
                Lo recomendable son {DEPORTES_SUGERIDOS}.
              </p>
            ) : null}
            {lista.length && plan.length < u.faltan.length ? (
              <p className="mt-1 text-xs text-amber-700">
                Con estos deportes alcanza para {plan.length} de {u.faltan.length} PDC: elige uno más.
              </p>
            ) : null}
            {!hayProyecto(u) ? (
              <label className="mt-2 flex cursor-pointer items-center gap-2 text-xs text-slate-700">
                <input
                  type="checkbox"
                  checked={conProyecto}
                  onChange={(e) => setProyecto((a) => ({ ...a, [u.clave]: e.target.checked }))}
                  className="h-4 w-4 accent-primary"
                />
                También el proyecto de demostración (opcional): ensayos en las clases y su calificación
              </label>
            ) : null}
            <div className="mt-2 flex flex-wrap items-center gap-2">
              <button
                type="button"
                onClick={() => onArmar(u, plan, { conProyecto })}
                disabled={!plan.length || Boolean(ocupado)}
                className="rounded-lg bg-primary px-4 py-2 text-sm font-semibold text-white hover:bg-primary/90 disabled:opacity-50"
              >
                {armando ? 'Armando…' : plan.length ? `Armar ${plan.length === 1 ? 'el PDC' : `los ${plan.length} PDC`} · ⚡${plan.length}` : 'Elige los deportes'}
              </button>
              {armando && progreso ? <span className="text-xs text-slate-600">{progreso}</span> : null}
            </div>
          </div>
        )
      })}
    </div>
  )
}
