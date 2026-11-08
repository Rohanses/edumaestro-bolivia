import { useState } from 'react'
import Modal from './ui/Modal.jsx'
import { useToast } from './ui/Toast.jsx'
import { claveEstudiante } from '../lib/asistenciaCuaderno.js'
import {
  NIVELES,
  estadoRubrica,
  marcarRubrica,
  pts,
  puntosDeNivel,
  totalRubrica,
} from '../lib/rubricas.js'

const boton = (activo, nivel) =>
  `min-w-[2.6rem] rounded-lg border px-2 py-1.5 text-xs font-bold ${
    activo
      ? nivel === 'L'
        ? 'border-success bg-success text-white'
        : nivel === 'EP'
          ? 'border-accent-strong bg-accent-strong text-white'
          : 'border-danger bg-danger text-white'
      : 'border-border bg-card text-slate-600'
  }`

/**
 * Calificar un trabajo de Hacer con su rúbrica, en el celular: por estudiante,
 * un toque por criterio (L / EP / I). Con todos los criterios marcados, la
 * nota del trabajo se pone sola (lib/rubricas.js → marcarRubrica) y entra al
 * Hacer de la clase como cualquier otra.
 */
export default function CalificarRubrica({
  abierto,
  onCerrar,
  curso,
  trabajo,
  trabajos,
  onTrabajos,
  notas,
  onNotas,
  config,
}) {
  const { toast } = useToast()
  const [verNiveles, setVerNiveles] = useState(false)
  const rubrica = trabajo.rubrica
  const sobre = totalRubrica(rubrica)
  const estudiantes = (curso.students ?? []).map((s) => ({
    nombre: s.name,
    clave: claveEstudiante(s, curso),
  }))
  const listos = estudiantes.filter((e) => estadoRubrica(trabajo, e.clave).completa).length

  const marcar = (clave, criterio, nivel) => {
    const r = marcarRubrica({ trabajos, notas }, curso.id, trabajo.id, clave, criterio, nivel)
    onTrabajos(r.trabajos)
    onNotas(r.notas)
  }

  async function imprimir() {
    try {
      const [{ crearRubricaPdf }, { descargarArchivo }] = await Promise.all([
        import('../lib/rubricasPdf.js'),
        import('../lib/descargarArchivo.js'),
      ])
      const doc = await crearRubricaPdf({ rubrica, cursos: [curso], config })
      descargarArchivo(
        doc.output('blob'),
        `Rubrica - ${rubrica.titulo.trim()} - ${curso.label}.pdf`,
      )
    } catch (e) {
      toast(`No se pudo armar el PDF: ${e.message}`, 'error')
    }
  }

  return (
    <Modal open={abierto} onClose={onCerrar} title={`📋 ${trabajo.titulo}`} size="lg">
      <div className="space-y-3">
        <p className="text-sm text-slate-600">
          {curso.label} · HACER sobre {sobre} · <strong>{listos}</strong> de {estudiantes.length}{' '}
          calificados. Toca el nivel de cada criterio; con todos marcados, la nota se pone sola.
        </p>
        <div className="flex flex-wrap gap-3 text-xs">
          <button
            type="button"
            onClick={() => setVerNiveles((v) => !v)}
            className="font-semibold text-primary"
          >
            {verNiveles ? 'Ocultar qué significa cada nivel' : 'Ver qué significa cada nivel'}
          </button>
          <button type="button" onClick={imprimir} className="font-semibold text-primary">
            🖨️ Imprimir rúbrica y planilla
          </button>
        </div>
        {verNiveles ? (
          <ul className="space-y-1.5 rounded-xl border border-border bg-card p-2 text-xs text-slate-600">
            {rubrica.criterios.map((c, i) => (
              <li key={i}>
                <span className="font-semibold text-slate-800">
                  {c.texto} ({pts(c.puntos)})
                </span>
                {NIVELES.map((n) => (
                  <span key={n.id} className="block">
                    <strong>{n.id}</strong> · {pts(puntosDeNivel(c.puntos, n.id))}:{' '}
                    {c.niveles?.[n.id]}
                  </span>
                ))}
              </li>
            ))}
          </ul>
        ) : null}
        <ol className="space-y-2">
          {estudiantes.map((e, k) => {
            const estado = estadoRubrica(trabajo, e.clave)
            return (
              <li key={e.clave} className="rounded-xl border border-border bg-card p-2">
                <div className="flex items-center justify-between gap-2">
                  <span className="text-sm font-semibold text-slate-800">
                    {k + 1}. {e.nombre}
                  </span>
                  <span
                    className={`shrink-0 rounded-full px-2 py-0.5 text-xs font-semibold ${
                      estado.completa ? 'bg-success/10 text-success' : 'bg-slate-100 text-slate-500'
                    }`}
                  >
                    {estado.completa
                      ? `${estado.total}/${sobre}`
                      : estado.marcados
                        ? `faltan ${rubrica.criterios.length - estado.marcados}`
                        : 'sin calificar'}
                  </span>
                </div>
                <div className="mt-1.5 space-y-1">
                  {rubrica.criterios.map((c, i) => (
                    <div key={i} className="flex items-center gap-2">
                      <span className="min-w-0 flex-1 truncate text-xs text-slate-600">
                        {c.texto}
                      </span>
                      <div
                        className="flex shrink-0 gap-1"
                        role="group"
                        aria-label={`${c.texto} de ${e.nombre}`}
                      >
                        {NIVELES.map((n) => (
                          <button
                            key={n.id}
                            type="button"
                            aria-pressed={estado.niveles[i] === n.id}
                            title={`${n.etiqueta}: ${pts(puntosDeNivel(c.puntos, n.id))}`}
                            onClick={() => marcar(e.clave, i, n.id)}
                            className={boton(estado.niveles[i] === n.id, n.id)}
                          >
                            {n.id}
                          </button>
                        ))}
                      </div>
                    </div>
                  ))}
                </div>
              </li>
            )
          })}
        </ol>
        <button
          type="button"
          onClick={onCerrar}
          className="w-full rounded-xl bg-primary px-4 py-2.5 text-sm font-semibold text-white"
        >
          Listo
        </button>
      </div>
    </Modal>
  )
}
