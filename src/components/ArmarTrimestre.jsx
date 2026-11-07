import { useState } from 'react'
import {
  DEPORTES_SUGERIDOS,
  MAX_DEPORTES,
  deportesDelGrado,
  describirPdc,
  nombreDeporte,
  repartirMeses,
} from '../lib/armarTrimestre.js'

/**
 * «Armar mi trimestre» (pedido del usuario, 08-10-2026): por cada CURSO al que
 * le faltan PDC, el maestro marca de 2 a 4 deportes (3 sugeridos) en el orden en
 * que los va a trabajar y la app arma los PDC que faltan, con los temas que
 * casan con las guías de clase. Ve antes cómo queda cada PDC y cuánto cuesta;
 * el avance y el resultado se ven en ArmadoEnCurso.
 *
 * @param unidades [{ clave, etiqueta, grado, periodo, faltan: [num], usados: Set }]
 * @param onArmar  (unidad, deportes, { conProyecto }) => Promise
 * @param ocupado  la clave de la unidad que se está armando, o null
 */
export default function ArmarTrimestre({
  unidades = [],
  area,
  onArmar,
  ocupado = null,
  hayProyecto = () => false,
}) {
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
    <div
      id="armar-trimestre"
      className="scroll-mt-4 space-y-3 rounded-xl border border-primary/30 bg-primary/5 p-3"
    >
      <div>
        <p className="text-sm font-semibold text-slate-900">Armar mi trimestre</p>
        <p className="text-xs leading-5 text-slate-600">
          Elige los deportes que vas a trabajar y la app arma los PDC que faltan, mes por mes, con
          las guías, el cuadernillo y las evaluaciones listos. Los PDC que ya hiciste no se tocan.
        </p>
      </div>
      {unidades.map((u) => {
        const deportes = deportesDelGrado({ area, grado: u.grado })
        const meses = Object.fromEntries(deportes.map((d) => [d.id, d.meses]))
        const lista = elegidos[u.clave] ?? []
        const plan = repartirMeses({
          elegidos: lista,
          faltan: u.faltan,
          deportes,
          usados: u.usados,
        })
        const conProyecto = proyecto[u.clave] ?? false
        const armando = ocupado === u.clave
        return (
          <div key={u.clave} className="rounded-lg border border-slate-200 bg-card p-3">
            <p className="text-sm font-medium text-slate-800">
              {u.etiqueta} · {u.periodo}
            </p>
            <p className="mb-2 text-xs text-slate-500">
              {u.faltan.length === 1
                ? `Falta el PDC ${u.faltan[0]}.`
                : `Faltan los PDC ${u.faltan.join(', ').replace(/, (\d)$/, ' y $1')}.`}
            </p>
            <p className="mb-1.5 text-xs font-semibold text-slate-700">
              1. Marca los deportes en el orden en que los trabajarás{' '}
              <span className="font-normal text-slate-500">
                (lo sugerido son {DEPORTES_SUGERIDOS}, como trae el programa; hasta {MAX_DEPORTES})
              </span>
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
                      activo
                        ? 'border-primary bg-primary text-white'
                        : 'border-slate-300 bg-card text-slate-700 hover:border-primary'
                    }`}
                  >
                    {activo ? `${i + 1}. ` : ''}
                    {nombreDeporte(d.id)}
                    <span
                      className={`ml-1 font-normal ${activo ? 'text-white/80' : 'text-slate-400'}`}
                    >
                      · {d.meses === 1 ? '1 mes' : `${d.meses} meses`}
                    </span>
                  </button>
                )
              })}
            </div>
            {plan.length ? (
              <>
                <p className="mb-1 mt-3 text-xs font-semibold text-slate-700">
                  2. Así quedará cada PDC
                </p>
                <ul className="space-y-0.5 rounded-md bg-primary/5 px-2.5 py-1.5 text-xs text-slate-700">
                  {plan.map((p) => (
                    <li key={p.num}>
                      <span className="font-semibold">PDC {p.num}:</span>{' '}
                      {describirPdc(p.partes, meses)}
                    </li>
                  ))}
                </ul>
              </>
            ) : null}
            {lista.length > DEPORTES_SUGERIDOS ? (
              <p className="mt-1 text-xs text-amber-700">
                Con {lista.length} deportes, algunos quedan en 2 clases: alcanza para conocerlos, no
                para aprenderlos. Lo recomendable son {DEPORTES_SUGERIDOS}.
              </p>
            ) : null}
            {lista.length && plan.length < u.faltan.length ? (
              <p className="mt-1 text-xs text-amber-700">
                Con estos deportes alcanza para {plan.length} de {u.faltan.length} PDC: elige uno
                más.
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
                También el proyecto de demostración (opcional): ensayos en las clases y su
                calificación
              </label>
            ) : null}
            <div className="mt-3">
              {plan.length ? (
                <button
                  type="button"
                  onClick={() => onArmar(u, plan, { conProyecto })}
                  disabled={Boolean(ocupado)}
                  className="rounded-lg bg-primary px-4 py-2 text-sm font-semibold text-white hover:bg-primary/90 disabled:opacity-50"
                >
                  {armando
                    ? 'Armando…'
                    : `3. Armar ${plan.length === 1 ? 'el PDC' : `los ${plan.length} PDC`} · ⚡${plan.length}`}
                </button>
              ) : (
                // Antes era un botón gris «Elige los deportes» que parecía el de
                // armar y no hacía nada al tocarlo (usuario, 09-10-2026).
                <p className="text-xs text-slate-500">
                  Marca al menos un deporte arriba y aparecerá el botón para armar.
                </p>
              )}
            </div>
          </div>
        )
      })}
    </div>
  )
}
