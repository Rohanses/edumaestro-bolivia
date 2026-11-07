import { useState } from 'react'
import Modal from './ui/Modal.jsx'
import { useToast } from './ui/Toast.jsx'
import { claveEstudiante } from '../lib/asistenciaCuaderno.js'
import { aplicar, emparejar, leerLista } from '../lib/importarNee.js'
import { ALCANCES, nombreNecesidad } from '../lib/neeCuaderno.js'
import { traducirError } from '../lib/traducirError.js'

// Para las líneas en que la lista no dice qué necesidad es.
const RAPIDAS = [
  { etiqueta: 'Discapacidad visual', tipo: 'Discapacidad', subtipo: 'Visual' },
  { etiqueta: 'Discapacidad auditiva', tipo: 'Discapacidad', subtipo: 'Auditiva' },
  { etiqueta: 'Discapacidad intelectual', tipo: 'Discapacidad', subtipo: 'Intelectual' },
  { etiqueta: 'Discapacidad física o motora', tipo: 'Discapacidad', subtipo: 'Física o motora' },
  {
    etiqueta: 'Discapacidad mental o psíquica',
    tipo: 'Discapacidad',
    subtipo: 'Mental o psíquica',
  },
  { etiqueta: 'Discapacidad múltiple', tipo: 'Discapacidad', subtipo: 'Múltiple' },
  { etiqueta: 'Discapacidad (otra)', tipo: 'Discapacidad', subtipo: '' },
  { etiqueta: 'TEA', tipo: 'TEA', subtipo: '' },
  { etiqueta: 'TDAH', tipo: 'TDAH', subtipo: '' },
  { etiqueta: 'Dificultad de aprendizaje', tipo: 'Dificultad de aprendizaje', subtipo: 'General' },
  { etiqueta: 'Talento extraordinario', tipo: 'Talento extraordinario', subtipo: '' },
]
const claveOpcion = (o) => (o ? `${o.cursoId}|${o.clave}` : '')

/**
 * Pegar o subir una lista de estudiantes con discapacidad y marcarlos a todos
 * (lib/importarNee.js). Se revisa antes: lo seguro va marcado, lo dudoso se
 * elige y lo que no se encontró se dice.
 */
