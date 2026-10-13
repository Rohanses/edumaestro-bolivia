import { MIN_PASOS_TAREA, RUTINAS_SUGERIDAS } from '../constants/analisisTarea.js'
import { ESCALA_APOYOS, SIN_OPORTUNIDAD } from '../constants/evaluacionEspecial.js'
import {
  avanceDeTarea,
  criterioDesdeTarea,
  nivelApoyoDeTarea,
  pasoCritico,
  pasoVacio,
  tareaDesdeRutina,
  tareaVacia,
  validarAnalisisTarea,
} from '../lib/analisisTarea.js'
import { etiquetaApoyo } from '../lib/evaluacionEspecial.js'
import Card from './ui/Card.jsx'
import Button from './ui/Button.jsx'

const inputBase =
  'w-full rounded-lg border border-border bg-surface p-2 text-sm text-slate-800 placeholder:text-slate-400 focus:border-primary focus:outline-none focus:ring-1 focus:ring-primary'

/**
 * ANÁLISIS DE TAREA POR PASOS — Modalidad Directa.
 *
 * Parte una rutina de la vida diaria en pasos observables y registra el apoyo
 * de CADA paso. Es lo que vuelve verificable un A.O.C.A.: sin él, «necesita
 * apoyo» no dice en qué momento de la rutina aparece la ayuda ni por dónde
 * empezar a retirarla.
 *
 * El bloque es opcional: una rutina a medio escribir avisa, no bloquea. Lo
 * único que se impide es dejar una rutina con nombre y sin pasos, que en el
 * documento saldría como una tabla vacía.
 */
