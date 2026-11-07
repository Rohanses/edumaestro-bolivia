import { useState } from 'react'
import Modal from './ui/Modal.jsx'
import { claveEstudiante } from '../lib/asistenciaCuaderno.js'
import { experienciaDe, ponerExperiencia } from '../lib/estrategiaRespaldo.js'
import { marcaDe, ponerMarca } from '../lib/rutaRefuerzo.js'
import { CAPACIDADES, CRITERIOS, NIVELES_SEC } from '../lib/estrategiaSecundariaDatos.js'
import {
  EXP_CAPACIDADES,
  EXP_SESIONES,
  MAX_SESIONES,
  NIVELES_ORDEN,
  PREGUNTAS_SECUNDARIA,
  cambioDelCurso,
  capacidad,
  capacidadesElegidas,
  capacidadesSugeridas,
  claveAreaSecundaria,
  esSecundaria,
  fraseSecundaria,
  indSec,
  sesionesHechas,
} from '../lib/estrategiaSecundaria.js'

// Mismos colores que la Ruta de Primaria.
const ENCENDIDO = {
  N: 'border-danger bg-danger text-white',
  P: 'border-accent bg-accent text-white',
  L: 'border-success bg-success text-white',
}
const VISTAS = [
  { id: 'd', icono: '🔍', etiqueta: 'Diagnóstico' },
  { id: 'c', icono: '✅', etiqueta: 'Cierre' },
  { id: 'informe', icono: '📊', etiqueta: 'Informe' },
]

/**
 * La Estrategia Nacional en Secundaria en el Cuaderno (dueño, 19-10-2026): el
 * maestro elige qué capacidad trabaja el curso, marca a cada estudiante en
 * Inicial / En proceso / Logrado al diagnóstico y al cierre, cuenta las
 * sesiones y escribe la experiencia para el reporte de diciembre. Las marcas
 * van en el mismo `refuerzo` que la Ruta de Primaria, así que se respaldan
 * solas en la cuenta. La lógica, en lib/estrategiaSecundaria.js.
 */
