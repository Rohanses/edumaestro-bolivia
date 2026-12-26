import { useState } from 'react'
import Modal from './ui/Modal.jsx'
import { APROBACION, filtrarFilas } from '../lib/notasDelTrimestre.js'
import { notasDelAnio } from '../lib/notasDelAnio.js'

const color = (n, tope = 100) =>
  n === null || n === undefined
    ? 'text-slate-400'
    : (n * 100) / tope < APROBACION
      ? 'font-semibold text-danger'
      : 'text-slate-800'
const ver = (n) => (n === null || n === undefined ? '—' : n)

const ANIO = '__anio'

/**
 * «Todo el año» (lib/notasDelAnio.js, 25-12-2026): los tres trimestres, el
 * promedio anual y quién queda retenido, sin descargar el Excel.
 */
function NotasDelAnio({ curso, periodos, calcular }) {
  const [soloRetenidos, setSoloRetenidos] = useState(false)
  const { filas, resumen } = notasDelAnio({ curso, periodos, calcular })
  const visibles = soloRetenidos ? filas.filter((f) => f.situacion === 'retenido') : filas
  return (
    <>
      <div
        className="mt-3 grid grid-cols-2 gap-2 text-xs"
        role="group"
        aria-label="Resumen del año"
      >
        <div className="rounded-lg bg-slate-50 px-3 py-2">
          <strong className="block text-base text-slate-800">{ver(resumen.promedio)}</strong>
          promedio anual · {resumen.conPromedio} de {resumen.estudiantes}
        </div>
        <button
          type="button"
          aria-pressed={soloRetenidos}
          onClick={() => setSoloRetenidos((v) => !v)}
          className={`rounded-lg px-3 py-2 text-left ${soloRetenidos ? 'bg-primary/10 ring-2 ring-primary' : 'bg-slate-50 hover:bg-primary/5'}`}
        >
          <strong
            className={`block text-base ${resumen.retenidos ? 'text-danger' : 'text-slate-800'}`}
          >
            {resumen.retenidos}
          </strong>
          con menos de {APROBACION} (retenidos)
        </button>
      </div>
      {resumen.faltaATodos.length ? (
        <p className="mt-2 rounded-lg bg-accent-soft px-3 py-2 text-xs text-slate-700">
          Para el promedio anual faltan las notas del {resumen.faltaATodos.join(' y del ')}.
          Agrégalo en «Mis clases» (paso 2 de Preparar) o pasa sus notas en «Mi registro de papel».
        </p>
      ) : null}
      <div className="mt-3 overflow-x-auto">
        <table className="w-full border-collapse text-xs">
          <thead>
            <tr className="bg-slate-100 text-slate-600">
              <th className="px-2 py-1.5 text-left">Estudiante</th>
              {periodos.map((p, i) => (
                <th key={p.id} className="px-1.5 py-1.5" title={p.label}>
                  T{i + 1}
                </th>
              ))}
              <th className="px-1.5 py-1.5">Anual</th>
              <th className="hidden px-1.5 py-1.5 sm:table-cell">Situación</th>
            </tr>
          </thead>
          <tbody>
            {visibles.map((f) => (
              <tr key={f.clave} className="border-b border-border">
                <td className="px-2 py-1.5">
                  <span className="text-slate-400">{f.numero}.</span> {f.nombre}
                </td>
                {f.notas.map((n) => (
                  <td key={n.id} className={`px-1.5 py-1.5 text-center ${color(n.nota)}`}>
                    {ver(n.nota)}
                  </td>
                ))}
                <td className={`px-1.5 py-1.5 text-center text-sm ${color(f.promedio)}`}>
                  {ver(f.promedio)}
                </td>
                <td
                  className={`hidden px-1.5 py-1.5 text-center sm:table-cell ${f.situacion === 'retenido' ? 'font-semibold text-danger' : 'text-slate-600'}`}
                >
                  {f.situacion === 'retenido'
                    ? 'Retenido'
                    : f.situacion === 'promovido'
                      ? 'Promovido'
                      : '—'}
                </td>
              </tr>
            ))}
          </tbody>
        </table>
      </div>
      <p className="mt-3 text-[11px] leading-4 text-slate-500">
        Promedio anual: el de los tres trimestres, redondeado (Reglamento, Art. 58); con uno o dos
        no es anual. Con menos de {APROBACION} en el área, el estudiante queda retenido (Art. 58.a).
        Es la misma cuenta del centralizador del Excel.
      </p>
    </>
  )
}

/**
 * Las notas del trimestre en el cuaderno (lib/notasDelTrimestre.js): la de
 * cada PDC, la trimestral y la autoevaluación, sin descargar nada.
 *
 * @param calcular (curso, periodo) → lo de `notasDelTrimestre`
 */