export default function AnalisisTarea({ pdc, onChange }) {
  const analisis = pdc.analisisTarea ?? []
  const observaciones = validarAnalisisTarea(analisis)

  const setTareas = (tareas) => onChange({ ...pdc, analisisTarea: tareas })

  const setTarea = (i, parcial) =>
    setTareas(analisis.map((t, k) => (k === i ? { ...t, ...parcial } : t)))

  const setPaso = (i, j, parcial) =>
    setTarea(i, { pasos: analisis[i].pasos.map((p, k) => (k === j ? { ...p, ...parcial } : p)) })

  const agregarPaso = (i) => setTarea(i, { pasos: [...analisis[i].pasos, pasoVacio()] })

  const quitarPaso = (i, j) => setTarea(i, { pasos: analisis[i].pasos.filter((_, k) => k !== j) })

  // El orden de la cadena es el instrumento: un paso fuera de sitio describe
  // otra rutina.
  const moverPaso = (i, j, delta) => {
    const destino = j + delta
    const pasos = [...analisis[i].pasos]
    if (destino < 0 || destino >= pasos.length) return
    ;[pasos[j], pasos[destino]] = [pasos[destino], pasos[j]]
    setTarea(i, { pasos })
  }

  const agregarCriterio = (i) =>
    onChange({
      ...pdc,
      criteriosCualitativos: [
        ...(pdc.criteriosCualitativos ?? []),
        criterioDesdeTarea(analisis[i]),
      ],
    })

  return (
    <Card>
      <h3 className="text-sm font-semibold text-slate-900">Análisis de tarea por pasos</h3>
      <p className="mb-3 mt-1 text-xs text-slate-500">
        Parte la rutina en pasos que <strong>se vean hacer</strong> y anota qué apoyo necesita en
        cada uno. Es lo que sustenta un A.O.C.A.: muestra en qué paso está la ayuda y por dónde
        empezar a retirarla. El apoyo de la rutina completa es el del paso que más ayuda necesita
        —una cadena no se domina a medias—.
      </p>

      {analisis.length === 0 && (
        <div className="mb-3 rounded-lg border border-dashed border-border p-3">
          <p className="mb-2 text-center text-xs text-slate-400">
            Empieza con una rutina ya desglosada y ajústala al estudiante.
          </p>
          <div className="flex flex-wrap justify-center gap-2">
            {RUTINAS_SUGERIDAS.map((r) => (
              <button
                key={r.tarea}
                type="button"
                onClick={() => setTareas([...analisis, tareaDesdeRutina(r)])}
                className="rounded-full border border-border bg-card px-3 py-1.5 text-xs font-medium text-slate-600 transition-colors hover:border-primary hover:text-primary"
              >
                + {r.tarea}
              </button>
            ))}
          </div>
        </div>
      )}

      <div className="space-y-3">
        {analisis.map((t, i) => {
          const nivel = nivelApoyoDeTarea(t)
          const { total, observados, independientes } = avanceDeTarea(t)
          const critico = pasoCritico(t)
          const obsDeTarea = observaciones.filter((o) => o.indice === i)

          return (
            <div key={i} className="rounded-xl border border-border p-3">
              <div className="mb-2 flex items-start gap-2">
                <input
                  value={t.tarea ?? ''}
                  onChange={(e) => setTarea(i, { tarea: e.target.value })}
                  placeholder="Rutina. Ej.: Lavado de manos"
                  className={`${inputBase} font-medium`}
                />
                <button
                  type="button"
                  onClick={() => setTareas(analisis.filter((_, k) => k !== i))}
                  aria-label={`Quitar la rutina ${i + 1}`}
                  className="shrink-0 rounded-lg px-2 py-1 text-slate-400 hover:bg-surface hover:text-danger"
                >
                  ✕
                </button>
              </div>

              <div className="space-y-2">
                {(t.pasos ?? []).map((p, j) => (
                  <div key={j} className="flex items-start gap-2">
                    <span className="w-5 shrink-0 pt-2 text-right text-xs text-slate-400">
                      {j + 1}
                    </span>
                    <div className="min-w-0 flex-1 space-y-1">
                      <input
                        value={p.paso ?? ''}
                        onChange={(e) => setPaso(i, j, { paso: e.target.value })}
                        placeholder="Acción observable. Ej.: Abre la llave"
                        className={inputBase}
                      />
                      <div className="flex flex-wrap gap-1.5">
                        <select
                          aria-label={`Nivel de apoyo del paso ${j + 1}`}
                          value={String(p.nivelApoyo ?? SIN_OPORTUNIDAD)}
                          onChange={(e) => {
                            const v = e.target.value
                            setPaso(i, j, {
                              nivelApoyo: v === SIN_OPORTUNIDAD ? SIN_OPORTUNIDAD : Number(v),
                            })
                          }}
                          className={`${inputBase} w-auto flex-1 text-xs`}
                        >
                          <option value={SIN_OPORTUNIDAD}>Sin observar todavía</option>
                          {ESCALA_APOYOS.map((e) => (
                            <option key={e.nivel} value={e.nivel}>
                              {e.nivel} · {e.etiqueta}
                            </option>
                          ))}
                        </select>
                        <input
                          value={p.observacion ?? ''}
                          onChange={(e) => setPaso(i, j, { observacion: e.target.value })}
                          placeholder="Observación del paso (opcional)"
                          className={`${inputBase} flex-1 text-xs`}
                        />
                      </div>
                    </div>
                    <div className="flex shrink-0 flex-col">
                      <button
                        type="button"
                        onClick={() => moverPaso(i, j, -1)}
                        disabled={j === 0}
                        aria-label={`Subir el paso ${j + 1}`}
                        className="rounded px-1 text-xs text-slate-400 hover:text-primary disabled:opacity-30"
                      >
                        ▲
                      </button>
                      <button
                        type="button"
                        onClick={() => moverPaso(i, j, 1)}
                        disabled={j === (t.pasos?.length ?? 0) - 1}
                        aria-label={`Bajar el paso ${j + 1}`}
                        className="rounded px-1 text-xs text-slate-400 hover:text-primary disabled:opacity-30"
                      >
                        ▼
                      </button>
                      <button
                        type="button"
                        onClick={() => quitarPaso(i, j)}
                        aria-label={`Quitar el paso ${j + 1}`}
                        className="rounded px-1 text-xs text-slate-400 hover:text-danger"
                      >
                        ✕
                      </button>
                    </div>
                  </div>
                ))}
              </div>

              <button
                type="button"
                onClick={() => agregarPaso(i)}
                className="mt-2 text-xs font-medium text-primary hover:underline"
              >
                + Agregar paso
              </button>

              <div className="mt-2 rounded-lg bg-surface p-2 text-[11px] text-slate-600">
                <p>
                  <span className="text-slate-500">Apoyo de la rutina:</span>{' '}
                  <strong>{etiquetaApoyo(nivel) || 'sin observar todavía'}</strong> ·{' '}
                  {independientes} de {total} pasos sin ayuda
                  {observados < total && ` · ${total - observados} sin observar`}
                </p>
                {critico && (
                  <p className="mt-0.5 text-slate-500">
                    Empieza por el paso {critico.numero} («{critico.paso}»): es el que más apoyo
                    necesita.
                  </p>
                )}
              </div>

              {obsDeTarea.map((o, k) => (
                <p
                  key={k}
                  className={`mt-1.5 text-[11px] ${o.tipo === 'error' ? 'text-danger' : 'text-slate-500'}`}
                >
                  {o.tipo === 'error' ? '⚠ ' : '· '}
                  {o.mensaje}
                </p>
              ))}

              {total >= MIN_PASOS_TAREA && (
                <button
                  type="button"
                  onClick={() => agregarCriterio(i)}
                  className="mt-2 text-xs font-medium text-primary hover:underline"
                >
                  Llevar esta rutina a los criterios de evaluación
                </button>
              )}
            </div>
          )
        })}
      </div>

      <div className="mt-3 flex flex-wrap gap-2">
        <Button variant="secondary" onClick={() => setTareas([...analisis, tareaVacia()])}>
          + Agregar rutina
        </Button>
        {analisis.length > 0 &&
          RUTINAS_SUGERIDAS.filter((r) => !analisis.some((t) => t.tarea === r.tarea)).map((r) => (
            <button
              key={r.tarea}
              type="button"
              onClick={() => setTareas([...analisis, tareaDesdeRutina(r)])}
              className="rounded-full border border-border bg-card px-3 py-1.5 text-xs font-medium text-slate-500 transition-colors hover:border-primary hover:text-primary"
            >
              + {r.tarea}
            </button>
          ))}
      </div>
    </Card>
  )
}
