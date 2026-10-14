import { useCallback, useEffect, useState } from 'react'
import Modal from './ui/Modal.jsx'
import { useAuth } from '../hooks/useAuth.js'
import { claveEstudiante, codigoDeEstudiante } from '../lib/asistenciaCuaderno.js'
import { RESULTADOS, filasDeCodigos, formatoCodigo, lineaDelCodigo, resumenFamilia } from '../lib/familia.js'
import { familiasDelCurso, guardarCodigos } from '../lib/familiaQueries.js'
import {
  actividadesDeEstacion,
  areasDelCurso,
  conteo,
  dominiosDe,
  estaciones,
  indicadoresDe,
  marcaDe,
  marcarSinMarca,
  mensajeFamilia,
  moverDeEstacion,
  nivelDe,
  nivelesDe,
  ponerMarca,
  resumenDelCurso,
  tieneSecuencia,
  tituloSecuencia,
  verificacion,
} from '../lib/rutaRefuerzo.js'
import { AREAS_REFUERZO } from '../lib/rutaRefuerzoDatos.js'

// Semáforo de la estrategia. Mismos colores que la evaluación de logros.
const ENCENDIDO = {
  N: 'border-danger bg-danger text-white',
  P: 'border-accent bg-accent text-white',
  L: 'border-success bg-success text-white',
}
const SUAVE = {
  N: 'border-danger/30 bg-danger/5',
  P: 'border-accent/40 bg-accent/10',
  L: 'border-success/30 bg-success/5',
}
const TEXTO = { N: 'text-danger', P: 'text-accent', L: 'text-success' }
const BARRA = { N: 'bg-danger', P: 'bg-accent', L: 'bg-success' }
const CORTO = { N: 'NL', P: 'EP', L: 'L' }

const VISTAS = [
  { id: 'identificar', etiqueta: '1 · Identificar' },
  { id: 'estaciones', etiqueta: '2 · Estaciones' },
  { id: 'verificar', etiqueta: '3 · Verificar' },
  { id: 'resumen', etiqueta: 'Resumen' },
  { id: 'familia', etiqueta: 'Familia' },
]

/**
 * La Ruta de refuerzo (ver lib/rutaRefuerzo.js): la estrategia del Ministerio
 * para los niños que no lograron el aprendizaje esperado, con la lista del
 * curso. No suma a la nota.
 */
