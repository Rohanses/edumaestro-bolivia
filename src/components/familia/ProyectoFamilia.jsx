import { useState } from 'react'
import { fechaLocal } from '../../lib/juegosFamilia/escalera.js'
import { img3d } from '../../lib/juegosFamilia/imagenes3d.js'
import {
  PREGUNTA_CIERRE,
  marcarPaso,
  pasosHechos,
  proyectoDelHijo,
} from '../../lib/familia/proyectoFamilia.js'

const ORDINAL = { 1: '1.er', 2: '2.°', 3: '3.er' }
// Un ícono 3D por fase, de los que ya usa CHISPA.
const ICONO_FASE = ['ic-lupa', 'ic-planta', 'ic-medalla']

/**
 * «🏘️ Proyecto en familia del trimestre», en la pantalla de papá y mamá (ver
 * lib/familia/proyectoFamilia.js). Va con los papás y no en la del niño: es
 * algo para hacer juntos, y la pantalla del niño sigue siendo para jugar.
 */
export default function ProyectoFamilia({ hijo, hoy = fechaLocal() }) {
  const proyecto = proyectoDelHijo(hijo, hoy)
  const [abierto, setAbierto] = useState(false)
  const [hechos, setHechos] = useState(() => (proyecto ? pasosHechos(hijo.id, proyecto) : []))
  if (!proyecto) return null
  const listo = hechos.length === proyecto.pasos.length

  return (
    <div className="rounded-2xl bg-success/10 p-3">
      <p className="font-display text-[15px] font-extrabold text-slate-900">
        <img
          src={img3d('esc-ciudad-teleferico')}
          alt=""
          className="mr-1 inline h-7 w-7 rounded-lg object-cover align-middle"
        />
        Proyecto en familia del {ORDINAL[proyecto.trimestre]} trimestre
      </p>
      <p className="mt-0.5 text-sm font-bold text-slate-800">{proyecto.titulo}</p>
      <div className="mt-1.5 flex items-center gap-1.5" aria-label={`${hechos.length} de 3 pasos`}>
        {proyecto.pasos.map((p, i) => (
          <span
            key={p.fase}
            className={`h-2.5 flex-1 rounded-full ${hechos.includes(i) ? 'bg-success' : 'bg-card'}`}
          />
        ))}
        <span className="ml-1 text-xs font-bold text-slate-600">{hechos.length} de 3</span>
      </div>

      {abierto ? (
        <div className="mt-2 space-y-2">
          <p className="text-sm leading-relaxed text-slate-700">{proyecto.problema}</p>
          <p className="text-xs text-slate-500">
            Usa lo que aprende en {proyecto.usa.join(' y ')}.
          </p>
          <ol className="space-y-2">
            {proyecto.pasos.map((p, i) => {
              const hecho = hechos.includes(i)
              return (
                <li key={p.fase} className="rounded-xl bg-card p-2.5">
                  <p className="flex items-center gap-1.5 text-[13px] font-extrabold text-slate-900">
                    <img src={img3d(ICONO_FASE[i])} alt="" className="h-6 w-6" />
                    {i + 1}. {p.fase} · {p.minutos} min
                  </p>
                  <p className="mt-0.5 text-sm leading-snug text-slate-700">{p.que}</p>
                  <button
                    type="button"
                    aria-pressed={hecho}
                    onClick={() => setHechos(marcarPaso(hijo.id, proyecto, i, !hecho))}
                    className={`mt-1.5 rounded-full px-3 py-1 text-xs font-bold ${
                      hecho ? 'bg-success text-white' : 'border border-success/40 text-success'
                    }`}
                  >
                    {hecho ? '✓ Lo hicimos' : 'Marcar: lo hicimos'}
                  </button>
                </li>
              )
            })}
          </ol>
          {listo ? (
            <p className="rounded-xl bg-card p-2.5 text-sm leading-snug text-slate-800">
              <img src={img3d('ic-trofeo')} alt="" className="float-left mr-2 h-10 w-10" />
              <b>¡Terminaron el proyecto del trimestre!</b> Para cerrar, conversen: «
              {PREGUNTA_CIERRE}» Cada uno dice una cosa que aprendió.
            </p>
          ) : null}
          <p className="text-[11px] leading-snug text-slate-500">
            Siempre con un adulto. Las marcas quedan sólo en este celular: no se sube ninguna foto
            ni dato.
          </p>
        </div>
      ) : null}
      <button
        type="button"
        onClick={() => setAbierto((v) => !v)}
        className="mt-1.5 text-sm font-bold text-primary"
        aria-expanded={abierto}
      >
        {abierto ? 'Cerrar' : 'Ver los 3 pasos ›'}
      </button>
    </div>
  )
}
