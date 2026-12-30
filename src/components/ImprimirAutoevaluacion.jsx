import { useState } from 'react'
import Modal from './ui/Modal.jsx'
import { NORMA } from '../lib/normaVigente.js'

/**
 * Imprimir la autoevaluación del trimestre (pedido del usuario, 05-10-2026):
 * las fichas para que cada estudiante marque y el registro del curso. Antes
 * las fichas estaban en un botón chico dentro de «Notas del trimestre» y el
 * registro sólo salía dentro del cuaderno completo.
 */
export default function ImprimirAutoevaluacion({
  abierto,
  onCerrar,
  cursos = [],
  grupos = [],
  periodos = [],
  periodoInicial,
  onFichas,
  onRegistro,
}) {
  // Por defecto, el grado entero si tiene varios paralelos (05-10-2026).
  const [cursoId, setCursoId] = useState(grupos[0]?.clave ?? cursos[0]?.id ?? '')
  const [periodoId, setPeriodoId] = useState(periodoInicial ?? periodos[0]?.id ?? '')
  const grupo = grupos.find((g) => g.clave === cursoId)
  const elegidos = grupo
    ? grupo.cursos
    : [cursos.find((c) => c.id === cursoId) ?? cursos[0]].filter(Boolean)
  const curso = elegidos[0]
  const estudiantes = elegidos.reduce((t, c) => t + (c.students?.length ?? 0), 0)
  const periodo = periodos.find((p) => p.id === periodoId) ?? periodos[0]
  if (!curso || !periodo) return null
  const boton =
    'flex w-full items-start gap-3 rounded-xl border border-border bg-card p-3 text-left hover:border-primary'
  return (
    <Modal open={abierto} onClose={onCerrar} title="📝 Autoevaluación del trimestre" size="md">
      <p className="text-xs text-slate-500">
        Una vez por trimestre, en la misma clase de la evaluación de logros (Reglamento de
        Evaluación, Art. 29). Vale 5 puntos y va en su propia columna ({NORMA.rm}, Art. 29).
      </p>
      <div className="mt-3 grid grid-cols-2 gap-2">
        <select
          aria-label="Curso"
          value={grupo ? grupo.clave : curso.id}
          onChange={(e) => setCursoId(e.target.value)}
          className="rounded-lg border border-slate-300 bg-card px-3 py-2 text-sm font-semibold"
        >
          {grupos.map((g) => (
            <option key={g.clave} value={g.clave}>
              {g.etiqueta} (todos)
            </option>
          ))}
          {cursos.map((c) => (
            <option key={c.id} value={c.id}>
              {c.label}
            </option>
          ))}
        </select>
        <select
          aria-label="Trimestre"
          value={periodo.id}
          onChange={(e) => setPeriodoId(e.target.value)}
          className="rounded-lg border border-slate-300 bg-card px-3 py-2 text-sm"
        >
          {periodos.map((p) => (
            <option key={p.id} value={p.id}>
              {p.label}
            </option>
          ))}
        </select>
      </div>
      <div className="mt-3 space-y-2">
        <button type="button" onClick={() => onFichas(elegidos, periodo)} className={boton}>
          <span className="text-2xl" aria-hidden="true">
            🧒
          </span>
          <span>
            <span className="block text-sm font-semibold text-slate-800">
              Fichas para los estudiantes
            </span>
            <span className="block text-xs text-slate-500">
              Una por estudiante con su nombre, dos por hoja ({estudiantes} fichas). Cada uno marca
              Siempre, A veces o Aún no.
            </span>
          </span>
        </button>
        <button type="button" onClick={() => onRegistro(elegidos, periodo)} className={boton}>
          <span className="text-2xl" aria-hidden="true">
            📋
          </span>
          <span>
            <span className="block text-sm font-semibold text-slate-800">Registro del curso</span>
            <span className="block text-xs text-slate-500">
              {elegidos.length > 1
                ? `Una hoja por paralelo (${elegidos.length}) con la lista, las seis frases, la suma y la nota sobre 5.`
                : 'Una hoja con la lista, las seis frases, la suma y la nota sobre 5. Sale con la nota de quien ya la cargaste, y en blanco para llenar a mano.'}
            </span>
          </span>
        </button>
      </div>
    </Modal>
  )
}