export default function RutaRefuerzo({
  abierto,
  onCerrar,
  cursos = [],
  periodos = [],
  periodoInicial,
  refuerzo = {},
  onRefuerzo,
  area = '',
  maestro = '',
  onDescargar,
}) {
  const conRuta = cursos.filter((c) => areasDelCurso(c, area).length)
  const [cursoId, setCursoId] = useState(conRuta[0]?.id ?? '')
  const [periodoId, setPeriodoId] = useState(periodoInicial ?? periodos.at(-1)?.id ?? '')
  const [areaElegida, setAreaElegida] = useState('')
  const [indElegido, setIndElegido] = useState('')
  const [vista, setVista] = useState('identificar')
  const [descargando, setDescargando] = useState('')
  const [copiado, setCopiado] = useState('')
  const [ninoFamilia, setNinoFamilia] = useState('')

  const curso = conRuta.find((c) => c.id === cursoId) ?? conRuta[0]
  const periodo = periodos.find((p) => p.id === periodoId) ?? periodos[0]

  if (!curso || !periodo) {
    return (
      <Modal open={abierto} onClose={onCerrar} title="🧭 Ruta de refuerzo" size="lg">
        <p className="text-sm text-slate-700">
          La estrategia de fortalecimiento del Ministerio trae indicadores para{' '}
          <strong>Inicial</strong> (1.er y 2.° año) y para <strong>Primaria</strong> de 1.° a 6.° en
          Matemática y Comunicación y Lenguajes. Ninguno de tus cursos elegidos es de esos niveles.
        </p>
      </Modal>
    )
  }

  const areas = areasDelCurso(curso, area)
  const areaClave = areas.includes(areaElegida) ? areaElegida : areas[0]
  const niveles = nivelesDe(areaClave)
  const dominios = dominiosDe(areaClave, curso.grade)
  const indicadores = indicadoresDe(areaClave, curso.grade)
  // Por defecto, el indicador que tiene secuencia del Ministerio; si no, el primero.
  const indicador =
    indicadores.find((i) => i.id === indElegido) ??
    indicadores.find((i) => tieneSecuencia(i.id)) ??
    indicadores[0]
  const base = { refuerzo, curso, periodoId: periodo.id, claveDe: claveEstudiante }

  const marcar = (clave, momento, valor) => {
    const actual = marcaDe(refuerzo, { cursoId: curso.id, periodoId: periodo.id, clave, momento, indId: indicador.id })
    onRefuerzo(
      ponerMarca(refuerzo, {
        cursoId: curso.id,
        periodoId: periodo.id,
        clave,
        momento,
        indId: indicador.id,
        valor: actual === valor ? '' : valor,
      }),
    )
  }
  const marcarRestantes = (momento) =>
    onRefuerzo(
      marcarSinMarca(refuerzo, {
        curso,
        periodoId: periodo.id,
        momento,
        indId: indicador.id,
        valor: 'L',
        claveDe: claveEstudiante,
      }),
    )
  const descargar = async (partes) => {
    setDescargando(partes.join())
    try {
      await onDescargar?.({ curso, periodo, areaClave, indicador, partes })
    } finally {
      setDescargando('')
    }
  }

  const cambiarCurso = (id) => {
    setCursoId(id)
    setIndElegido('')
    setNinoFamilia('')
  }

  return (
    <Modal open={abierto} onClose={onCerrar} title="🧭 Ruta de refuerzo" size="xl">
      <p className="text-xs text-slate-500">
        La estrategia del Ministerio para los que no lograron el aprendizaje esperado: identificar,
        trabajar por estaciones y verificar al cierre. No suma a la nota.
      </p>

      <div className="mt-3 flex flex-wrap gap-2">
        <select
          aria-label="Curso"
          value={curso.id}
          onChange={(e) => cambiarCurso(e.target.value)}
          className="rounded-lg border border-slate-300 bg-card px-3 py-2 text-sm font-semibold"
        >
          {conRuta.map((c) => (
            <option key={c.id} value={c.id}>
              {c.label}
            </option>
          ))}
        </select>
        {areas.length > 1 ? (
          <div className="flex rounded-lg border border-slate-300 p-0.5" role="group" aria-label="Área">
            {areas.map((a) => (
              <button
                key={a}
                type="button"
                aria-pressed={a === areaClave}
                onClick={() => {
                  setAreaElegida(a)
                  setIndElegido('')
                }}
                className={`rounded-md px-3 py-1.5 text-sm font-semibold ${a === areaClave ? 'bg-primary text-white' : 'text-slate-600'}`}
              >
                {AREAS_REFUERZO[a].nombre}
              </button>
            ))}
          </div>
        ) : null}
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

      <div className="mt-3 flex gap-1 overflow-x-auto rounded-xl bg-slate-100 p-1" role="tablist">
        {VISTAS.map((v) => (
          <button
            key={v.id}
            type="button"
            role="tab"
            aria-selected={vista === v.id}
            onClick={() => setVista(v.id)}
            className={`shrink-0 rounded-lg px-3 py-2 text-sm font-semibold ${vista === v.id ? 'bg-card text-primary shadow-sm' : 'text-slate-600'}`}
          >
            {v.etiqueta}
          </button>
        ))}
      </div>

      {vista !== 'resumen' ? (
        <label className="mt-3 block text-xs font-semibold text-slate-600">
          Indicador ({indicadores.length} del Anexo 2 para {curso.label})
          <select
            value={indicador.id}
            onChange={(e) => setIndElegido(e.target.value)}
            className="mt-1 w-full rounded-lg border border-slate-300 bg-card px-3 py-2 text-sm font-normal text-slate-800"
          >
            {dominios.map((d) => (
              <optgroup key={d.id} label={d.nombre}>
                {d.indicadores.map((i) => {
                  const c = conteo({ ...base, momento: 'd', indId: i.id })
                  const marcados = (curso.students?.length ?? 0) - c.sin
                  return (
                    <option key={i.id} value={i.id}>
                      {i.texto}
                      {marcados ? ` (${marcados} marcados)` : ''}
                    </option>
                  )
                })}
              </optgroup>
            ))}
          </select>
        </label>
      ) : null}

      {vista === 'identificar' ? (
        <Marcar
          titulo="Diagnóstico"
          ayuda="Toca el nivel de cada estudiante. Se guarda solo, en tu cuaderno."
          momento="d"
          curso={curso}
          niveles={niveles}
          areaClave={areaClave}
          valorDe={(clave) => marcaDe(refuerzo, { cursoId: curso.id, periodoId: periodo.id, clave, momento: 'd', indId: indicador.id })}
          conteo={conteo({ ...base, momento: 'd', indId: indicador.id })}
          onMarcar={marcar}
          onRestantes={() => marcarRestantes('d')}
          pie={
            <button
              type="button"
              onClick={() => setVista('estaciones')}
              className="rounded-lg bg-primary px-4 py-2 text-sm font-semibold text-white"
            >
              Armar las estaciones
            </button>
          }
        />
      ) : null}

      {vista === 'estaciones' ? (
        <Estaciones
          refuerzo={refuerzo}
          curso={curso}
          periodo={periodo}
          areaClave={areaClave}
          indicador={indicador}
          niveles={niveles}
          onRefuerzo={onRefuerzo}
          onDescargar={() => descargar(['hoja'])}
          descargando={descargando === 'hoja'}
          onIdentificar={() => setVista('identificar')}
        />
      ) : null}

      {vista === 'verificar' ? (
        <Verificar
          refuerzo={refuerzo}
          curso={curso}
          periodo={periodo}
          areaClave={areaClave}
          indicador={indicador}
          niveles={niveles}
          onMarcar={marcar}
          onRestantes={() => marcarRestantes('c')}
          onFamilia={() => setVista('familia')}
        />
      ) : null}

      {vista === 'resumen' ? (
        <Resumen
          {...resumenDelCurso({ ...base, areaClave })}
          niveles={niveles}
          areaClave={areaClave}
          total={curso.students?.length ?? 0}
          onElegir={(id) => {
            setIndElegido(id)
            setVista('estaciones')
          }}
        />
      ) : null}

      {vista === 'familia' ? (
        <Familia
          curso={curso}
          periodo={periodo}
          refuerzo={refuerzo}
          areaClave={areaClave}
          indicador={indicador}
          niveles={niveles}
          maestro={maestro}
          elegido={ninoFamilia}
          onElegir={setNinoFamilia}
          copiado={copiado}
          onCopiado={setCopiado}
          onDescargar={() => descargar(['familia'])}
          descargando={descargando === 'familia'}
        />
      ) : null}
    </Modal>
  )
}