export default function NotasTrimestre({
  abierto,
  onCerrar,
  cursos = [],
  periodos = [],
  periodoInicial,
  calcular,
  onAutoevaluacion,
  onFichas,
  onConfirmar,
  todosLosPeriodos = [],
}) {
  const [cursoId, setCursoId] = useState(cursos[0]?.id ?? '')
  const [periodoId, setPeriodoId] = useState(periodoInicial ?? periodos[0]?.id ?? '')
  // Los números de arriba también filtran: «2 por debajo de 51» muestra a esos
  // dos, sin recorrer la lista entera en el celular (pedido del 15-10-2026).
  const [filtro, setFiltro] = useState('todos')
  const curso = cursos.find((c) => c.id === cursoId) ?? cursos[0]
  const conAnio = todosLosPeriodos.length === 3
  const anio = conAnio && periodoId === ANIO
  const periodo = periodos.find((p) => p.id === periodoId) ?? periodos[0]
  if (!curso || !periodo) return null
  const { pdcs, filas, resumen } = calcular(curso, periodo)
  const sinConfirmar = pdcs.filter((p) => !p.confirmado)
  const visibles = filtrarFilas(filas, filtro)
  const tarjeta = (activo) =>
    `rounded-lg px-2 py-2 text-left sm:px-3 ${
      activo ? 'bg-primary/10 ring-2 ring-primary' : 'bg-slate-50 hover:bg-primary/5'
    }`
  const alternar = (id) => setFiltro((f) => (f === id ? 'todos' : id))

  return (
    <Modal open={abierto} onClose={onCerrar} title="📊 Notas del trimestre" size="xl">
      <div className="flex flex-wrap gap-2">
        <select
          aria-label="Curso"
          value={curso.id}
          onChange={(event) => setCursoId(event.target.value)}
          className="rounded-lg border border-slate-300 bg-card px-3 py-2 text-sm font-semibold"
        >
          {cursos.map((c) => (
            <option key={c.id} value={c.id}>
              {c.label}
            </option>
          ))}
        </select>
        {periodos.length > 1 || conAnio ? (
          <select
            aria-label="Trimestre"
            value={anio ? ANIO : periodo.id}
            onChange={(event) => setPeriodoId(event.target.value)}
            className="rounded-lg border border-slate-300 bg-card px-3 py-2 text-sm"
          >
            {periodos.map((p) => (
              <option key={p.id} value={p.id}>
                {p.label}
              </option>
            ))}
            {conAnio ? <option value={ANIO}>📅 Todo el año (promedio anual)</option> : null}
          </select>
        ) : null}
      </div>
      {anio ? (
        <NotasDelAnio curso={curso} periodos={todosLosPeriodos} calcular={calcular} />
      ) : (
        <>
          <div
            className="mt-3 grid grid-cols-3 gap-2 text-xs"
            role="group"
            aria-label="Filtrar estudiantes"
          >
            <button
              type="button"
              aria-pressed={filtro === 'todos'}
              onClick={() => setFiltro('todos')}
              className={tarjeta(filtro === 'todos')}
            >
              <strong className="block text-base text-slate-800">{ver(resumen.promedio)}</strong>
              promedio · {resumen.conNota} de {resumen.estudiantes}
            </button>
            <button
              type="button"
              aria-pressed={filtro === 'debajo'}
              onClick={() => alternar('debajo')}
              className={tarjeta(filtro === 'debajo')}
            >
              <strong
                className={`block text-base ${resumen.debajo ? 'text-danger' : 'text-slate-800'}`}
              >
                {resumen.debajo}
              </strong>
              por debajo de {APROBACION}
            </button>
            <button
              type="button"
              aria-pressed={filtro === 'faltan'}
              onClick={() => alternar('faltan')}
              className={tarjeta(filtro === 'faltan')}
            >
              <strong className="block text-base text-slate-800">
                {resumen.sinAutoevaluacion}
              </strong>
              sin autoevaluación
            </button>
          </div>
          {resumen.sinAutoevaluacion || onFichas ? (
            <div className="mt-2 flex flex-wrap gap-2 text-xs">
              {resumen.sinAutoevaluacion ? (
                <button
                  type="button"
                  onClick={onAutoevaluacion}
                  className="rounded-md border border-primary/40 px-2.5 py-1.5 font-semibold text-primary"
                >
                  Cargar autoevaluación
                </button>
              ) : null}
              {onFichas ? (
                <button
                  type="button"
                  onClick={() => onFichas(curso, periodo)}
                  title="Una ficha por estudiante con su nombre, dos por hoja"
                  className="rounded-md border border-border bg-card px-2.5 py-1.5 font-medium text-slate-700"
                >
                  Fichas de autoevaluación (PDF)
                </button>
              ) : null}
            </div>
          ) : null}

          {sinConfirmar.length ? (
            <p className="mt-2 flex flex-wrap items-center gap-2 rounded-lg bg-accent-soft px-3 py-2 text-xs text-slate-700">
              <span className="flex-1">
                {sinConfirmar.map((p) => `PDC ${p.num}`).join(', ')} sin confirmar: su nota se ve
                aquí como provisional (*), pero todavía no entra a la nota del trimestre.
              </span>
              <button
                type="button"
                onClick={onConfirmar}
                className="rounded-md border border-primary/40 bg-card px-2 py-1 font-semibold text-primary"
              >
                Ir al cierre del PDC
              </button>
            </p>
          ) : null}

          {/* Celular: una tarjeta por estudiante. */}
          {filtro !== 'todos' ? (
            <p className="mt-3 flex items-center justify-between gap-2 text-xs text-slate-600">
              <span>
                {visibles.length
                  ? `${visibles.length} de ${filas.length} estudiantes`
                  : filtro === 'debajo'
                    ? `Nadie por debajo de ${APROBACION}.`
                    : 'Todos tienen su autoevaluación.'}
              </span>
              <button
                type="button"
                onClick={() => setFiltro('todos')}
                className="font-semibold text-primary underline"
              >
                Ver todos
              </button>
            </p>
          ) : null}
          <ul className="mt-3 space-y-2 sm:hidden">
            {visibles.map((f) => (
              <li key={f.clave} className="rounded-xl border border-border p-3">
                <p className="flex items-start justify-between gap-2">
                  <span className="text-sm font-medium text-slate-800">
                    {f.numero}. {f.nombre}
                  </span>
                  <span className={`shrink-0 text-lg ${color(f.nota)}`}>
                    {ver(f.nota)}
                    {f.valoracion ? (
                      <span className="ml-1 text-xs font-normal text-slate-500">
                        {f.valoracion}
                      </span>
                    ) : null}
                  </span>
                </p>
                <p className="mt-1 text-xs text-slate-600">
                  {f.porPdc.map((p, k) => (
                    <span key={p.num}>
                      {k ? ' · ' : ''}PDC {p.num}:{' '}
                      <span className={color(p.nota)}>
                        {ver(p.nota)}
                        {pdcs.find((x) => x.num === p.num)?.confirmado ? '' : '*'}
                      </span>
                    </span>
                  ))}
                </p>
                <p className="text-xs text-slate-500">
                  Ser {ver(f.ser)} · Saber {ver(f.saber)} · Hacer {ver(f.hacer)} · Autoev.{' '}
                  {ver(f.auto)}
                  {f.faltan.length ? (
                    <span className="text-accent-strong"> · falta: {f.faltan.join(', ')}</span>
                  ) : null}
                </p>
              </li>
            ))}
          </ul>

          {/* Pantalla ancha: la tabla. */}
          <div className="mt-3 hidden overflow-x-auto sm:block">
            <table className="w-full border-collapse text-xs">
              <thead>
                <tr className="bg-slate-100 text-slate-600">
                  <th className="px-2 py-1.5 text-left">N°</th>
                  <th className="px-2 py-1.5 text-left">Estudiante</th>
                  {pdcs.map((p) => (
                    <th key={p.num} className="px-2 py-1.5">
                      PDC {p.num}
                      {p.confirmado ? '' : '*'}
                    </th>
                  ))}
                  <th className="px-2 py-1.5">Ser /10</th>
                  <th className="px-2 py-1.5">Saber /45</th>
                  <th className="px-2 py-1.5">Hacer /40</th>
                  <th className="px-2 py-1.5">Autoev. /5</th>
                  <th className="px-2 py-1.5">Nota</th>
                  <th className="px-2 py-1.5">Val.</th>
                </tr>
              </thead>
              <tbody>
                {visibles.map((f) => (
                  <tr key={f.clave} className="border-b border-border">
                    <td className="px-2 py-1.5 text-slate-400">{f.numero}</td>
                    <td className="px-2 py-1.5">{f.nombre}</td>
                    {f.porPdc.map((p) => (
                      <td key={p.num} className={`px-2 py-1.5 text-center ${color(p.nota)}`}>
                        {ver(p.nota)}
                      </td>
                    ))}
                    <td className={`px-2 py-1.5 text-center ${color(f.ser, 10)}`}>{ver(f.ser)}</td>
                    <td className={`px-2 py-1.5 text-center ${color(f.saber, 45)}`}>
                      {ver(f.saber)}
                    </td>
                    <td className={`px-2 py-1.5 text-center ${color(f.hacer, 40)}`}>
                      {ver(f.hacer)}
                    </td>
                    <td className="px-2 py-1.5 text-center">{ver(f.auto)}</td>
                    <td className={`px-2 py-1.5 text-center text-sm ${color(f.nota)}`}>
                      {ver(f.nota)}
                    </td>
                    <td className="px-2 py-1.5 text-center">{f.valoracion}</td>
                  </tr>
                ))}
              </tbody>
            </table>
          </div>

          <p className="mt-3 text-[11px] leading-4 text-slate-500">
            PDC: la nota de cada mes sobre 100 (Ser, Saber y Hacer), para seguir el proceso; en
            rojo, menos de {APROBACION}: conviene reforzar en el siguiente PDC. Nota del trimestre:
            Ser 10 + Saber 45 + Hacer 40 + Autoevaluación 5, con los PDC confirmados y lo pasado del
            papel. Es la misma cuenta del registro que descargas.
          </p>
        </>
      )}
    </Modal>
  )
}
