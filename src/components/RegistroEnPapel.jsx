import { useState } from 'react'
import Modal from './ui/Modal.jsx'
import { claveEstudiante, completarDia, esMarca, ponerMarca } from '../lib/asistenciaCuaderno.js'
import { COLUMNAS_FIJAS_SER, puntajeAsistencia, valoracionCualitativa } from '../lib/cuadernoPDC.js'
import {
  combinarCasillas,
  cuantasCasillas,
  ponerCasilla,
  problemaDeCasilla,
  topeDe,
} from '../lib/registroEnPapel.js'
import { aISO } from '../lib/calendarioEscolar.js'

/**
 * Pasar el registro de papel a la plataforma: la asistencia de las clases que
 * ya pasaron y las notas de cada casilla del registro oficial.
 *
 * POR QUÉ. El usuario llevaba el trimestre en hojas bond (25-09-2026). Pasar
 * lista fecha por fecha desde «Pasar lista» servía para la clase de hoy, no
 * para copiar seis semanas de golpe; y las notas por casilla no tenían dónde
 * ir. Esta pantalla se parece al papel: una fila por estudiante y una columna
 * por fecha o por casilla, y se llena con el teclado sin tocar el ratón.
 *
 * Lo escrito va a los mismos lugares que lo marcado en clase (`marcas` y
 * `casillas`): sale en el registro oficial, el Excel y el registro detallado.
 */

const ddmm = (iso) => {
  const [, m, d] = String(iso ?? '').split('-')
  return d && m ? `${d}/${m}` : iso
}

/** Moverse como en una planilla: Enter y flechas. */
function moverFoco(event) {
  const { fila, col, tabla } = event.currentTarget.dataset
  const destino = {
    ArrowDown: [Number(fila) + 1, Number(col)],
    Enter: [Number(fila) + 1, Number(col)],
    ArrowUp: [Number(fila) - 1, Number(col)],
    ArrowRight: [Number(fila), Number(col) + 1],
    ArrowLeft: [Number(fila), Number(col) - 1],
  }[event.key]
  if (!destino) return
  // En las casillas de notas las flechas laterales mueven el cursor dentro del
  // texto («35 40»); sólo saltan de casilla con la casilla vacía.
  if (
    (event.key === 'ArrowRight' || event.key === 'ArrowLeft') &&
    tabla === 'notas' &&
    event.currentTarget.value
  )
    return
  event.preventDefault()
  enfocar(tabla, ...destino)
}

function enfocar(tabla, fila, col) {
  document.querySelector(`[data-tabla="${tabla}"][data-fila="${fila}"][data-col="${col}"]`)?.focus()
}