function Cuenta({ conteo: c, niveles, areaClave, total }) {
  return (
    <div className={`grid gap-2 ${niveles.length === 2 ? 'grid-cols-2' : 'grid-cols-3'}`}>
      {niveles.map((n) => (
        <div key={n} className={`rounded-xl border px-3 py-2 ${SUAVE[n]}`}>
          <p className={`text-xl font-extrabold tabular-nums ${TEXTO[n]}`}>{c[n]}</p>
          <p className={`text-xs font-semibold ${TEXTO[n]}`}>{nivelDe(areaClave, n).etiqueta}</p>
        </div>
      ))}
      {c.sin && c.sin < total ? (
        <p className="col-span-full text-xs text-slate-500">Faltan {c.sin} por marcar.</p>
      ) : null}
    </div>
  )
}

function Marcar({ titulo, ayuda, momento, curso, niveles, areaClave, valorDe, conteo: c, onMarcar, onRestantes, pie }) {
  const total = curso.students?.length ?? 0
  return (
    <div className="mt-3 space-y-3">
      <div className="flex flex-wrap items-baseline justify-between gap-2">
        <p className="text-sm font-bold text-slate-800">{titulo}</p>
        <p className="text-xs text-slate-500">{ayuda}</p>
      </div>
      <Cuenta conteo={c} niveles={niveles} areaClave={areaClave} total={total} />
      {c.sin && c.sin < total ? (
        <button type="button" onClick={onRestantes} className="text-xs font-semibold text-primary underline">
          Los {c.sin} que faltan, como Logrado
        </button>
      ) : null}
      <ul className="max-h-[45vh] divide-y divide-border overflow-y-auto rounded-xl border border-border">
        {(curso.students ?? []).map((s, i) => {
          const clave = claveEstudiante(s, curso)
          const v = valorDe(clave)
          return (
            <li key={clave} className="flex items-center gap-2 px-3 py-2">
              <span className="w-6 shrink-0 text-xs tabular-nums text-slate-400">{i + 1}</span>
              <span className="min-w-0 flex-1 break-words text-sm font-medium leading-tight text-slate-800">{s.name}</span>
              <div className="flex shrink-0 gap-1" role="group" aria-label={`Nivel de ${s.name}`}>
                {niveles.map((n) => (
                  <button
                    key={n}
                    type="button"
                    aria-pressed={v === n}
                    aria-label={`${s.name}: ${nivelDe(areaClave, n).etiqueta}`}
                    onClick={() => onMarcar(clave, momento, n)}
                    className={`h-9 min-w-[2.6rem] rounded-full border px-2 text-xs font-bold sm:min-w-[6rem] ${v === n ? ENCENDIDO[n] : 'border-border bg-card text-slate-400'}`}
                  >
                    <span className="sm:hidden">{CORTO[n]}</span>
                    <span className="hidden sm:inline">{nivelDe(areaClave, n).etiqueta}</span>
                  </button>
                ))}
              </div>
            </li>
          )
        })}
      </ul>
      {pie ? <div className="flex justify-end">{pie}</div> : null}
    </div>
  )
}

