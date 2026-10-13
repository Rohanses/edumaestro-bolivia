import {
  DIMENSIONES,
  ESCALA_APOYOS,
  INDICADORES_CUALITATIVOS,
  SIN_OPORTUNIDAD,
} from '../constants/evaluacionEspecial.js'
import {
  criterioVacio,
  etiquetaApoyo,
  indicadorSugerido,
  motivoDelIndicador,
} from '../lib/evaluacionEspecial.js'
import Card from './ui/Card.jsx'
import Button from './ui/Button.jsx'

const inputBase =
  'w-full rounded-lg border border-border bg-surface p-2 text-sm text-slate-800 placeholder:text-slate-400 focus:border-primary focus:outline-none focus:ring-1 focus:ring-primary'

/**
 * Bloque de EVALUACIÓN CUALITATIVA de Educación Especial, Modalidad Directa.
 *
 * Sustituye la escala numérica de Educación Regular, que no corresponde a este
 * subsistema. Tiene tres partes que funcionan como un sistema, no como campos
 * sueltos:
 *
 *  1. LÍNEA DE BASE — se levanta observando rutinas reales los primeros días.
 *     Es la referencia contra la que se compara el avance del propio estudiante.
 *  2. NIVEL DE APOYO — describe CÓMO se desempeñó. Es lo que vuelve sustentable
 *     un A.O.C.A. y permite planificar la retirada gradual de la ayuda.
 *  3. GENERALIZACIÓN — en cuántos ambientes y con cuántas personas se demostró.
 *     Sin ella no puede registrarse A.O.S.A.
 *
 * El indicador se SUGIERE a partir de lo anterior, pero lo decide el maestro:
 * quien observó es quien registra. Lo que la app impide es un A.O.S.A. sin
 * sustento, que es lo que el reglamento prohíbe.
 */