export default function RegistroEnPapel({
  abierto,
  onCerrar,
  cursos = [],
  periodos = [],
  calendarMap = {},
  planes = {},
  marcas = {},
  onMarcas,
  casillas = {},
  onCasillas,
}) {
  const [cursoId, setCursoId] = useState(cursos[0]?.id ?? '')
  const curso = cursos.find((c) => c.id === cursoId) ?? cursos[0]
  const conFechas = periodos.filter((p) => (calendarMap[curso?.id]?.[p.id] ?? []).length)
  const hoy = aISO(new Date())
  // Por defecto, el trimestre en curso: el último que ya empezó.
  const enCurso =
    [...conFechas].reverse().find((p) => (calendarMap[curso?.id]?.[p.id] ?? [])[0] <= hoy) ??
    conFechas[0]
  const [periodoElegido, setPeriodoElegido] = useState('')
  const periodo = conFechas.find((p) => p.id === periodoElegido) ?? enCurso
  const [vista, setVista] = useState('asistencia')

  if (!curso) return null
  // Sólo las clases que ya pasaron: el papel no tiene nada de las que vienen.
  const fechas = (calendarMap[curso.id]?.[periodo?.id] ?? []).filter((f) => f <= hoy)
  const plan = planes?.[curso.id]?.[periodo?.id] ?? null
  const n = cuantasCasillas(plan?.criterios)
  const marcasCurso = marcas?.[curso.id] ?? {}
  const delPeriodo = casillas?.[curso.id]?.[periodo?.id] ?? {}

  const asistenciaDe = (clave) => {
    const lista = fechas.map((f) => marcasCurso?.[f]?.[clave]).filter(esMarca)
    const cuenta = (x) => lista.filter((m) => m === x).length
    return {
      ...Object.fromEntries(['A', 'F', 'R', 'L'].map((x) => [x, cuenta(x)])),
      nota: puntajeAsistencia({ clases: lista.length, faltas: cuenta('F'), retrasos: cuenta('R') }),
    }
  }

  const escribirMarca = (fecha, clave, texto, fila, col) => {
    const letra = String(texto).trim().slice(-1).toUpperCase()
    if (letra && !esMarca(letra)) return
    onMarcas(ponerMarca(marcas, { cursoId: curso.id, fecha, clave, marca: letra }))
    // Copiar del papel es columna por columna: con la letra puesta, al siguiente.
    if (letra) enfocar('asistencia', fila + 1, col)
  }

  // Las columnas de notas, en el orden del registro oficial.
  const columnas = [
    { campo: 'participacion', rotulo: 'Particip.', ayuda: COLUMNAS_FIJAS_SER[1].texto, dim: 'ser' },
    ...Array.from({ length: n.ser }, (_, k) => ({
      campo: `ser:${k}`,
      rotulo: `Ser ${k + 1}`,
      ayuda: plan?.criterios?.ser?.[k]?.texto ?? '',
      dim: 'ser',
    })),
    { prom: 'ser' },
    ...Array.from({ length: n.saber }, (_, k) => ({
      campo: `saber:${k}`,
      rotulo: `Saber ${k + 1}`,
      ayuda: plan?.criterios?.saber?.[k]?.texto ?? '',
      dim: 'saber',
    })),
    { prom: 'saber' },
    ...Array.from({ length: n.hacer }, (_, k) => ({
      campo: `hacer:${k}`,
      rotulo: `Hacer ${k + 1}`,
      ayuda: plan?.criterios?.hacer?.[k]?.texto ?? '',
      dim: 'hacer',
    })),
    { prom: 'hacer' },
    {
      campo: 'auto',
      rotulo: 'Autoev.',
      ayuda: 'Autoevaluación del estudiante (sobre 5)',
      dim: 'auto',
    },
  ]
  const editables = columnas.filter((c) => c.campo)
  // Lo mal escrito se dice en palabras, no sólo con el borde rojo: en el
  // celular no hay ratón para leer el aviso de la casilla.
  const errores = curso.students.flatMap((s) => {
    const suyas = delPeriodo[claveEstudiante(s, curso)] ?? {}
    return editables
      .map((c) => ({
        c,
        problema: suyas[c.campo] ? problemaDeCasilla(suyas[c.campo], c.campo) : '',
      }))
      .filter((x) => x.problema)
      .map((x) => `${s.name} · ${x.c.rotulo}: ${x.problema}`)
  })

  const pie = (
    <div className="flex w-full flex-wrap items-center justify-between gap-2 text-xs text-slate-500">
      <span>
        Se guarda solo, al escribir. Sale en el registro oficial, el Excel y el registro detallado.
      </span>
      <button
        type="button"
        onClick={onCerrar}
        className="rounded-lg bg-primary px-4 py-2 text-sm font-semibold text-white hover:bg-primary/90"
      >
        Listo
      </button>
    </div>
  )

  return (
    <Modal
      open={abierto}
      onClose={onCerrar}
      title="📝 Pasar mi registro de papel"
      size="full"
      footer={pie}
    >
      <div className="flex flex-wrap items-center gap-2">
        <select
          aria-label="Curso"
          value={curso.id}
          onChange={(event) => setCursoId(event.target.value)}
          className="rounded-lg border border-slate-300 bg-card px-3 py-1.5 text-sm font-semibold"
        >
          {cursos.map((c) => (
            <option key={c.id} value={c.id}>
              {c.label}
            </option>
          ))}
        </select>
        <select
          aria-label="Trimestre"
          value={periodo?.id ?? ''}
          onChange={(event) => setPeriodoElegido(event.target.value)}
          className="rounded-lg border border-slate-300 bg-card px-3 py-1.5 text-sm"
        >
          {conFechas.map((p) => (
            <option key={p.id} value={p.id}>
              {p.label}
            </option>
          ))}
        </select>
        <div role="tablist" className="ml-auto flex rounded-lg border border-border p-0.5">
          {[
            ['asistencia', 'Asistencia'],
            ['notas', 'Notas por casilla'],
          ].map(([id, nombre]) => (
            <button
              key={id}
              type="button"
              role="tab"
              aria-selected={vista === id}
              onClick={() => setVista(id)}
              className={`rounded-md px-3 py-1 text-sm font-medium ${
                vista === id ? 'bg-primary text-white' : 'text-slate-600 hover:text-primary'
              }`}
            >
              {nombre}
            </button>
          ))}
        </div>
      </div>

      {vista === 'asistencia' ? (
        <p className="mt-2 text-xs text-slate-500">
          Escribe <strong>A</strong>, <strong>F</strong>, <strong>R</strong> o <strong>L</strong>:
          al escribir baja solo al siguiente, como copiando la columna del papel. «Todos A» marca
          presentes a los que no tienen nada, y corriges sólo las faltas.
        </p>
      ) : (
        <p className="mt-2 text-xs text-slate-500">
          Una nota o varias en la misma casilla, separadas por espacio (<strong>35 40 38</strong>):
          se promedian solas. Ser y Participación sobre 10, Saber sobre 45, Hacer sobre 40,
          Autoevaluación sobre 5. La asistencia sale de la pestaña anterior.
        </p>
      )}

      {!periodo || (vista === 'asistencia' && !fechas.length) ? (
        <p className="mt-6 text-center text-sm text-slate-500">
          Este trimestre todavía no tiene clases pasadas con los días que elegiste para{' '}
          {curso.label}.
        </p>
      ) : (
        <div className="mt-3 max-h-[62dvh] overflow-auto rounded-xl border border-border">
          <table className="w-max border-collapse text-xs">
            <thead className="sticky top-0 z-10 bg-surface">
              <tr>
                <th className="sticky left-0 z-20 w-7 bg-surface px-2 py-1 text-left">N°</th>
                <th className="sticky left-7 z-20 min-w-36 bg-surface sm:min-w-48 px-2 py-1 text-left">
                  Apellidos y nombres
                </th>
                {vista === 'asistencia' ? (
                  <>
                    {fechas.map((f) => (
                      <th key={f} className="border-l border-border px-0.5 py-1 font-medium">
                        <div>{ddmm(f)}</div>
                        <button
                          type="button"
                          title="Marca A a los que no tienen nada ese día"
                          onClick={() =>
                            onMarcas(completarDia(marcas, { cursoId: curso.id, fecha: f, curso }))
                          }
                          className="mt-0.5 rounded bg-success/10 px-1 text-[10px] font-semibold text-success hover:bg-success/20"
                        >
                          todos A
                        </button>
                      </th>
                    ))}
                    {['A', 'F', 'R', 'L'].map((x) => (
                      <th key={x} className="border-l border-border px-1.5">
                        {x}
                      </th>
                    ))}
                    <th
                      className="border-l border-border px-1.5"
                      title="Asistencia sobre 10 (L no descuenta · 3 R = 1 F)"
                    >
                      /10
                    </th>
                  </>
                ) : (
                  <>
                    <th
                      className="border-l border-border px-1.5"
                      title={COLUMNAS_FIJAS_SER[0].texto}
                    >
                      Asist.
                    </th>
                    {columnas.map((c, i) =>
                      c.prom ? (
                        <th key={`p${i}`} className="border-l border-border bg-primary/10 px-1.5">
                          {c.prom === 'ser'
                            ? 'SER /10'
                            : c.prom === 'saber'
                              ? 'SABER /45'
                              : 'HACER /40'}
                        </th>
                      ) : (
                        <th
                          key={c.campo}
                          title={c.ayuda || undefined}
                          className="border-l border-border px-1 font-medium"
                        >
                          {c.rotulo}
                          {c.ayuda ? <span className="text-primary"> •</span> : null}
                        </th>
                      ),
                    )}
                    <th className="border-l border-border bg-primary/10 px-1.5">NOTA</th>
                    <th className="border-l border-border px-1.5">Val.</th>
                  </>
                )}
              </tr>
            </thead>
            <tbody>
              {curso.students.map((s, fila) => {
                const clave = claveEstudiante(s, curso)
                const asist = asistenciaDe(clave)
                return (
                  <tr key={clave} className="odd:bg-card even:bg-surface">
                    <td className="sticky left-0 z-[2] w-7 bg-inherit px-2 text-slate-500">
                      {fila + 1}
                    </td>
                    <td className="sticky left-7 z-[2] bg-inherit px-2 py-0.5 whitespace-nowrap">
                      {s.name}
                    </td>
                    {vista === 'asistencia' ? (
                      <>
                        {fechas.map((f, col) => {
                          const m = marcasCurso?.[f]?.[clave] ?? ''
                          return (
                            <td key={f} className="border-l border-border p-0 text-center">
                              <input
                                aria-label={`${s.name}, ${ddmm(f)}`}
                                data-tabla="asistencia"
                                data-fila={fila}
                                data-col={col}
                                value={m}
                                onChange={(event) =>
                                  escribirMarca(f, clave, event.target.value, fila, col)
                                }
                                onKeyDown={moverFoco}
                                onFocus={(event) => event.target.select()}
                                className={`h-6 w-7 bg-transparent text-center font-semibold uppercase outline-none focus:bg-primary/10 ${
                                  m === 'F'
                                    ? 'text-danger'
                                    : m === 'R'
                                      ? 'text-amber-600'
                                      : m === 'L'
                                        ? 'text-slate-500'
                                        : 'text-success'
                                }`}
                              />
                            </td>
                          )
                        })}
                        {['A', 'F', 'R', 'L'].map((x) => (
                          <td key={x} className="border-l border-border px-1.5 text-center">
                            {asist[x] || ''}
                          </td>
                        ))}
                        <td className="border-l border-border px-1.5 text-center font-semibold">
                          {asist.nota ?? ''}
                        </td>
                      </>
                    ) : (
                      <FilaNotas
                        columnas={columnas}
                        editables={editables}
                        fila={fila}
                        suyas={delPeriodo[clave] ?? {}}
                        asistencia={asist.nota}
                        onEscribir={(campo, texto) =>
                          onCasillas(
                            ponerCasilla(casillas, {
                              cursoId: curso.id,
                              periodoId: periodo.id,
                              clave,
                              campo,
                              texto,
                            }),
                          )
                        }
                      />
                    )}
                  </tr>
                )
              })}
            </tbody>
          </table>
        </div>
      )}
      {vista === 'notas' && errores.length ? (
        <div
          role="alert"
          className="mt-2 rounded-lg border border-danger/40 bg-danger/5 p-2 text-xs text-danger"
        >
          <p className="font-semibold">
            {errores.length === 1
              ? 'Una casilla no cuenta'
              : `${errores.length} casillas no cuentan`}{' '}
            hasta corregirlas:
          </p>
          <ul className="mt-0.5 list-disc pl-4">
            {errores.slice(0, 5).map((e) => (
              <li key={e}>{e}</li>
            ))}
          </ul>
          {errores.length > 5 ? <p>…y {errores.length - 5} más.</p> : null}
        </div>
      ) : null}
    </Modal>
  )
}