function Estaciones({ refuerzo, curso, periodo, areaClave, indicador, niveles, onRefuerzo, onDescargar, descargando, onIdentificar }) {
  const { grupos, sinMarca } = estaciones({
    refuerzo,
    curso,
    periodoId: periodo.id,
    indId: indicador.id,
    areaClave,
    claveDe: claveEstudiante,
  })
  const marcados = niveles.reduce((s, n) => s + grupos[n].length, 0)
  const sec = tituloSecuencia(indicador.id)
  if (!marcados) {
    return (
      <div className="mt-4 rounded-xl bg-accent-soft px-4 py-3 text-sm text-slate-700">
        Primero marca a tus estudiantes en este indicador: con eso se arman los grupos solos.{' '}
        <button type="button" onClick={onIdentificar} className="font-semibold text-primary underline">
          Ir a identificar
        </button>
      </div>
    )
  }
  const mover = (clave, a) =>
    onRefuerzo(moverDeEstacion(refuerzo, { cursoId: curso.id, periodoId: periodo.id, clave, indId: indicador.id, a }))
  return (
    <div className="mt-3 space-y-3">
      <p className="text-xs text-slate-500">
        {sec ? (
          <>
            Este indicador tiene <strong>secuencia del Ministerio</strong> ({sec}): cada grupo con su objetivo y sus
            pasos.
          </>
        ) : (
          <>Cada grupo con el enfoque de la estrategia y las sugerencias del Anexo 3 para el grado.</>
        )}{' '}
        Mueve a un niño con las flechas si tú lo ves distinto.
      </p>
      <div className={`grid gap-3 ${niveles.length === 2 ? 'md:grid-cols-2' : 'md:grid-cols-3'}`}>
        {niveles.map((n, i) => {
          const nv = nivelDe(areaClave, n)
          const act = actividadesDeEstacion({ areaClave, grado: curso.grade, indId: indicador.id, nivel: n })
          return (
            <section key={n} className={`flex min-w-0 flex-col gap-2 rounded-2xl border p-3 ${SUAVE[n]}`}>
              <h3 className={`flex items-baseline justify-between gap-2 text-sm font-bold ${TEXTO[n]}`}>
                <span>
                  Estación {i + 1} · {nv.grupo}
                </span>
                <span className="tabular-nums">{grupos[n].length}</span>
              </h3>
              <p className="-mt-1 text-xs text-slate-600">{nv.etiqueta}</p>
              <ul className="space-y-1">
                {grupos[n].map((x) => (
                  <li
                    key={x.clave}
                    className={`flex items-center gap-1 rounded-lg bg-card px-2 py-1.5 text-sm ${x.movido ? 'ring-2 ring-primary/50' : ''}`}
                  >
                    <span className="min-w-0 flex-1 break-words font-medium leading-tight">{x.estudiante.name}</span>
                    {i > 0 ? (
                      <button
                        type="button"
                        onClick={() => mover(x.clave, niveles[i - 1])}
                        aria-label={`Mover a ${x.estudiante.name} a ${nivelDe(areaClave, niveles[i - 1]).grupo}`}
                        className="h-7 w-7 rounded-md bg-slate-100 text-xs font-bold text-slate-600"
                      >
                        ←
                      </button>
                    ) : null}
                    {i < niveles.length - 1 ? (
                      <button
                        type="button"
                        onClick={() => mover(x.clave, niveles[i + 1])}
                        aria-label={`Mover a ${x.estudiante.name} a ${nivelDe(areaClave, niveles[i + 1]).grupo}`}
                        className="h-7 w-7 rounded-md bg-slate-100 text-xs font-bold text-slate-600"
                      >
                        →
                      </button>
                    ) : null}
                  </li>
                ))}
              </ul>
              <div className="mt-1 rounded-lg bg-card/70 p-2 text-xs leading-relaxed text-slate-700">
                {act.objetivo ? (
                  <p>
                    <strong>{act.oficial ? 'Objetivo' : 'Enfoque'}:</strong> {act.objetivo}
                  </p>
                ) : null}
                <p className="mt-1 font-semibold">{act.oficial ? 'Secuencia:' : 'Sugerencias del Anexo 3:'}</p>
                <ol className="ml-4 list-decimal">
                  {act.pasos.map((p) => (
                    <li key={p}>{p}</li>
                  ))}
                </ol>
              </div>
            </section>
          )
        })}
      </div>
      {sinMarca.length ? (
        <p className="text-xs text-slate-500">
          Sin marcar todavía ({sinMarca.length}): {sinMarca.map((x) => x.estudiante.name).join(', ')}.
        </p>
      ) : null}
      <div className="flex justify-end">
        <button
          type="button"
          disabled={descargando}
          onClick={onDescargar}
          className="rounded-lg bg-primary px-4 py-2 text-sm font-semibold text-white disabled:opacity-50"
        >
          {descargando ? 'Preparando…' : 'Descargar la hoja de estaciones y la planilla (PDF)'}
        </button>
      </div>
    </div>
  )
}