export default function EstrategiaSecundariaCuaderno({
  abierto,
  onCerrar,
  cursos = [],
  periodos = [],
  periodoInicial,
  refuerzo = {},
  onRefuerzo,
  area = '',
  onDescargar,
  guardadoEn = 'equipo',
}) {
  const deSecundaria = cursos.filter((c) => esSecundaria(c.level))
  const [cursoId, setCursoId] = useState(deSecundaria[0]?.id ?? '')
  const [periodoId, setPeriodoId] = useState(periodoInicial ?? periodos.at(-1)?.id ?? '')
  const [vista, setVista] = useState('d')
  const [descargando, setDescargando] = useState(false)

  const curso = deSecundaria.find((c) => c.id === cursoId) ?? deSecundaria[0]
  const periodo = periodos.find((p) => p.id === periodoId) ?? periodos[0]
  if (!curso || !periodo) return null

  const clave = claveAreaSecundaria(area)
  const exp = experienciaDe(refuerzo, curso.id, periodo.id)
  const elegidas = capacidadesElegidas(exp)
  const caps = elegidas.length ? elegidas : capacidadesSugeridas(clave).slice(0, 1)
  const sesiones = sesionesHechas(exp)
  const lugar = { cursoId: curso.id, periodoId: periodo.id }

  const ponerExp = (id, texto) => onRefuerzo(ponerExperiencia(refuerzo, { ...lugar, id, texto }))
  const alternarCapacidad = (k) => {
    const ya = caps.includes(k)
    // Una o dos por curso: más dispersa el trabajo de cuatro sesiones.
    const nuevas = ya ? caps.filter((x) => x !== k) : [...caps, k].slice(-2)
    if (!nuevas.length) return
    ponerExp(EXP_CAPACIDADES, nuevas.join(','))
  }
  const marca = (cap) => (s, momento) =>
    marcaDe(refuerzo, { ...lugar, clave: claveEstudiante(s, curso), momento, indId: indSec(cap) })
  const marcar = (s, cap, momento, valor) => {
    const actual = marca(cap)(s, momento)
    // La sugerida se guarda con la primera marca, para que el informe sepa qué
    // capacidad trabajó el curso.
    const base = elegidas.length
      ? refuerzo
      : ponerExperiencia(refuerzo, { ...lugar, id: EXP_CAPACIDADES, texto: caps.join(',') })
    onRefuerzo(
      ponerMarca(base, {
        ...lugar,
        clave: claveEstudiante(s, curso),
        momento,
        indId: indSec(cap),
        valor: actual === valor ? '' : valor,
      }),
    )
  }

  return (
    <Modal open={abierto} onClose={onCerrar} title="🎯 Estrategia Nacional (Secundaria)" size="lg">
      <div className="flex flex-wrap gap-2">
        {deSecundaria.length > 1 ? (
          <select
            value={curso.id}
            onChange={(e) => setCursoId(e.target.value)}
            className="rounded-lg border border-border bg-card px-2 py-1.5 text-sm"
            aria-label="Curso"
          >
            {deSecundaria.map((c) => (
              <option key={c.id} value={c.id}>
                {c.label}
              </option>
            ))}
          </select>
        ) : (
          <span className="py-1.5 text-sm font-semibold">{curso.label}</span>
        )}
        {periodos.length > 1 ? (
          <select
            value={periodo.id}
            onChange={(e) => setPeriodoId(e.target.value)}
            className="rounded-lg border border-border bg-card px-2 py-1.5 text-sm"
            aria-label="Trimestre"
          >
            {periodos.map((p) => (
              <option key={p.id} value={p.id}>
                {p.label}
              </option>
            ))}
          </select>
        ) : null}
      </div>

      <p className="mt-3 text-xs font-semibold text-slate-600">
        ¿Qué capacidad trabaja este curso? (una o dos)
      </p>
      <div className="mt-1.5 flex flex-wrap gap-1.5">
        {CAPACIDADES.map((c) => (
          <button
            key={c.k}
            type="button"
            aria-pressed={caps.includes(c.k)}
            onClick={() => alternarCapacidad(c.k)}
            className={`rounded-full border px-3 py-1.5 text-xs ${
              caps.includes(c.k)
                ? 'border-primary bg-primary text-white'
                : 'border-border bg-card text-slate-700'
            }`}
          >
            {c.nombre}
          </button>
        ))}
      </div>

      <div className="mt-3 flex items-center gap-2 rounded-lg bg-primary/5 px-3 py-2 text-sm">
        <span className="flex-1">
          Sesiones hechas este trimestre: <strong>{sesiones}</strong>{' '}
          <span className="text-xs text-slate-500">(el documento pide al menos 4)</span>
        </span>
        <button
          type="button"
          onClick={() => ponerExp(EXP_SESIONES, String(Math.max(0, sesiones - 1)))}
          className="h-8 w-8 rounded-full border border-border bg-card"
          aria-label="Una sesión menos"
        >
          −
        </button>
        <button
          type="button"
          onClick={() => ponerExp(EXP_SESIONES, String(Math.min(MAX_SESIONES, sesiones + 1)))}
          className="h-8 w-8 rounded-full border border-primary bg-primary text-white"
          aria-label="Una sesión más"
        >
          +
        </button>
      </div>

      <div className="sticky top-0 z-10 mt-3 grid grid-cols-3 gap-1 bg-card py-1">
        {VISTAS.map((v) => (
          <button
            key={v.id}
            type="button"
            aria-pressed={vista === v.id}
            onClick={() => setVista(v.id)}
            className={`rounded-lg px-2 py-1.5 text-xs font-semibold ${
              vista === v.id ? 'bg-primary text-white' : 'bg-primary/5 text-primary'
            }`}
          >
            {v.icono} {v.etiqueta}
          </button>
        ))}
      </div>

      {vista === 'informe' ? (
        <Informe
          curso={curso}
          caps={caps}
          marca={marca}
          exp={exp}
          onExp={ponerExp}
          guardadoEn={guardadoEn}
          descargando={descargando}
          onDescargar={async () => {
            setDescargando(true)
            try {
              await onDescargar?.({ curso, periodo })
            } finally {
              setDescargando(false)
            }
          }}
        />
      ) : (
        <Marcar curso={curso} caps={caps} momento={vista} marca={marca} onMarcar={marcar} />
      )}
    </Modal>
  )
}