function FilaNotas({ columnas, editables, fila, suyas, asistencia, onEscribir }) {
  const r = combinarCasillas({ auto: null, manual: suyas, asistencia })
  return (
    <>
      <td className="border-l border-border px-1.5 text-center text-slate-500">
        {asistencia ?? ''}
      </td>
      {columnas.map((c, i) => {
        if (c.prom) {
          return (
            <td
              key={`p${i}`}
              className="border-l border-border bg-primary/10 px-1.5 text-center font-semibold"
            >
              {r.promedio[c.prom] ?? ''}
            </td>
          )
        }
        const texto = suyas[c.campo] ?? ''
        const problema = texto ? problemaDeCasilla(texto, c.campo) : ''
        const col = editables.indexOf(c)
        return (
          <td key={c.campo} className="border-l border-border p-0">
            <input
              aria-label={`${c.rotulo} (sobre ${topeDe(c.campo)})`}
              data-tabla="notas"
              data-fila={fila}
              data-col={col}
              value={texto}
              inputMode="decimal"
              title={problema || undefined}
              aria-invalid={problema ? true : undefined}
              onChange={(event) => onEscribir(c.campo, event.target.value)}
              onKeyDown={moverFoco}
              className={`h-6 w-14 bg-transparent px-1 text-center outline-none focus:bg-primary/10 ${
                problema ? 'rounded text-danger ring-1 ring-danger' : ''
              }`}
            />
          </td>
        )
      })}
      <td className="border-l border-border bg-primary/10 px-1.5 text-center font-bold">
        {r.nota ?? ''}
      </td>
      <td className="border-l border-border px-1.5 text-center">{valoracionCualitativa(r.nota)}</td>
    </>
  )
}