function Barra({ c, rotulo, niveles, total }) {
  return (
    <div className="flex items-center gap-2 text-xs">
      <span className="w-20 shrink-0 text-slate-500">{rotulo}</span>
      <div className="flex h-3 flex-1 overflow-hidden rounded-full bg-slate-100">
        {niveles.map((n) => (
          <i key={n} className={BARRA[n]} style={{ width: `${total ? (c[n] / total) * 100 : 0}%` }} />
        ))}
      </div>
    </div>
  )
}

function Verificar({ refuerzo, curso, periodo, areaClave, indicador, niveles, onMarcar, onRestantes, onFamilia }) {
  const v = verificacion({ refuerzo, curso, periodoId: periodo.id, indId: indicador.id, claveDe: claveEstudiante })
  const total = curso.students?.length ?? 0
  const conCierre = total - v.sinCierre
  const cd = conteo({ refuerzo, curso, periodoId: periodo.id, momento: 'd', indId: indicador.id, claveDe: claveEstudiante })
  const cc = conteo({ refuerzo, curso, periodoId: periodo.id, momento: 'c', indId: indicador.id, claveDe: claveEstudiante })
  const antesDe = Object.fromEntries(v.filas.map((f) => [f.clave, f.antes]))
  return (
    <div className="mt-3 grid gap-4 md:grid-cols-[minmax(0,1fr)_minmax(0,1.3fr)]">
      <div className="space-y-3">
        <p className="text-sm font-bold text-slate-800">Al cierre del trimestre</p>
        {conCierre ? (
          <>
            <div className="flex flex-wrap gap-4">
              <div>
                <p className="text-3xl font-extrabold tabular-nums text-success">{v.subieron}</p>
                <p className="text-xs font-semibold text-slate-600">subieron de nivel</p>
              </div>
              <div>
                <p className="text-3xl font-extrabold tabular-nums text-slate-800">
                  {cd.L} → {cc.L}
                </p>
                <p className="text-xs font-semibold text-slate-600">en Logrado</p>
              </div>
            </div>
            <div className="space-y-1.5">
              <Barra c={cd} rotulo="Diagnóstico" niveles={niveles} total={total} />
              <Barra c={cc} rotulo="Cierre" niveles={niveles} total={total} />
            </div>
            {v.siguen.length ? (
              <div className="rounded-xl border border-danger/30 bg-danger/5 p-3 text-xs text-slate-700">
                <p className="font-semibold text-danger">
                  {v.siguen.length === 1 ? '1 estudiante sigue' : `${v.siguen.length} estudiantes siguen`} sin avanzar
                </p>
                <p className="mt-1">{v.siguen.map((s) => s.name).join(', ')}.</p>
                <p className="mt-1">
                  Apoyo inmediato el próximo trimestre y{' '}
                  <button type="button" onClick={onFamilia} className="font-semibold text-primary underline">
                    aviso a su familia
                  </button>
                  .
                </p>
              </div>
            ) : (
              <p className="rounded-xl bg-success/10 p-3 text-xs font-semibold text-success">
                Todos los que ya tienen marca de cierre avanzaron o están en Logrado.
              </p>
            )}
          </>
        ) : (
          <p className="rounded-xl bg-accent-soft p-3 text-xs text-slate-700">
            Al final del trimestre vuelve a marcar a cada estudiante en este mismo indicador. Aquí verás quién
            subió de nivel y quién necesita apoyo inmediato.
          </p>
        )}
      </div>
      <Marcar
        titulo="Marca de cierre"
        ayuda="La primera marca (diagnóstico) sale en gris al lado del nombre."
        momento="c"
        curso={{
          ...curso,
          students: (curso.students ?? []).map((s) => {
            const a = antesDe[claveEstudiante(s, curso)]
            return a ? { ...s, name: `${s.name} (antes ${CORTO[a]})` } : s
          }),
        }}
        niveles={niveles}
        areaClave={areaClave}
        valorDe={(clave) => v.filas.find((f) => f.clave === clave)?.despues ?? ''}
        conteo={cc}
        onMarcar={(clave, momento, n) => onMarcar(clave, momento, n)}
        onRestantes={onRestantes}
      />
    </div>
  )
}

