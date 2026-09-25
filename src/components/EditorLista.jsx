import { useState } from 'react'
import Modal from './ui/Modal.jsx'
import { dudasDelCurso } from '../lib/editarLista.js'

/**
 * Ver y corregir la lista de un curso: nombres, RUDE, agregar y quitar.
 *
 * POR QUÉ. Al cargar la lista del SIE o pegarla, algunos nombres salen mal
 * leídos (números pegados, un apellido cortado, dos nombres juntos) y a veces
 * faltan estudiantes; el cuaderno no tenía dónde verlos ni corregirlos
 * (pedido del usuario, 24-09-2026). Los que parecen mal leídos se marcan, y
 * se pueden mostrar solos para no buscarlos entre cuarenta.
 */
export default function EditorLista({
  abierto,
  onCerrar,
  curso,
  onEditar,
  onAgregar,
  onQuitar,
  onCorregirCurso,
}) {
  const [soloDudas, setSoloDudas] = useState(false)
  const [nuevo, setNuevo] = useState({ nombre: '', rude: '' })
  const [aviso, setAviso] = useState('')
  if (!curso) return null

  const dudas = dudasDelCurso(curso)
  const conDudas = dudas.filter((d) => d.length).length
  const filas = curso.students
    .map((s, i) => ({ s, i, dudas: dudas[i] }))
    .filter((x) => !soloDudas || x.dudas.length)

  const agregar = (event) => {
    event.preventDefault()
    const ok = onAgregar(nuevo)
    if (ok) {
      setNuevo({ nombre: '', rude: '' })
      setAviso(`Se agregó a ${nuevo.nombre.toUpperCase()}.`)
    } else {
      setAviso('Ese nombre no se entiende: escribe apellidos y nombres, sin números.')
    }
  }

  return (
    <Modal open={abierto} onClose={onCerrar} title={`Estudiantes de ${curso.label}`} size="lg">
      <div className="space-y-3">
        <div className="grid grid-cols-2 gap-2 sm:grid-cols-3">
          <label className="text-xs font-medium text-slate-600">
            Grado
            <input
              defaultValue={curso.grade === 'PENDIENTE' ? '' : curso.grade}
              inputMode="numeric"
              onBlur={(event) => onCorregirCurso({ grade: event.target.value })}
              className="mt-1 w-full rounded-lg border border-slate-300 bg-card px-2 py-1.5 text-sm"
            />
          </label>
          <label className="text-xs font-medium text-slate-600">
            Paralelo
            <input
              defaultValue={curso.parallel === 'PENDIENTE' ? '' : curso.parallel}
              onBlur={(event) => onCorregirCurso({ parallel: event.target.value })}
              className="mt-1 w-full rounded-lg border border-slate-300 bg-card px-2 py-1.5 text-sm"
            />
          </label>
          <p className="col-span-2 self-end text-xs text-slate-500 sm:col-span-1">
            {curso.students.length} estudiante(s)
            {conDudas ? ` · ${conDudas} por revisar` : ' · todo se ve bien'}
          </p>
        </div>

        {conDudas ? (
          <label className="flex cursor-pointer items-center gap-2 rounded-lg bg-amber-50 px-3 py-2 text-sm text-amber-900">
            <input
              type="checkbox"
              checked={soloDudas}
              onChange={(event) => setSoloDudas(event.target.checked)}
              className="h-4 w-4 accent-primary"
            />
            Ver sólo los {conDudas} que parecen mal leídos
          </label>
        ) : null}

        <p className="text-xs text-slate-500">
          Corrige el nombre o el RUDE y sal de la casilla: se guarda solo. Su asistencia y sus notas
          van con él.
        </p>

        <div className="max-h-[26rem] overflow-y-auto rounded-xl border border-border">
          {filas.map(({ s, i, dudas: suyas }) => (
            <div
              key={`${i}-${s.rude}-${s.name}`}
              className={`flex flex-wrap items-center gap-2 border-b border-border px-2 py-2 last:border-0 ${
                suyas.length ? 'bg-amber-50/70' : ''
              }`}
            >
              <span className="w-6 shrink-0 text-xs text-slate-400">{i + 1}</span>
              <input
                aria-label={`Nombre del estudiante ${i + 1}`}
                defaultValue={s.name}
                onBlur={(event) => {
                  if (
                    event.target.value.trim() &&
                    event.target.value.trim().toUpperCase() !== s.name
                  ) {
                    const r = onEditar(i, { nombre: event.target.value })
                    if (r?.cambioClave) {
                      setAviso(
                        'Nombre corregido. Como no tiene RUDE, su código QR cambió: si ya imprimiste su credencial, vuelve a imprimirla.',
                      )
                    }
                  }
                }}
                className="min-w-0 flex-1 rounded-lg border border-slate-300 bg-card px-2 py-1.5 text-sm uppercase"
              />
              <input
                aria-label={`RUDE del estudiante ${i + 1}`}
                defaultValue={s.rude}
                placeholder="RUDE"
                onBlur={(event) => {
                  if (event.target.value.trim().toUpperCase() !== (s.rude ?? ''))
                    onEditar(i, { rude: event.target.value })
                }}
                className="w-36 rounded-lg border border-slate-300 bg-card px-2 py-1.5 text-xs"
              />
              <button
                type="button"
                aria-label={`Quitar a ${s.name}`}
                onClick={() => onQuitar(i)}
                className="rounded-lg border border-border px-2 py-1.5 text-xs text-slate-500 hover:border-danger hover:text-danger"
              >
                Quitar
              </button>
              {suyas.length ? (
                <span className="w-full pl-8 text-[11px] text-amber-800">
                  Revisar: {suyas.join(' · ')}
                </span>
              ) : null}
            </div>
          ))}
        </div>

        <form onSubmit={agregar} className="rounded-xl border border-primary/30 bg-primary/5 p-3">
          <p className="text-sm font-semibold text-slate-800">Agregar un estudiante</p>
          <div className="mt-2 flex flex-wrap gap-2">
            <input
              aria-label="Apellidos y nombres del estudiante nuevo"
              placeholder="Apellidos y nombres"
              value={nuevo.nombre}
              onChange={(event) => setNuevo((n) => ({ ...n, nombre: event.target.value }))}
              className="min-w-0 flex-1 rounded-lg border border-slate-300 bg-card px-2 py-1.5 text-sm"
            />
            <input
              aria-label="RUDE del estudiante nuevo"
              placeholder="RUDE (si lo tienes)"
              value={nuevo.rude}
              onChange={(event) => setNuevo((n) => ({ ...n, rude: event.target.value }))}
              className="w-40 rounded-lg border border-slate-300 bg-card px-2 py-1.5 text-sm"
            />
            <button
              type="submit"
              disabled={!nuevo.nombre.trim()}
              className="rounded-lg bg-primary px-4 py-1.5 text-sm font-semibold text-white hover:bg-primary/90 disabled:opacity-50"
            >
              Agregar
            </button>
          </div>
          <p className="mt-1 text-xs text-slate-500">
            Se ordena solo, en orden alfabético como en la nómina.
          </p>
        </form>

        {aviso ? (
          <p role="status" className="rounded-lg bg-slate-100 px-3 py-2 text-xs text-slate-700">
            {aviso}
          </p>
        ) : null}
      </div>
    </Modal>
  )
}
