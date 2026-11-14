import { useRef, useState } from 'react'
import Modal from './ui/Modal.jsx'
import { dudasDelCurso, enOrdenAlfabetico } from '../lib/editarLista.js'

/**
 * Ver y corregir la lista de un curso: nombres, RUDE, agregar y quitar.
 *
 * POR QUÉ. Al cargar la lista del SIE o pegarla, algunos nombres salen mal
 * leídos (números pegados, un apellido cortado, dos nombres juntos) y a veces
 * faltan estudiantes; el cuaderno no tenía dónde verlos ni corregirlos
 * (pedido del usuario, 24-09-2026). Los que parecen mal leídos se marcan, y
 * se pueden mostrar solos para no buscarlos entre cuarenta.
 *
 * LO QUE SE ESCRIBE NO SE PIERDE (dueño, 08-11-2026: «quise modificar el nombre
 * de algunos estudiantes y no pude»). Antes sólo se guardaba al SALIR de la
 * casilla: en el celular, quien escribía y cerraba (o tocaba «Ir» en el
 * teclado) se quedaba sin el cambio. Ahora lo escrito queda como borrador y se
 * guarda al salir de la casilla, con Enter, con «Guardar y cerrar», al cambiar
 * de curso y también al cerrar con la ✕, tocando afuera o con Escape.
 */