function Resumen({ filas, prioridad, marcados, niveles, areaClave, total, onElegir }) {
  const bajo = niveles[0]
  return (
    <div className="mt-3 space-y-3">
      {marcados ? (
        prioridad ? (
          <div className="rounded-xl border border-danger/30 bg-danger/5 p-3 text-sm text-slate-700">
            <p className="font-semibold text-danger">Empieza por aquí</p>
            <p className="mt-1">
              {prioridad.indicador.texto} <strong>{prioridad.conteo[bajo]}</strong> de {total} en{' '}
              {nivelDe(areaClave, bajo).etiqueta}.
            </p>
            <button
              type="button"
              onClick={() => onElegir(prioridad.indicador.id)}
              className="mt-2 rounded-lg bg-primary px-3 py-1.5 text-xs font-semibold text-white"
            >
              Ver sus estaciones
            </button>
          </div>
        ) : null
      ) : (
        <p className="rounded-xl bg-accent-soft p-3 text-sm text-slate-700">
          Todavía no marcaste ningún indicador en este curso. El resumen aparece cuando haces el diagnóstico.
        </p>
      )}
      <div className="flex flex-wrap gap-3 text-xs text-slate-600">
        {niveles.map((n) => (
          <span key={n} className="inline-flex items-center gap-1.5">
            <i className={`h-2.5 w-2.5 rounded-full ${BARRA[n]}`} /> {nivelDe(areaClave, n).etiqueta}
          </span>
        ))}
      </div>
      <ul className="space-y-1">
        {filas.flatMap((f, i) => {
          const cab =
            f.indicador.dominio !== filas[i - 1]?.indicador.dominio ? (
              <li key={`d-${f.indicador.dominioId}`} className="pt-2 text-xs font-bold uppercase tracking-wide text-slate-400">
                {f.indicador.dominio}
              </li>
            ) : null
          return [
            cab,
            <li key={f.indicador.id}>
              <button
                type="button"
                onClick={() => onElegir(f.indicador.id)}
                className="grid w-full gap-1 rounded-lg px-2 py-1.5 text-left text-sm hover:bg-slate-50 md:grid-cols-[minmax(0,1fr)_14rem] md:items-center md:gap-3"
              >
                <span className="min-w-0">{f.indicador.texto}</span>
                <span className="flex items-center gap-2">
                  <span className="flex h-2.5 flex-1 overflow-hidden rounded-full bg-slate-100">
                    {niveles.map((n) => (
                      <i key={n} className={BARRA[n]} style={{ width: `${total ? (f.conteo[n] / total) * 100 : 0}%` }} />
                    ))}
                  </span>
                  <span className="w-16 text-right text-xs tabular-nums text-slate-500">
                    {f.conteo.sin === total ? 'sin marcar' : `${f.conteo[bajo]} de ${total}`}
                  </span>
                </span>
              </button>
            </li>,
          ]
        })}
      </ul>
    </div>
  )
}

