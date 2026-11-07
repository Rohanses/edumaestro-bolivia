import { useState } from 'react'
import Modal from './ui/Modal.jsx'
import { claveEstudiante, completarDia, esMarca, ponerMarca } from '../lib/asistenciaCuaderno.js'
import {
  COLUMNAS_FIJAS_SER,
  evaluacionCualitativa,
  puntajeAsistencia,
  valoracionCualitativa,
} from '../lib/cuadernoPDC.js'
import {
  PUNTOS_FICHA,
  combinarCasillas,
  cuantasCasillas,
  tablaFicha,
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
    tabla !== 'asistencia' &&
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
  vistaInicial = 'asistencia',
  onPreparar,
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
  const [vista, setVista] = useState(vistaInicial)
  // En el celular se ve una columna a la vez; la planilla entera, a pedido.
  const [verPlanilla, setVerPlanilla] = useState(false)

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
            ['notas', 'Notas'],
            ['auto', 'Autoevaluación'],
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
        <>
          <p className={`mt-2 text-xs text-slate-500 ${verPlanilla ? '' : 'hidden sm:block'}`}>
            Escribe <strong>A</strong>, <strong>F</strong>, <strong>R</strong> o <strong>L</strong>:
            al escribir baja solo al siguiente, como copiando la columna del papel. «Todos A» marca
            presentes a los que no tienen nada, y corriges sólo las faltas.
          </p>
          <p className={`mt-2 text-xs text-slate-500 sm:hidden ${verPlanilla ? 'hidden' : ''}`}>
            Elige la clase con las flechas, toca «Todos A» y corrige sólo a los que faltaron o
            llegaron tarde.
          </p>
        </>
      ) : vista === 'auto' ? null : (
        <p className="mt-2 text-xs text-slate-500">
          Una nota o varias en la misma casilla, separadas por espacio (<strong>35 40 38</strong>):
          se promedian solas. Ser y Participación sobre 10, Saber sobre 45, Hacer sobre 40,
          Autoevaluación sobre 5. La asistencia sale de la pestaña anterior.
        </p>
      )}

      {vista !== 'asistencia' && evaluacionCualitativa(curso) ? (
        <p className="mt-6 rounded-lg bg-surface p-3 text-center text-sm text-slate-600">
          En Educación Inicial la evaluación es <strong>cualitativa</strong>: no lleva notas. El
          registro de {curso.label} sale con columnas para escribir sus logros, lo que está en
          proceso y los apoyos.
        </p>
      ) : vista === 'auto' && periodo ? (
        <Autoevaluacion
          curso={curso}
          periodo={periodo}
          delPeriodo={delPeriodo}
          onEscribir={(clave, texto) =>
            onCasillas(
              ponerCasilla(casillas, {
                cursoId: curso.id,
                periodoId: periodo.id,
                clave,
                campo: 'auto',
                texto,
              }),
            )
          }
        />
      ) : !periodo || (vista === 'asistencia' && !fechas.length) ? (
        <div className="mt-6 space-y-3 text-center text-sm text-slate-500">
          <p>
            Este trimestre todavía no tiene clases pasadas con los días que elegiste para{' '}
            {curso.label}.
          </p>
          {onPreparar ? (
            <button
              type="button"
              onClick={() => onPreparar(2)}
              className="rounded-lg bg-primary px-3 py-2 text-sm font-semibold text-white hover:bg-primary/90"
            >
              Revisar mis días de clase
            </button>
          ) : null}
        </div>
      ) : (
        <>
          {!verPlanilla ? (
            <div className="sm:hidden">
              <PorColumna
                vista={vista}
                curso={curso}
                fechas={fechas}
                marcasCurso={marcasCurso}
                editables={editables}
                delPeriodo={delPeriodo}
                onMarca={(fecha, clave, marca) =>
                  onMarcas(ponerMarca(marcas, { cursoId: curso.id, fecha, clave, marca }))
                }
                onTodosA={(fecha) =>
                  onMarcas(completarDia(marcas, { cursoId: curso.id, fecha, curso }))
                }
                onEscribir={(clave, campo, texto) =>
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
            </div>
          ) : null}
          <button
            type="button"
            onClick={() => setVerPlanilla((v) => !v)}
            className="mt-2 text-xs font-medium text-primary underline sm:hidden"
          >
            {verPlanilla
              ? 'Volver a una columna a la vez'
              : 'Ver toda la planilla (promedios y nota)'}
          </button>
          <div
            className={`${verPlanilla ? '' : 'hidden sm:block'} mt-3 max-h-[62dvh] overflow-auto rounded-xl border border-border`}
          >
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
        </>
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

const MARCAS_BOTON = [
  ['A', 'Asistió', 'border-success bg-success text-white'],
  ['R', 'Retraso', 'border-amber-500 bg-amber-500 text-white'],
  ['L', 'Licencia', 'border-slate-500 bg-slate-500 text-white'],
  ['F', 'Falta', 'border-danger bg-danger text-white'],
]

/**
 * Una columna a la vez, para el celular: una fecha (o una casilla de nota) y la
 * lista con los nombres COMPLETOS. En una pantalla de celular la planilla
 * entera dejaba ver la columna de nombres y apenas un pedazo de las casillas
 * (el usuario, 28-09-2026: «no podía ver nombres de forma amable»).
 */
function PorColumna({
  vista,
  curso,
  fechas,
  marcasCurso,
  editables,
  delPeriodo,
  onMarca,
  onTodosA,
  onEscribir,
}) {
  const [iFecha, setIFecha] = useState(Math.max(0, fechas.length - 1))
  const [iCampo, setICampo] = useState(0)
  const esAsistencia = vista === 'asistencia'
  const total = esAsistencia ? fechas.length : editables.length
  const i = Math.min(esAsistencia ? iFecha : iCampo, Math.max(0, total - 1))
  const mover = (d) => {
    const nuevo = Math.min(total - 1, Math.max(0, i + d))
    if (esAsistencia) setIFecha(nuevo)
    else setICampo(nuevo)
  }
  const fecha = fechas[i]
  const campo = editables[i]
  const flecha =
    'grid h-9 w-9 shrink-0 place-items-center rounded-lg border border-border text-lg text-slate-600 disabled:opacity-30'

  return (
    <div className="mt-3 space-y-2">
      <div className="flex items-center gap-2">
        <button
          type="button"
          aria-label="Anterior"
          disabled={i <= 0}
          onClick={() => mover(-1)}
          className={flecha}
        >
          ‹
        </button>
        <select
          aria-label={esAsistencia ? 'Fecha' : 'Casilla'}
          value={i}
          onChange={(e) => (esAsistencia ? setIFecha : setICampo)(Number(e.target.value))}
          className="min-w-0 flex-1 rounded-lg border border-slate-300 bg-card px-2 py-2 text-sm font-semibold"
        >
          {esAsistencia
            ? fechas.map((f, k) => (
                <option key={f} value={k}>
                  Clase del {ddmm(f)}
                </option>
              ))
            : editables.map((c, k) => (
                <option key={c.campo} value={k}>
                  {c.rotulo} (sobre {topeDe(c.campo)})
                </option>
              ))}
        </select>
        <button
          type="button"
          aria-label="Siguiente"
          disabled={i >= total - 1}
          onClick={() => mover(1)}
          className={flecha}
        >
          ›
        </button>
      </div>
      {esAsistencia ? (
        <button
          type="button"
          onClick={() => onTodosA(fecha)}
          className="w-full rounded-lg border border-success/50 bg-success/10 px-3 py-2 text-sm font-semibold text-success"
        >
          Todos A en esta clase (a los que no tienen nada)
        </button>
      ) : campo?.ayuda ? (
        <p className="rounded-lg bg-surface px-2 py-1 text-xs text-slate-600">{campo.ayuda}</p>
      ) : null}

      <ul className="divide-y divide-border rounded-xl border border-border">
        {curso.students.map((s, fila) => {
          const clave = claveEstudiante(s, curso)
          if (esAsistencia) {
            const m = marcasCurso?.[fecha]?.[clave] ?? ''
            return (
              <li key={clave} className="px-3 py-2">
                <p className="text-sm leading-snug text-slate-800">
                  <span className="mr-1.5 text-xs text-slate-400">{fila + 1}</span>
                  {s.name}
                </p>
                <div className="mt-1.5 grid grid-cols-4 gap-1.5">
                  {MARCAS_BOTON.map(([letra, nombre, activo]) => (
                    <button
                      key={letra}
                      type="button"
                      aria-pressed={m === letra}
                      aria-label={`${s.name}: ${nombre}`}
                      onClick={() => onMarca(fecha, clave, m === letra ? '' : letra)}
                      className={`rounded-lg border py-1.5 text-sm font-bold ${
                        m === letra ? activo : 'border-border bg-card text-slate-500'
                      }`}
                    >
                      {letra}
                    </button>
                  ))}
                </div>
              </li>
            )
          }
          const texto = delPeriodo?.[clave]?.[campo.campo] ?? ''
          const problema = texto ? problemaDeCasilla(texto, campo.campo) : ''
          return (
            <li key={clave} className="flex items-center gap-2 px-3 py-2">
              <p className="min-w-0 flex-1 text-sm leading-snug text-slate-800">
                <span className="mr-1.5 text-xs text-slate-400">{fila + 1}</span>
                {s.name}
                {problema ? <span className="block text-xs text-danger">{problema}</span> : null}
              </p>
              <input
                aria-label={`${s.name}: ${campo.rotulo}`}
                inputMode="decimal"
                enterKeyHint="next"
                value={texto}
                data-tabla="columna"
                data-fila={fila}
                data-col={0}
                onChange={(e) => onEscribir(clave, campo.campo, e.target.value)}
                onKeyDown={moverFoco}
                className={`w-20 shrink-0 rounded-lg border px-2 py-1.5 text-center text-sm ${
                  problema ? 'border-danger text-danger' : 'border-slate-300'
                }`}
              />
            </li>
          )
        })}
      </ul>
    </div>
  )
}

/**
 * La autoevaluación del trimestre: 5 puntos (convivencia y participación), que pone el
 * propio estudiante (RM 0001/2026, Art. 29). Antes sólo se podía escribir en
 * una casilla de la planilla; aquí, un toque por estudiante, y la tabla para
 * pasar la ficha de «Materiales» a los 5 puntos. Va a la misma casilla que la
 * planilla, así que sale en el registro oficial, el Excel y la nota del
 * trimestre.
 */
function Autoevaluacion({ curso, periodo, delPeriodo, onEscribir }) {
  const tabla = tablaFicha()
  const puestas = curso.students.filter((s) => delPeriodo?.[claveEstudiante(s, curso)]?.auto).length
  return (
    <div className="mt-3 space-y-2">
      <div className="rounded-lg bg-surface p-2 text-xs text-slate-600">
        <p>
          Toca los puntos que se dio cada estudiante (sobre 5) en el {periodo.label.toLowerCase()}.
          Con la ficha de «Materiales del PDC»: suma <strong>2 por cada «Siempre»</strong> y{' '}
          <strong>1 por cada «A veces»</strong> (de 0 a {PUNTOS_FICHA}).
        </p>
        <p className="mt-1 flex flex-wrap gap-x-3 gap-y-0.5 font-medium text-slate-700">
          {tabla.map((t) => (
            <span key={t.nota}>
              {t.desde === t.hasta ? t.desde : `${t.desde}-${t.hasta}`} → {t.nota}
            </span>
          ))}
        </p>
      </div>
      <p className="text-xs text-slate-500">
        {puestas} de {curso.students.length} con autoevaluación.
      </p>
      <ul className="divide-y divide-border rounded-xl border border-border">
        {curso.students.map((s, fila) => {
          const clave = claveEstudiante(s, curso)
          const actual = String(delPeriodo?.[clave]?.auto ?? '').trim()
          return (
            <li key={clave} className="flex flex-wrap items-center gap-x-2 gap-y-1.5 px-3 py-2">
              <p className="min-w-0 flex-1 basis-[calc(100%-2rem)] text-sm leading-snug text-slate-800 sm:basis-0">
                <span className="mr-1.5 text-xs text-slate-400">{fila + 1}</span>
                {s.name}
              </p>
              <div className="grid w-full grid-cols-6 gap-1 sm:flex sm:w-auto">
                {[0, 1, 2, 3, 4, 5].map((n) => (
                  <button
                    key={n}
                    type="button"
                    aria-pressed={actual === String(n)}
                    aria-label={`${s.name}: ${n} de 5`}
                    onClick={() => onEscribir(clave, actual === String(n) ? '' : String(n))}
                    className={`h-9 rounded-lg border text-sm font-bold sm:w-9 ${
                      actual === String(n)
                        ? 'border-primary bg-primary text-white'
                        : 'border-border bg-card text-slate-500'
                    }`}
                  >
                    {n}
                  </button>
                ))}
              </div>
            </li>
          )
        })}
      </ul>
    </div>
  )
}
