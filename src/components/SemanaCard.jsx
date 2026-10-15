import { useId } from 'react'
import CeldaSelector from './CeldaSelector.jsx'
import EnfoqueBadge from './EnfoqueBadge.jsx'
import Badge from './ui/Badge.jsx'
import { paginasDelCuaderno } from '../lib/cuadernoActividades.js'
import { MAX_CAPACIDADES_SEMANA } from '../lib/capacidades.js'

/**
 * Card de UNA semana del PDC en el editor visual.
 * Muestra los 4 sub-campos: Contenido, Secuencia (incluye los 4 momentos), Períodos.
 * La secuencia trae automáticamente sus recursos y criterios.
 */
export default function SemanaCard({
  numero,
  semana, // { contenido, secuencia, recursos, criteriosExtra }
  expandido,
  onToggle,
  onElegirContenido,
  onQuitarContenido,
  onElegirSecuencia,
  onQuitarSecuencia,
  onCambiarPeriodos,
  periodosPorDefecto,
  cuaderno, // tema del Cuaderno de Actividades 2025 que corresponde al contenido, o null
  incluirCuaderno,
  onIncluirCuaderno,
  fortalecimiento, // actividad de la Estrategia de Fortalecimiento 2026 para el tema, o null
  incluirFortalecimiento,
  onIncluirFortalecimiento,
  capacidades, // las 7 capacidades del Art. 51 adaptadas al tema (lib/capacidades.js), o null
  capacidadesElegidas = [], // ids elegidos para esta semana
  onCambiarCapacidades,
  criterioCapacidad, // id de la capacidad que es criterio del área DESDE esta semana, o null
  criterioEnOtraSemana, // número de la semana que ya tiene el criterio, o null
  onUsarComoCriterio,
}) {
  const { contenido, secuencia } = semana ?? {}
  const tieneContenido = !!contenido
  const tieneSecuencia = !!secuencia
  // Único por tarjeta: hay una SemanaCard por semana en la misma pantalla.
  const idBase = useId()

  return (
    <div
      className={`rounded-2xl border-2 transition-all ${tieneSecuencia ? 'border-success/30 bg-success/5' : tieneContenido ? 'border-primary/30 bg-primary/5' : 'border-border bg-card'}`}
    >
      <button
        type="button"
        onClick={onToggle}
        className="w-full flex items-center justify-between px-4 py-3"
      >
        <div className="flex items-center gap-2">
          <span className="font-semibold text-slate-900">Semana {numero}</span>
          {tieneSecuencia ? (
            <Badge variant="green">✓ Completa</Badge>
          ) : tieneContenido ? (
            <Badge variant="blue">Contenido elegido</Badge>
          ) : (
            <Badge variant="gray">Vacía</Badge>
          )}
        </div>
        <svg
          className={`h-4 w-4 text-slate-400 transition-transform ${expandido ? 'rotate-180' : ''}`}
          fill="none"
          viewBox="0 0 24 24"
          stroke="currentColor"
          strokeWidth={2}
        >
          <path strokeLinecap="round" strokeLinejoin="round" d="m19.5 8.25-7.5 7.5-7.5-7.5" />
        </svg>
      </button>

      {expandido && (
        <div className="px-4 pb-4 space-y-3 border-t border-border/60 pt-3">
          {/* Contenido */}
          <div>
            <p className="text-xs uppercase tracking-wide font-semibold text-slate-500 mb-1.5">
              📚 Contenido
            </p>
            <CeldaSelector
              vacio={!tieneContenido}
              textoBoton="Elegir contenido"
              onClick={onElegirContenido}
              onQuitar={tieneContenido ? onQuitarContenido : undefined}
            >
              {tieneContenido && (
                <>
                  <p className="font-semibold text-slate-900">{contenido.titulo}</p>
                  {contenido.descripcion && (
                    <p className="text-xs text-slate-600 mt-1 leading-snug">
                      {contenido.descripcion}
                    </p>
                  )}
                </>
              )}
            </CeldaSelector>
          </div>

          {/* Cuaderno de Actividades 2025 del Ministerio (sólo Primaria: CL, CN, Mate).
              No se suma solo: el maestro decide si sus estudiantes lo usan. */}
          {tieneContenido && cuaderno && (
            <div className="rounded-xl border border-primary/30 bg-card px-3 py-2">
              <p className="text-xs text-slate-700">
                📘 <span className="font-medium">Cuaderno de Actividades 2025</span>: «
                {cuaderno.titulo}», {paginasDelCuaderno(cuaderno.paginas)}
              </p>
              <label
                htmlFor={`${idBase}-cuaderno`}
                className="mt-1.5 flex items-center gap-2 text-xs text-slate-600"
              >
                <input
                  id={`${idBase}-cuaderno`}
                  type="checkbox"
                  checked={!!incluirCuaderno}
                  onChange={(e) => onIncluirCuaderno?.(e.target.checked)}
                  className="h-3.5 w-3.5 accent-primary"
                />
                Incluir estas páginas en la Práctica del PDC
              </label>
            </div>
          )}

          {/* Estrategia de Fortalecimiento 2026: también la elige el maestro. */}
          {tieneContenido && fortalecimiento && (
            <div className="rounded-xl border border-emerald-300/60 bg-card px-3 py-2">
              <p className="text-xs text-slate-700">
                🧭 <span className="font-medium">Fortalecimiento ({fortalecimiento.dominio})</span>:{' '}
                {fortalecimiento.actividad}
              </p>
              <label
                htmlFor={`${idBase}-fortalecimiento`}
                className="mt-1.5 flex items-center gap-2 text-xs text-slate-600"
              >
                <input
                  id={`${idBase}-fortalecimiento`}
                  type="checkbox"
                  checked={!!incluirFortalecimiento}
                  onChange={(e) => onIncluirFortalecimiento?.(e.target.checked)}
                  className="h-3.5 w-3.5 accent-primary"
                />
                Incluir el trabajo por estaciones en la Práctica del PDC
              </label>
            </div>
          )}

          {/* Las capacidades del Art. 51 de la RM 0001/2026: una o dos por semana.
              Las demás se apagan al llegar a dos para que la Práctica no se llene. */}
          {tieneContenido && capacidades && (
            <div className="rounded-xl border border-primary/30 bg-card px-3 py-2">
              <p className="text-xs font-medium text-slate-700">
                💪 Capacidades de esta semana{' '}
                <span className="font-normal text-slate-500">
                  (elige hasta {MAX_CAPACIDADES_SEMANA} · RM 0001/2026, Art. 51)
                </span>
              </p>
              <div className="mt-1.5 flex flex-wrap gap-1.5">
                {capacidades.map((c) => {
                  const elegida = capacidadesElegidas.includes(c.id)
                  const lleno = !elegida && capacidadesElegidas.length >= MAX_CAPACIDADES_SEMANA
                  return (
                    <button
                      key={c.id}
                      type="button"
                      aria-pressed={elegida}
                      disabled={lleno}
                      onClick={() =>
                        onCambiarCapacidades?.(
                          elegida
                            ? capacidadesElegidas.filter((id) => id !== c.id)
                            : [...capacidadesElegidas, c.id],
                        )
                      }
                      className={`rounded-full border px-2.5 py-1 text-xs transition-colors ${elegida ? 'border-primary bg-primary text-white' : 'border-border bg-card text-slate-700'} ${lleno ? 'opacity-40' : ''}`}
                    >
                      {c.emoji} {c.nombre}
                    </button>
                  )
                })}
              </div>
              {capacidades
                .filter((c) => capacidadesElegidas.includes(c.id))
                .map((c) => {
                  const esCriterio = criterioCapacidad === c.id
                  return (
                    <div key={c.id} className="mt-2 rounded-lg bg-primary/5 px-2.5 py-2">
                      <p className="text-xs text-slate-700">
                        <span className="font-medium">
                          {c.emoji} {c.nombre}
                        </span>
                        : {c.actividad}
                      </p>
                      <p className="mt-1 text-[11px] text-slate-500">
                        Se suma a la Práctica del PDC.
                      </p>
                      {esCriterio ? (
                        <p className="mt-1.5 text-xs text-success">
                          ✓ Es criterio de {c.criterio.dimension === 'SABER' ? 'Saber' : 'Hacer'}{' '}
                          del área: «{c.criterio.texto}»{' '}
                          <button
                            type="button"
                            onClick={() => onUsarComoCriterio?.(null)}
                            className="ml-1 underline text-slate-500"
                          >
                            Quitar
                          </button>
                        </p>
                      ) : (
                        <button
                          type="button"
                          onClick={() => onUsarComoCriterio?.(c.id)}
                          className="mt-1.5 rounded-lg border border-primary/40 px-2 py-1 text-xs text-primary"
                        >
                          Usar como criterio de{' '}
                          {c.criterio.dimension === 'SABER' ? 'Saber' : 'Hacer'}
                          {criterioEnOtraSemana
                            ? ` (reemplaza el de la semana ${criterioEnOtraSemana})`
                            : ''}
                        </button>
                      )}
                    </div>
                  )
                })}
            </div>
          )}

          {/* Secuencia didáctica (los 4 momentos) */}
          {tieneContenido && (
            <div>
              <p className="text-xs uppercase tracking-wide font-semibold text-slate-500 mb-1.5">
                🎬 Secuencia didáctica
              </p>
              <CeldaSelector
                vacio={!tieneSecuencia}
                textoBoton="Elegir secuencia"
                onClick={onElegirSecuencia}
                onQuitar={tieneSecuencia ? onQuitarSecuencia : undefined}
                badge={tieneSecuencia && <EnfoqueBadge enfoque={secuencia.enfoque} size="sm" />}
              >
                {tieneSecuencia && (
                  <>
                    <p className="font-semibold text-slate-900">{secuencia.titulo}</p>
                    {secuencia.descripcion_corta && (
                      <p className="text-xs text-slate-600 mt-1 italic">
                        {secuencia.descripcion_corta}
                      </p>
                    )}
                    <div className="mt-2 space-y-1.5">
                      {[
                        { key: 'practica', label: '🟢 Práctica', color: 'border-success/50' },
                        { key: 'teoria', label: '🔵 Teoría', color: 'border-primary/50' },
                        { key: 'produccion', label: '🟡 Producción', color: 'border-orange-400' },
                        { key: 'valoracion', label: '🟣 Valoración', color: 'border-purple-400' },
                      ].map(({ key, label, color }) => {
                        const m = secuencia[key]
                        if (!m) return null
                        return (
                          <details
                            key={key}
                            className={`rounded-lg border-l-2 ${color} bg-card px-2.5 py-1.5`}
                          >
                            <summary className="text-xs font-medium text-slate-700 cursor-pointer">
                              {label}
                              {m.duracion_aprox && (
                                <span className="ml-2 text-slate-400 font-normal">
                                  {m.duracion_aprox}
                                </span>
                              )}
                            </summary>
                            <p className="text-xs text-slate-600 mt-1.5 whitespace-pre-wrap leading-relaxed">
                              {m.texto}
                            </p>
                          </details>
                        )
                      })}
                    </div>
                  </>
                )}
              </CeldaSelector>
            </div>
          )}

          {/* Períodos (solo cuando hay secuencia) */}
          {tieneSecuencia && (
            <div className="flex items-center gap-2 pt-1">
              <label htmlFor={`${idBase}-periodos`} className="text-xs font-medium text-slate-600">
                ⏱️ Períodos asignados:
              </label>
              <input
                id={`${idBase}-periodos`}
                type="number"
                min={1}
                max={20}
                // El valor por defecto sale de la carga horaria OFICIAL del área
                // (`periodosDeLaSemana`), no de lo que declare la secuencia: el
                // catálogo trae ese número puesto por lote y casi nunca coincide
                // con la norma. Esta casilla es la columna «Períodos» del PDC.
                value={semana.periodos ?? periodosPorDefecto ?? secuencia.duracion_periodos ?? 4}
                onChange={(e) => onCambiarPeriodos?.(Number(e.target.value))}
                className="w-16 rounded-lg border border-border bg-card px-2 py-1 text-sm text-center"
              />
            </div>
          )}
        </div>
      )}
    </div>
  )
}