function Familia({ curso, periodo, refuerzo, areaClave, indicador, niveles, maestro, elegido, onElegir, copiado, onCopiado, onDescargar, descargando }) {
  const estudiantes = curso.students ?? []
  const nivelDeEst = (s) =>
    marcaDe(refuerzo, {
      cursoId: curso.id,
      periodoId: periodo.id,
      clave: claveEstudiante(s, curso),
      momento: 'd',
      indId: indicador.id,
    })
  const esp = useEspacioFamilia({ curso, areaClave, indicador, nivelDeEst, maestro })
  // Por defecto, el primero del grupo de apoyo: es a quien más le sirve.
  const porDefecto = estudiantes.find((s) => nivelDeEst(s) === niveles[0]) ?? estudiantes[0]
  const est = estudiantes.find((s) => claveEstudiante(s, curso) === elegido) ?? porDefecto
  if (!est) return null
  const nivel = nivelDeEst(est) || niveles[0]
  const codigoEst = esp.codigoDe(est)
  const texto =
    mensajeFamilia({
      nombre: est.name,
      areaClave,
      indicador,
      nivel,
      maestro: maestro ? `Prof. ${maestro}` : '',
    }) + (codigoEst ? `\n\n${lineaDelCodigo(codigoEst, window.location.origin)}` : '')
  const copiar = async () => {
    try {
      await navigator.clipboard.writeText(texto)
      onCopiado('Copiado. Pégalo en el chat de la familia.')
    } catch {
      onCopiado('No se pudo copiar: mantén presionado el texto para copiarlo.')
    }
  }
  return (
    <>
    <div className="mt-3 grid gap-4 md:grid-cols-2">
      <div className="space-y-2">
        <label className="block text-xs font-semibold text-slate-600">
          Estudiante
          <select
            value={claveEstudiante(est, curso)}
            onChange={(e) => {
              onElegir(e.target.value)
              onCopiado('')
            }}
            className="mt-1 w-full rounded-lg border border-slate-300 bg-card px-3 py-2 text-sm font-normal"
          >
            {estudiantes.map((s) => {
              const n = nivelDeEst(s)
              return (
                <option key={claveEstudiante(s, curso)} value={claveEstudiante(s, curso)}>
                  {s.name}
                  {n ? ` · ${nivelDe(areaClave, n).etiqueta}` : ''}
                </option>
              )
            })}
          </select>
        </label>
        <p className="text-xs text-slate-500">
          Sin notas ni comparaciones con otros: qué está practicando y 10 minutos para la casa. A los que ya lo
          lograron les llega un reto, no un aviso.
        </p>
      </div>
      <div className="space-y-2 rounded-2xl bg-success/10 p-3">
        <p className="whitespace-pre-wrap rounded-xl bg-card p-3 text-sm leading-relaxed text-slate-800">{texto}</p>
        <div className="flex flex-wrap items-center gap-2">
          <button type="button" onClick={copiar} className="rounded-lg bg-success px-3 py-2 text-sm font-semibold text-white">
            Copiar mensaje
          </button>
          <a
            href={`https://wa.me/?text=${encodeURIComponent(texto)}`}
            target="_blank"
            rel="noreferrer"
            className="rounded-lg border border-success/50 px-3 py-2 text-sm font-semibold text-success"
          >
            Abrir WhatsApp
          </a>
          <button
            type="button"
            disabled={descargando}
            onClick={onDescargar}
            className="rounded-lg border border-border px-3 py-2 text-sm font-semibold text-slate-700 disabled:opacity-50"
          >
            {descargando ? 'Preparando…' : 'Tiras para imprimir (todo el curso)'}
          </button>
        </div>
        {copiado ? <p className="text-xs text-slate-600">{copiado}</p> : null}
      </div>
    </div>
    <EspacioFamilia esp={esp} curso={curso} indicador={indicador} areaClave={areaClave} nivelDeEst={nivelDeEst} />
    </>
  )
}

/**
 * Los códigos del Espacio familia para un curso (ver lib/familia.js): uno por
 * estudiante, con el indicador que el maestro está trabajando. Mientras la
 * migración no esté aplicada, la sección lo dice y no estorba.
 */
function useEspacioFamilia({ curso, areaClave, indicador, nivelDeEst, maestro }) {
  const { identidad } = useAuth()
  const [datos, setDatos] = useState(null)
  const [estado, setEstado] = useState('cargando')
  const [hashes, setHashes] = useState(() => new Map())
  const [guardando, setGuardando] = useState(false)
  const [error, setError] = useState('')

  const cargar = useCallback(async () => {
    try {
      setDatos(await familiasDelCurso(curso.id))
      setEstado('ok')
    } catch (err) {
      setEstado(err.sinActivar ? 'sinActivar' : 'error')
    }
  }, [curso.id])

  useEffect(() => {
    let vivo = true
    // Fuera del cuerpo del efecto: lo que cambia el estado llega con la red.
    Promise.resolve().then(cargar)
    // La clave del estudiante lleva su RUDE: a la base va sólo su resumen,
    // el mismo que ya va en el QR de la credencial.
    Promise.all((curso.students ?? []).map(async (s) => [s, await codigoDeEstudiante(s, curso)])).then(
      (pares) => vivo && setHashes(new Map(pares)),
    )
    return () => {
      vivo = false
    }
  }, [curso, cargar])

  const porHash = new Map((datos?.codigos ?? []).map((c) => [c.clave, c]))
  const filaDe = (s) => porHash.get(hashes.get(s))

  const crear = async () => {
    setGuardando(true)
    setError('')
    try {
      const filas = filasDeCodigos({
        curso,
        estudiantes: (curso.students ?? []).filter((s) => hashes.has(s)),
        claves: hashes,
        areaClave,
        indicador,
        nivelDe: nivelDeEst,
        existentes: datos?.codigos ?? [],
        docenteNombre: maestro,
        unidadEducativa: identidad?.unidad_educativa ?? '',
      })
      await guardarCodigos(filas)
      await cargar()
    } catch (err) {
      setError(err.sinActivar ? 'El Espacio familia todavía no está activado.' : 'No se pudieron guardar los códigos. Revisa tu conexión.')
    } finally {
      setGuardando(false)
    }
  }

  return { datos, estado, guardando, error, crear, filaDe, codigoDe: (s) => filaDe(s)?.codigo ?? '' }
}