export default function ImportarNee({ abierto, onCerrar, grupos = [], nee, onNee, leerArchivo }) {
  const { toast } = useToast()
  const [texto, setTexto] = useState('')
  const [revision, setRevision] = useState(null)
  const [alcance, setAlcance] = useState('significativa')
  const [leyendo, setLeyendo] = useState(false)

  const revisar = (contenido) => {
    const filas = leerLista(contenido)
    if (!filas.length) {
      toast('No reconocí estudiantes en esa lista. Revisa que tenga nombres y cursos.', 'error')
      return
    }
    setRevision(
      emparejar(filas, { grupos, claveDe: claveEstudiante }).map((x) => ({
        ...x,
        incluir:
          (x.estado === 'ok' || x.estado === 'dudoso') && Boolean(x.eleccion && x.fila.necesidad),
      })),
    )
  }

  const alSubir = async (event) => {
    const archivo = event.target.files?.[0]
    event.target.value = ''
    if (!archivo) return
    setLeyendo(true)
    try {
      const lineas = await leerArchivo(archivo)
      const contenido = lineas.join('\n')
      setTexto(contenido)
      revisar(contenido)
    } catch (e) {
      toast(traducirError(e), 'error')
    } finally {
      setLeyendo(false)
    }
  }

  const cambiar = (i, cambio) =>
    setRevision((r) => r.map((x, k) => (k === i ? { ...x, ...cambio } : x)))

  const listos = (revision ?? []).filter((x) => x.incluir && x.eleccion && x.fila.necesidad)
  const marcar = () => {
    const r = aplicar(nee, listos, { alcance })
    onNee(r.nee)
    toast(
      `Listo: ${r.marcados} ${r.marcados === 1 ? 'estudiante marcado' : 'estudiantes marcados'}. En clase verás su 🧩 y el PDC de su curso traerá sus adaptaciones.`,
      'exito',
    )
    onCerrar()
  }

  const grupo = (estado) =>
    (revision ?? []).map((x, i) => ({ x, i })).filter(({ x }) => x.estado === estado)

  return (
    <Modal open={abierto} onClose={onCerrar} title="📋 Importar una lista de estudiantes" size="lg">
      {!revision ? (
        <div className="space-y-3">
          <p className="text-sm text-slate-600">
            Pega la lista que te dio la dirección (o súbela en Excel o PDF). Cada línea con el
            nombre, el curso y la discapacidad, en cualquier orden. Si el curso va como título
            («QUINTO A») y debajo los nombres, también sirve.
          </p>
          <textarea
            aria-label="Lista de estudiantes"
            rows={8}
            value={texto}
            onChange={(event) => setTexto(event.target.value)}
            placeholder={
              'APAZA MAMANI ANA LUCÍA\t5° A\tbaja visión\nBlanco Rojas Luis, quinto A, sordera\nQUINTO B\nÑuflo Ticona Eva - autismo'
            }
            className="w-full rounded-lg border border-slate-300 bg-card px-3 py-2 text-sm"
          />
          <div className="flex flex-wrap gap-2">
            <button
              type="button"
              disabled={!texto.trim()}
              onClick={() => revisar(texto)}
              className="rounded-xl bg-primary px-4 py-2 text-sm font-semibold text-white disabled:opacity-50"
            >
              Buscar en mis cursos →
            </button>
            <label className="cursor-pointer rounded-xl border border-border bg-card px-4 py-2 text-sm font-medium text-slate-700 hover:border-primary">
              {leyendo ? 'Leyendo…' : 'Subir Excel o PDF'}
              <input
                type="file"
                // Con los tipos además de las extensiones: Android deja elegir
                // así los archivos de WhatsApp que llegan sin extensión.
                accept=".xlsx,.xls,.csv,.pdf,.txt,application/pdf,text/plain,text/csv,application/vnd.ms-excel,application/vnd.openxmlformats-officedocument.spreadsheetml.sheet"
                className="sr-only"
                onChange={alSubir}
              />
            </label>
          </div>
          <p className="text-xs text-slate-500">
            Se guarda sólo la categoría de la necesidad, nunca el diagnóstico médico. Nada se marca
            hasta que lo revises.
          </p>
        </div>
      ) : (
        <div className="space-y-4">
          <p className="text-sm text-slate-700">
            <strong className="text-success">{grupo('ok').length} encontrados</strong>
            {grupo('dudoso').length ? (
              <>
                {' '}
                ·{' '}
                <strong className="text-accent-strong">
                  {grupo('dudoso').length} parecidos, revísalos
                </strong>
              </>
            ) : null}
            {grupo('repetido').length ? (
              <>
                {' '}
                · <span className="text-slate-500">{grupo('repetido').length} repetidos</span>
              </>
            ) : null}
            {grupo('no').length ? (
              <>
                {' '}
                · <strong className="text-danger">{grupo('no').length} no encontrados</strong>
              </>
            ) : null}
          </p>

          <ul className="max-h-[45vh] space-y-2 overflow-y-auto">
            {revision.map((x, i) => (
              <li
                key={i}
                className={`rounded-xl border p-2 text-sm ${
                  x.estado === 'ok'
                    ? 'border-success/40'
                    : x.estado === 'dudoso'
                      ? 'border-accent/60 bg-accent-soft/40'
                      : x.estado === 'repetido'
                        ? 'border-border bg-slate-50 opacity-70'
                        : 'border-danger/40 bg-danger/5'
                }`}
              >
                <div className="flex items-start gap-2">
                  {x.estado === 'repetido' ? (
                    <span className="mt-0.5 text-slate-400">=</span>
                  ) : x.estado !== 'no' ? (
                    <input
                      type="checkbox"
                      aria-label={`Marcar a ${x.fila.nombre}`}
                      checked={x.incluir}
                      disabled={!x.eleccion || !x.fila.necesidad}
                      onChange={(event) => cambiar(i, { incluir: event.target.checked })}
                      className="mt-1 h-4 w-4 accent-primary"
                    />
                  ) : (
                    <span className="mt-0.5 text-danger">✗</span>
                  )}
                  <div className="min-w-0 flex-1">
                    <p className="text-xs text-slate-500">En la lista: «{x.fila.texto}»</p>
                    {x.estado === 'ok' ? (
                      <p className="font-medium text-slate-800">
                        {x.eleccion.nombre}{' '}
                        <span className="font-normal text-slate-500">
                          · {x.eleccion.cursoLabel}
                        </span>
                      </p>
                    ) : x.estado === 'repetido' ? (
                      <p className="text-xs text-slate-500">
                        {x.eleccion.nombre} ({x.eleccion.cursoLabel}) ya está más arriba en la
                        lista: se marca una sola vez, con lo que dice la primera.
                      </p>
                    ) : x.estado === 'dudoso' ? (
                      <>
                        <p className="text-xs text-accent-strong">
                          {x.eleccion
                            ? 'El más parecido de su curso. Revisa que sea él o ella:'
                            : x.fueraDeSuCurso
                              ? 'En su curso no hay nadie parecido. ¿Es alguno de estos, de otro curso?'
                              : 'Hay más de uno parecido. Elige quién es:'}
                        </p>
                        <select
                          aria-label="¿Quién es?"
                          value={claveOpcion(x.eleccion)}
                          onChange={(event) => {
                            const eleccion =
                              x.opciones.find((o) => claveOpcion(o) === event.target.value) ?? null
                            cambiar(i, { eleccion, incluir: Boolean(eleccion && x.fila.necesidad) })
                          }}
                          className="mt-1 w-full rounded-lg border border-slate-300 bg-card px-2 py-1.5 text-sm"
                        >
                          <option value="">¿Quién es? Elige…</option>
                          {x.opciones.map((o) => (
                            <option key={claveOpcion(o)} value={claveOpcion(o)}>
                              {o.nombre} · {o.cursoLabel}
                            </option>
                          ))}
                        </select>
                      </>
                    ) : (
                      <p className="text-xs text-danger">
                        No está en tus cursos del cuaderno: revisa el nombre o agrégalo a su curso.
                      </p>
                    )}
                    {x.estado !== 'no' && x.estado !== 'repetido' ? (
                      x.fila.necesidad ? (
                        <p className="text-xs text-primary">{nombreNecesidad(x.fila.necesidad)}</p>
                      ) : (
                        <select
                          aria-label="¿Qué necesidad?"
                          value=""
                          onChange={(event) => {
                            const r = RAPIDAS[Number(event.target.value)]
                            if (!r) return
                            cambiar(i, {
                              fila: { ...x.fila, necesidad: { tipo: r.tipo, subtipo: r.subtipo } },
                              incluir: Boolean(x.eleccion),
                            })
                          }}
                          className="mt-1 w-full rounded-lg border border-accent/60 bg-card px-2 py-1.5 text-xs"
                        >
                          <option value="">La lista no dice la necesidad: elígela…</option>
                          {RAPIDAS.map((r, k) => (
                            <option key={r.etiqueta} value={k}>
                              {r.etiqueta}
                            </option>
                          ))}
                        </select>
                      )
                    ) : null}
                  </div>
                </div>
              </li>
            ))}
          </ul>

          <div>
            <p className="mb-1 text-xs font-semibold text-slate-700">
              Para los nuevos (lo puedes cambiar después, uno por uno):
            </p>
            <div className="grid gap-1.5 sm:grid-cols-2">
              {ALCANCES.map((a) => (
                <button
                  key={a.valor}
                  type="button"
                  aria-pressed={alcance === a.valor}
                  onClick={() => setAlcance(a.valor)}
                  className={`rounded-lg border px-2 py-1.5 text-left text-xs ${
                    alcance === a.valor
                      ? 'border-primary bg-primary/10 text-slate-800'
                      : 'border-border bg-card text-slate-600'
                  }`}
                >
                  <span className="block font-semibold">{a.etiqueta}</span>
                  <span className="block text-[11px] text-slate-500">{a.ayuda}</span>
                </button>
              ))}
            </div>
          </div>

          <div className="flex flex-wrap justify-between gap-2">
            <button
              type="button"
              onClick={() => setRevision(null)}
              className="rounded-xl border border-border px-3 py-2 text-sm"
            >
              ← Cambiar la lista
            </button>
            <button
              type="button"
              disabled={!listos.length}
              onClick={marcar}
              className="rounded-xl bg-primary px-4 py-2 text-sm font-semibold text-white disabled:opacity-50"
            >
              Marcar {listos.length} {listos.length === 1 ? 'estudiante' : 'estudiantes'}
            </button>
          </div>
        </div>
      )}
    </Modal>
  )
}