export default function EditorLista({
  abierto,
  onCerrar,
  curso,
  cursos = [],
  onCambiarCurso,
  onEditar,
  onAgregar,
  onQuitar,
  onMover,
  onOrdenarAZ,
  onCorregirCurso,
}) {
  const [soloDudas, setSoloDudas] = useState(false)
  const [nuevo, setNuevo] = useState({ nombre: '', rude: '' })
  const [aviso, setAviso] = useState('')
  // Lo escrito y todavía no guardado, por índice: { nombre?, rude? }. Va en un
  // ref además del estado para que cerrar justo después de escribir lo vea.
  const [borradores, setBorradores] = useState({})
  const borradoresRef = useRef({})
  if (!curso) return null

  const ponerBorrador = (i, campo, valor) => {
    const siguiente = { ...borradoresRef.current, [i]: { ...borradoresRef.current[i], [campo]: valor } }
    borradoresRef.current = siguiente
    setBorradores(siguiente)
  }

  // Los cambios reales de los borradores (sin los que quedaron igual o vacíos).
  const cambiosDe = (lista) =>
    Object.entries(lista)
      .map(([i, b]) => {
        const s = curso.students[Number(i)]
        if (!s) return null
        const cambios = {}
        if (b.nombre !== undefined && b.nombre.trim() && b.nombre.trim().toUpperCase() !== s.name)
          cambios.nombre = b.nombre
        if (b.rude !== undefined && b.rude.trim().toUpperCase() !== (s.rude ?? '')) cambios.rude = b.rude
        return Object.keys(cambios).length ? [Number(i), cambios] : null
      })
      .filter(Boolean)

  // Guarda los borradores (todos, o sólo el de un estudiante) de una vez.
  const guardar = (soloIndice) => {
    const pendientes =
      soloIndice === undefined
        ? borradoresRef.current
        : borradoresRef.current[soloIndice]
          ? { [soloIndice]: borradoresRef.current[soloIndice] }
          : {}
    const lista = cambiosDe(pendientes)
    const resto = { ...borradoresRef.current }
    for (const i of Object.keys(pendientes)) delete resto[i]
    borradoresRef.current = resto
    setBorradores(resto)
    if (!lista.length) return 0
    const r = onEditar(lista)
    if (r?.cambioClave) {
      setAviso(
        'Nombre corregido. Como no tiene RUDE, su código QR cambió: si ya imprimiste su credencial, vuelve a imprimirla.',
      )
    } else {
      setAviso(lista.length === 1 ? 'Cambio guardado.' : `${lista.length} cambios guardados.`)
    }
    return lista.length
  }

  const cerrar = () => {
    guardar()
    onCerrar()
  }

  const cambiarCurso = (id) => {
    guardar()
    setSoloDudas(false)
    setAviso('')
    onCambiarCurso?.(id)
  }

  const alEnter = (event, i) => {
    if (event.key === 'Enter') {
      event.preventDefault()
      guardar(i)
      event.currentTarget.blur()
    }
  }

  const quitar = (i) => {
    // Los índices se corren al quitar: primero se guarda lo escrito.
    guardar()
    onQuitar(i)
  }
  // Subir o bajar: los índices cambian, así que antes se guarda lo escrito.
  const mover = (i, paso) => {
    guardar()
    onMover?.(i, paso)
  }
  const ordenarAZ = () => {
    guardar()
    onOrdenarAZ?.()
    setAviso('Lista en orden alfabético. Desde ahora se mantiene sola en ese orden.')
  }
  const hayBorradores = cambiosDe(borradores).length > 0
  const alfabetico = enOrdenAlfabetico(curso)
  const total = curso.students.length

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
    <Modal
      open={abierto}
      onClose={cerrar}
      title={`Estudiantes de ${curso.label}`}
      size="lg"
      footer={
        <div className="flex flex-wrap items-center justify-end gap-2">
          {hayBorradores ? (
            <span className="mr-auto text-xs font-medium text-amber-800">Hay cambios sin guardar</span>
          ) : null}
          <button
            type="button"
            onClick={cerrar}
            className="rounded-lg bg-primary px-4 py-2 text-sm font-semibold text-white hover:bg-primary/90"
          >
            {hayBorradores ? 'Guardar y cerrar' : 'Listo'}
          </button>
        </div>
      }
    >
      <div className="space-y-3">
        {cursos.length > 1 ? (
          <label className="block text-xs font-medium text-slate-600">
            Curso
            <select
              aria-label="Curso cuya lista corriges"
              value={curso.id}
              onChange={(event) => cambiarCurso(event.target.value)}
              className="mt-1 w-full rounded-lg border border-slate-300 bg-card px-2 py-1.5 text-sm"
            >
              {cursos.map((c) => (
                <option key={c.id} value={c.id}>
                  {c.label} · {c.students?.length ?? 0} estudiante(s)
                </option>
              ))}
            </select>
          </label>
        ) : null}
        <div className="grid grid-cols-2 gap-2 sm:grid-cols-3">
          <label className="text-xs font-medium text-slate-600">
            Grado
            <input
              key={`g-${curso.id}`}
              defaultValue={curso.grade === 'PENDIENTE' ? '' : curso.grade}
              inputMode="numeric"
              onBlur={(event) => onCorregirCurso({ grade: event.target.value })}
              className="mt-1 w-full rounded-lg border border-slate-300 bg-card px-2 py-1.5 text-sm"
            />
          </label>
          <label className="text-xs font-medium text-slate-600">
            Paralelo
            <input
              key={`p-${curso.id}`}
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
          Toca el nombre o el RUDE, corrígelo y toca «Guardar y cerrar» (o Enter). Su asistencia y
          sus notas van con él.
        </p>

        {/* El orden de la lista (dueño, 14-11-2026): alfabético solo, o el suyo con ↑↓. */}
        <div className="flex flex-wrap items-center gap-2 rounded-lg bg-slate-50 px-3 py-2 text-xs text-slate-600">
          <span className="min-w-0 flex-1">
            {curso.ordenPropio
              ? 'Orden: el tuyo (con las flechas ↑↓). No se reordena solo.'
              : alfabetico
                ? 'Orden: alfabético. Se mantiene solo al agregar o corregir un nombre; con ↑↓ pones el tuyo.'
                : 'Orden: como vino la lista. Con ↑↓ pones el tuyo.'}
          </span>
          {curso.ordenPropio || !alfabetico ? (
            <button
              type="button"
              onClick={ordenarAZ}
              className="rounded-lg border border-primary/40 bg-card px-3 py-1.5 text-xs font-semibold text-primary hover:bg-primary/5"
            >
              Ordenar A‑Z
            </button>
          ) : null}
        </div>

        <div className="max-h-[26rem] overflow-y-auto rounded-xl border border-border">
          {filas.map(({ s, i, dudas: suyas }) => (
            // En el celular el nombre va solo en su renglón, a todo el ancho, y
            // el RUDE con «Quitar» debajo: en una fila los tres, el nombre quedaba
            // en tres letras y el RUDE se llevaba el espacio (dueño, 08-11-2026).
            <div
              key={`${curso.id}-${i}`}
              className={`flex flex-col gap-1.5 border-b border-border px-2 py-2 last:border-0 sm:flex-row sm:flex-wrap sm:items-center sm:gap-2 ${
                suyas.length ? 'bg-amber-50/70' : ''
              }`}
            >
              <div className="flex min-w-0 flex-1 items-center gap-2">
                <span className="w-6 shrink-0 text-xs text-slate-400">{i + 1}</span>
                <input
                  aria-label={`Nombre del estudiante ${i + 1}`}
                  value={borradores[i]?.nombre ?? s.name}
                  enterKeyHint="done"
                  autoComplete="off"
                  onChange={(event) => ponerBorrador(i, 'nombre', event.target.value)}
                  onKeyDown={(event) => alEnter(event, i)}
                  onBlur={() => guardar(i)}
                  className="w-full min-w-0 flex-1 rounded-lg border border-slate-300 bg-card px-2 py-2 text-sm uppercase sm:py-1.5"
                />
              </div>
              <div className="flex items-center gap-2 pl-8 sm:pl-0">
                <input
                  aria-label={`RUDE del estudiante ${i + 1}`}
                  value={borradores[i]?.rude ?? s.rude ?? ''}
                  placeholder="RUDE"
                  inputMode="text"
                  enterKeyHint="done"
                  autoComplete="off"
                  onChange={(event) => ponerBorrador(i, 'rude', event.target.value)}
                  onKeyDown={(event) => alEnter(event, i)}
                  onBlur={() => guardar(i)}
                  className="min-w-0 flex-1 rounded-lg border border-slate-300 bg-card px-2 py-1.5 text-xs text-slate-600 sm:w-32 sm:flex-none"
                />
                {soloDudas ? null : (
                  <>
                    <button
                      type="button"
                      aria-label={`Subir a ${s.name}`}
                      disabled={i === 0}
                      onClick={() => mover(i, -1)}
                      className="h-8 w-8 shrink-0 rounded-lg border border-border text-sm text-slate-600 hover:border-primary hover:text-primary disabled:opacity-30"
                    >
                      ↑
                    </button>
                    <button
                      type="button"
                      aria-label={`Bajar a ${s.name}`}
                      disabled={i === total - 1}
                      onClick={() => mover(i, 1)}
                      className="h-8 w-8 shrink-0 rounded-lg border border-border text-sm text-slate-600 hover:border-primary hover:text-primary disabled:opacity-30"
                    >
                      ↓
                    </button>
                  </>
                )}
                <button
                  type="button"
                  aria-label={`Quitar a ${s.name}`}
                  onClick={() => quitar(i)}
                  className="ml-auto rounded-lg border border-border px-2 py-1.5 text-xs text-slate-500 hover:border-danger hover:text-danger sm:ml-0"
                >
                  Quitar
                </button>
              </div>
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
              className="w-full min-w-0 rounded-lg border border-slate-300 bg-card px-2 py-2 text-sm sm:w-auto sm:flex-1 sm:py-1.5"
            />
            <input
              aria-label="RUDE del estudiante nuevo"
              placeholder="RUDE (si lo tienes)"
              value={nuevo.rude}
              onChange={(event) => setNuevo((n) => ({ ...n, rude: event.target.value }))}
              className="w-40 min-w-0 flex-1 rounded-lg border border-slate-300 bg-card px-2 py-1.5 text-xs sm:w-36 sm:flex-none"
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
            {curso.ordenPropio
              ? 'Con tu propio orden, el nuevo va al final: súbelo con ↑.'
              : 'Se ordena solo, en orden alfabético como en la nómina.'}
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
