import { useId } from 'react'
import CeldaSelector from './CeldaSelector.jsx'
import EnfoqueBadge from './EnfoqueBadge.jsx'
import Badge from './ui/Badge.jsx'
import { paginasDelCuaderno } from '../lib/cuadernoActividades.js'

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
  sentido, // tema de «¿Para qué me sirve?» (lib/sentido) del contenido, o null
  incluirSentido,
  onIncluirSentido,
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

          {/* «¿Para qué me sirve?» (Matemática de Secundaria). Va solo en el PDC:
              aquí se ve qué se agrega y se puede quitar para esta semana. */}
          {tieneContenido && sentido && (
            <div className="rounded-xl border border-primary/30 bg-card px-3 py-2 space-y-1">
              <p className="text-xs font-medium text-slate-800">💡 ¿Para qué me sirve?</p>
              <p className="text-xs text-slate-700">{sentido.situacion}</p>
              <p className="text-xs text-slate-600">
                <span className="font-medium">Lo usan:</span> {sentido.oficios.join(', ')}
              </p>
              <p className="text-xs text-slate-600">
                <span className="font-medium">Pregunta reto:</span> {sentido.reto}
              </p>
              <p className="text-xs text-slate-600">
                <span className="font-medium">Al cerrar, cada estudiante escribe 5 minutos:</span>{' '}
                {sentido.yAMi}
              </p>
              <label
                htmlFor={`${idBase}-sentido`}
                className="mt-1 flex items-center gap-2 text-xs text-slate-600"
              >
                <input
                  id={`${idBase}-sentido`}
                  type="checkbox"
                  checked={!!incluirSentido}
                  onChange={(e) => onIncluirSentido?.(e.target.checked)}
                  className="h-3.5 w-3.5 accent-primary"
                />
                Incluir en la Práctica y la Valoración del PDC
              </label>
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