export default function EvaluacionEspecial({ pdc, onChange }) {
  const lineaBase = pdc.lineaBase ?? []
  const criterios = pdc.criteriosCualitativos ?? []

  const setLinea = (i, registro) =>
    onChange({
      ...pdc,
      lineaBase: lineaBase.map((l, k) => (k === i ? { ...l, registro } : l)),
    })

  const setCriterio = (i, parcial) =>
    onChange({
      ...pdc,
      criteriosCualitativos: criterios.map((c, k) => (k === i ? { ...c, ...parcial } : c)),
    })

  const agregar = () => onChange({ ...pdc, criteriosCualitativos: [...criterios, criterioVacio()] })

  const quitar = (i) =>
    onChange({ ...pdc, criteriosCualitativos: criterios.filter((_, k) => k !== i) })

  return (
    <div className="space-y-4">
      {/* ── Línea de base ── */}
      <Card>
        <h3 className="text-sm font-semibold text-slate-900">Línea de base funcional</h3>
        <p className="mb-3 mt-1 text-xs text-slate-500">
          Obsérvala en rutinas reales durante los primeros días, sin anticipar ayudas que oculten lo
          que el estudiante ya hace. Es la referencia contra la que se mide su avance:{' '}
          <strong>el progreso se compara con su propia línea de base</strong>, no con el desempeño
          de otros estudiantes.
        </p>
        <div className="space-y-2">
          {lineaBase.map((l, i) => (
            <div key={l.id} className="rounded-lg border border-border p-2">
              <p className="text-xs font-medium text-slate-700">{l.habilidad}</p>
              <p className="mb-1 text-[11px] text-slate-400">{l.pregunta}</p>
              <input
                value={l.registro ?? ''}
                onChange={(e) => setLinea(i, e.target.value)}
                placeholder="Lo observado…"
                className={inputBase}
              />
            </div>
          ))}
        </div>
      </Card>

      {/* ── Criterios con indicador cualitativo ── */}
      <Card>
        <h3 className="text-sm font-semibold text-slate-900">
          Criterios de evaluación cualitativa
        </h3>
        <p className="mb-3 mt-1 text-xs text-slate-500">
          En Modalidad Directa se registra con los indicadores oficiales{' '}
          <strong>N.A.O. · A.O.C.A. · A.O.S.A.</strong>, no con puntaje. El apoyo y la
          generalización determinan cuál corresponde.
        </p>

        {criterios.length === 0 && (
          <p className="mb-3 rounded-lg border border-dashed border-border p-3 text-center text-xs text-slate-400">
            Aún no agregaste criterios observables.
          </p>
        )}

        <div className="space-y-3">
          {criterios.map((c, i) => {
            const sugerido = indicadorSugerido(c)
            const motivo = motivoDelIndicador(c)
            return (
              <div key={i} className="rounded-xl border border-border p-3">
                <div className="mb-2 flex items-start gap-2">
                  <input
                    value={c.criterio ?? ''}
                    onChange={(e) => setCriterio(i, { criterio: e.target.value })}
                    placeholder="Criterio observable. Ej.: Sigue la secuencia de lavado de manos"
                    className={inputBase}
                  />
                  <button
                    type="button"
                    onClick={() => quitar(i)}
                    aria-label={`Quitar criterio ${i + 1}`}
                    className="shrink-0 rounded-lg px-2 py-1 text-slate-400 hover:bg-surface hover:text-danger"
                  >
                    ✕
                  </button>
                </div>

                <div className="grid gap-2 sm:grid-cols-2">
                  <label className="text-xs text-slate-600">
                    Dimensión
                    <select
                      value={c.dimension ?? 'Hacer'}
                      onChange={(e) => setCriterio(i, { dimension: e.target.value })}
                      className={inputBase}
                    >
                      {DIMENSIONES.map((d) => (
                        <option key={d}>{d}</option>
                      ))}
                    </select>
                  </label>

                  <label className="text-xs text-slate-600">
                    Nivel de apoyo
                    <select
                      value={String(c.nivelApoyo ?? SIN_OPORTUNIDAD)}
                      onChange={(e) => {
                        const v = e.target.value
                        setCriterio(i, {
                          nivelApoyo: v === SIN_OPORTUNIDAD ? SIN_OPORTUNIDAD : Number(v),
                        })
                      }}
                      className={inputBase}
                    >
                      <option value={SIN_OPORTUNIDAD}>{etiquetaApoyo(SIN_OPORTUNIDAD)}</option>
                      {ESCALA_APOYOS.map((e) => (
                        <option key={e.nivel} value={e.nivel}>
                          {e.nivel} · {e.etiqueta}
                        </option>
                      ))}
                    </select>
                  </label>

                  <label className="text-xs text-slate-600">
                    Ambientes donde se demostró
                    <input
                      type="number"
                      min="0"
                      value={c.contextos ?? 0}
                      onChange={(e) => setCriterio(i, { contextos: Number(e.target.value) })}
                      className={inputBase}
                    />
                  </label>

                  <label className="text-xs text-slate-600">
                    Personas distintas
                    <input
                      type="number"
                      min="0"
                      value={c.personas ?? 0}
                      onChange={(e) => setCriterio(i, { personas: Number(e.target.value) })}
                      className={inputBase}
                    />
                  </label>
                </div>

                <label className="mt-2 flex items-center gap-2 text-xs text-slate-600">
                  <input
                    type="checkbox"
                    checked={!!c.logrado}
                    onChange={(e) => setCriterio(i, { logrado: e.target.checked })}
                  />
                  Alcanzó el objetivo
                </label>

                <div className="mt-2 rounded-lg bg-surface p-2">
                  <div className="flex flex-wrap items-center gap-1.5">
                    <span className="text-xs text-slate-500">Indicador:</span>
                    {INDICADORES_CUALITATIVOS.map((ind) => (
                      <button
                        key={ind.codigo}
                        type="button"
                        aria-pressed={c.indicador === ind.codigo}
                        title={ind.nombre}
                        onClick={() => setCriterio(i, { indicador: ind.codigo })}
                        className={`rounded-full border px-2.5 py-1 text-[11px] font-medium transition-colors
                          ${
                            c.indicador === ind.codigo
                              ? 'border-primary bg-primary text-white'
                              : 'border-border bg-card text-slate-600 hover:border-primary/50'
                          }`}
                      >
                        {ind.codigo}
                      </button>
                    ))}
                    {sugerido && c.indicador !== sugerido && (
                      <button
                        type="button"
                        onClick={() => setCriterio(i, { indicador: sugerido })}
                        className="text-[11px] font-medium text-primary hover:underline"
                      >
                        usar {sugerido}
                      </button>
                    )}
                  </div>
                  <p className="mt-1 text-[11px] text-slate-500">{motivo}</p>
                </div>

                <input
                  value={c.instrumento ?? ''}
                  onChange={(e) => setCriterio(i, { instrumento: e.target.value })}
                  placeholder="Instrumento. Ej.: análisis de tarea por pasos, lista de cotejo"
                  className={`${inputBase} mt-2`}
                />
              </div>
            )
          })}
        </div>

        <Button variant="secondary" onClick={agregar} className="mt-3">
          + Agregar criterio
        </Button>
      </Card>
    </div>
  )
}
