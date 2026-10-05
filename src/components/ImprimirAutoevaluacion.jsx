import { useState } from 'react'
import Modal from './ui/Modal.jsx'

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
  periodos = [],
  periodoInicial,
  onFichas,
  onRegistro,
}) {
  const [cursoId, setCursoId] = useState(cursos[0]?.id ?? '')
  const [periodoId, setPeriodoId] = useState(periodoInicial ?? periodos[0]?.id ?? '')
  const curso = cursos.find((c) => c.id === cursoId) ?? cursos[0]
  const periodo = periodos.find((p) => p.id === periodoId) ?? periodos[0]
  if (!curso || !periodo) return null
  const boton =
    'flex w-full items-start gap-3 rounded-xl border border-border bg-card p-3 text-left hover:border-primary'
  return (
    <Modal open={abierto} onClose={onCerrar} title="📝 Autoevaluación del trimestre" size="md">
      <p className="text-xs text-slate-500">
        Una vez por trimestre, en la misma clase de la evaluación de logros (Reglamento de
        Evaluación, Art. 29). Vale 5 puntos y valora el Ser y el Decidir.
      </p>
      <div className="mt-3 grid grid-cols-2 gap-2">
        <select
          aria-label="Curso"
          value={curso.id}
          onChange={(e) => setCursoId(e.target.value)}
          className="rounded-lg border border-slate-300 bg-card px-3 py-2 text-sm font-semibold"
        >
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
        <button type="button" onClick={() => onFichas(curso, periodo)} className={boton}>
          <span className="text-2xl" aria-hidden="true">
            🧒
          </span>
          <span>
            <span className="block text-sm font-semibold text-slate-800">
              Fichas para los estudiantes
            </span>
            <span className="block text-xs text-slate-500">
              Una por estudiante con su nombre, dos por hoja ({curso.students?.length ?? 0} fichas).
              Cada uno marca Siempre, A veces o Aún no.
            </span>
          </span>
        </button>
        <button type="button" onClick={() => onRegistro(curso, periodo)} className={boton}>
          <span className="text-2xl" aria-hidden="true">
            📋
          </span>
          <span>
            <span className="block text-sm font-semibold text-slate-800">Registro del curso</span>
            <span className="block text-xs text-slate-500">
              Una hoja con la lista, las seis frases, la suma y la nota sobre 5. Sale con la nota de
              quien ya la cargaste, y en blanco para llenar a mano.
            </span>
          </span>
        </button>
      </div>
    </Modal>
  )
}