function EspacioFamilia({ esp, curso, indicador, nivelDeEst }) {
  const { datos, estado, guardando, error, crear, filaDe } = esp
  if (estado === 'cargando') return null
  const caja = 'mt-4 rounded-2xl border border-border p-4'
  if (estado !== 'ok') {
    return (
      <div className={caja}>
        <p className="text-sm font-bold text-slate-800">🏡 Espacio familia</p>
        <p className="mt-1 text-xs text-slate-500">
          {estado === 'sinActivar'
            ? 'Pronto: cada familia podrá entrar con un código de su hijo y practicar en casa. Todavía no está activado.'
            : 'No se pudo cargar. Revisa tu conexión.'}
        </p>
      </div>
    )
  }
  const estudiantes = curso.students ?? []
  const hay = datos.codigos.length > 0
  // Lo que ven las familias quedó atrás: otro indicador, marcas cambiadas o
  // estudiantes nuevos en la lista.
  const desactualizado =
    hay &&
    estudiantes.some((s) => {
      const f = filaDe(s)
      return !f || f.ind_id !== indicador.id || (f.nivel ?? '') !== (nivelDeEst(s) || '')
    })
  const vinculadas = new Set(datos.vinculos.map((v) => v.codigo)).size
  return (
    <div className={caja}>
      <div className="flex flex-wrap items-start justify-between gap-2">
        <div className="min-w-0">
          <p className="text-sm font-bold text-slate-800">🏡 Espacio familia</p>
          <p className="mt-0.5 text-xs text-slate-500">
            Cada familia entra a pdcfaster.com/familia con el código de su hijo y recibe una actividad corta para la casa.
            {hay ? ` ${vinculadas} de ${datos.codigos.length} familias vinculadas.` : ''}
          </p>
        </div>
        <button
          type="button"
          disabled={guardando}
          onClick={crear}
          className="shrink-0 rounded-lg bg-primary px-3 py-2 text-sm font-semibold text-white disabled:opacity-50"
        >
          {guardando ? 'Guardando…' : hay ? 'Actualizar para las familias' : 'Crear códigos del curso'}
        </button>
      </div>
      {desactualizado ? (
        <p className="mt-2 rounded-lg bg-accent/10 px-3 py-2 text-xs text-slate-700">
          Las familias todavía ven lo de antes. Toca «Actualizar» para mandarles este indicador y las marcas de hoy.
        </p>
      ) : null}
      {error ? <p className="mt-2 text-xs text-danger">{error}</p> : null}
      {hay ? (
        <div className="mt-3 overflow-x-auto">
          <table className="w-full min-w-[520px] text-left text-sm">
            <thead>
              <tr className="text-[11px] uppercase tracking-wider text-slate-400">
                <th className="py-1.5 pr-2 font-semibold">Estudiante</th>
                <th className="py-1.5 pr-2 font-semibold">Código</th>
                <th className="py-1.5 pr-2 font-semibold">Familia</th>
                <th className="py-1.5 pr-2 font-semibold">Últimas veces</th>
                <th className="py-1.5 font-semibold">Nota</th>
              </tr>
            </thead>
            <tbody>
              {estudiantes.map((s) => {
                const fila = filaDe(s)
                if (!fila) return null
                const r = resumenFamilia({ codigo: fila.codigo, vinculos: datos.vinculos, registros: datos.registros })
                return (
                  <tr key={fila.codigo} className="border-t border-border">
                    <td className="py-2 pr-2 font-semibold text-slate-800">{s.name}</td>
                    <td className="py-2 pr-2 font-mono text-xs font-bold tracking-wider">{formatoCodigo(fila.codigo)}</td>
                    <td className="py-2 pr-2">
                      <span className={`rounded-full px-2 py-0.5 text-[11px] font-bold ${r.vinculada ? 'bg-success/15 text-success' : 'bg-slate-100 text-slate-500'}`}>
                        {r.vinculada ? 'Vinculada' : 'Sin vincular'}
                      </span>
                    </td>
                    <td className="py-2 pr-2" title={r.ultimos.map((u) => RESULTADOS[u.resultado]?.texto).join(', ')}>
                      {r.ultimos.length ? r.ultimos.map((u) => RESULTADOS[u.resultado]?.icono).join(' ') : <span className="text-slate-300">—</span>}
                    </td>
                    <td className="py-2 text-xs italic text-slate-600">{r.nota ? `«${r.nota}»` : ''}</td>
                  </tr>
                )
              })}
            </tbody>
          </table>
        </div>
      ) : null}
    </div>
  )
}