function Marcar({ curso, caps, momento, marca, onMarcar }) {
  const estudiantes = curso.students ?? []
  return (
    <div className="mt-2 space-y-3">
      <p className="text-xs text-slate-500">
        {momento === 'd'
          ? 'Al empezar: una actividad corta del área y marcas dónde está cada estudiante.'
          : 'Después de las sesiones: la misma capacidad, para ver cuánto avanzaron.'}{' '}
        No suma a la nota.
      </p>
      <details className="rounded-lg border border-border px-3 py-2 text-xs text-slate-600">
        <summary className="cursor-pointer font-semibold">Qué mirar (criterios y niveles)</summary>
        {caps.map((k) => (
          <div key={k} className="mt-2">
            <p className="font-semibold">{capacidad(k)?.nombre}</p>
            {(CRITERIOS[k] ?? []).map((c) => (
              <p key={c}>• {c}</p>
            ))}
          </div>
        ))}
        {NIVELES_ORDEN.map((n) => (
          <p key={n} className="mt-1">
            <strong>{NIVELES_SEC[n].etiqueta}:</strong> {NIVELES_SEC[n].descriptor}
          </p>
        ))}
      </details>
      {!estudiantes.length ? (
        <p className="text-sm text-slate-500">Este curso todavía no tiene lista.</p>
      ) : null}
      <ul className="divide-y divide-border">
        {estudiantes.map((s, i) => (
          <li key={claveEstudiante(s, curso)} className="py-2">
            <p className="text-sm">
              <span className="text-slate-400">{i + 1}.</span> {s.name}
            </p>
            {caps.map((k) => (
              <div key={k} className="mt-1 flex items-center gap-1.5">
                {caps.length > 1 ? (
                  <span className="w-24 shrink-0 text-[11px] text-slate-500">
                    {capacidad(k)?.nombre}
                  </span>
                ) : null}
                {NIVELES_ORDEN.map((n) => {
                  const activa = marca(k)(s, momento) === n
                  return (
                    <button
                      key={n}
                      type="button"
                      aria-pressed={activa}
                      onClick={() => onMarcar(s, k, momento, n)}
                      className={`min-w-[3rem] rounded-lg border px-2 py-1 text-xs font-semibold ${
                        activa ? ENCENDIDO[n] : 'border-border bg-card text-slate-600'
                      }`}
                      title={NIVELES_SEC[n].etiqueta}
                    >
                      {NIVELES_SEC[n].corto}
                    </button>
                  )
                })}
              </div>
            ))}
          </li>
        ))}
      </ul>
      <p className="text-[11px] text-slate-500">
        I = Inicial · EP = En proceso · L = Logrado (punto 5.2 del documento).
      </p>
    </div>
  )
}

function Informe({ curso, caps, marca, exp, onExp, guardadoEn, descargando, onDescargar }) {
  return (
    <div className="mt-2 space-y-3">
      <button
        type="button"
        onClick={onDescargar}
        disabled={descargando}
        className="w-full rounded-xl bg-primary px-4 py-2.5 text-sm font-semibold text-white disabled:opacity-60"
      >
        {descargando ? 'Preparando…' : '📄 Descargar el informe del trimestre (PDF)'}
      </button>
      <p className="text-xs text-slate-500">
        Para el reporte de diciembre de la Estrategia: inicio y cierre por capacidad, sesiones,
        quién sigue necesitando apoyo y la experiencia en tus palabras.
      </p>
      <ul className="space-y-1.5">
        {caps.map((k) => {
          const r = cambioDelCurso(curso.students ?? [], marca(k))
          return (
            <li key={k} className="rounded-lg border border-border px-3 py-2 text-sm">
              <p className="font-semibold">{capacidad(k)?.nombre}</p>
              <p className="text-xs text-slate-600">{fraseSecundaria(r.inicio, r.cierre)}</p>
              {r.subieron ? (
                <p className="text-xs text-success">Subieron de nivel: {r.subieron}</p>
              ) : null}
              {r.siguen.length ? (
                <p className="text-xs text-slate-600">
                  Necesitan apoyo: {r.siguen.map((s) => s.name).join(', ')}
                </p>
              ) : null}
            </li>
          )
        })}
      </ul>
      <div className="space-y-3 rounded-xl border border-slate-200 p-3">
        <p className="text-sm font-semibold">La experiencia, en tus palabras</p>
        {PREGUNTAS_SECUNDARIA.map((q) => (
          <div key={q.id} className="space-y-1">
            <label htmlFor={`exp-${q.id}`} className="text-sm font-medium">
              {q.titulo}
            </label>
            {q.ayudas.length ? (
              <div className="flex flex-wrap gap-1.5">
                {q.ayudas.map((a) => (
                  <button
                    key={a}
                    type="button"
                    onClick={() => onExp(q.id, exp[q.id] ? `${exp[q.id]}\n${a}: ` : `${a}: `)}
                    className="rounded-full border border-dashed border-primary/50 px-2 py-0.5 text-xs text-primary"
                  >
                    {a}
                  </button>
                ))}
              </div>
            ) : null}
            <textarea
              id={`exp-${q.id}`}
              value={exp[q.id] ?? ''}
              onChange={(e) => onExp(q.id, e.target.value)}
              rows={2}
              className="w-full rounded-lg border border-slate-200 bg-card px-2 py-1.5 text-sm"
            />
          </div>
        ))}
      </div>
      <p className="text-xs text-slate-500">
        {guardadoEn === 'cuenta'
          ? '☁️ Marcas y experiencia guardadas en tu cuenta, sin nombres ni RUDE.'
          : '📱 Por ahora se guarda sólo en este equipo.'}
      </p>
    </div>
  )
}
