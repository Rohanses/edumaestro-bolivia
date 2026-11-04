import { useCallback, useEffect, useState } from 'react'
import Modal from './ui/Modal.jsx'
import { useAuth } from '../hooks/useAuth.js'
import { claveEstudiante, codigoDeEstudiante } from '../lib/asistenciaCuaderno.js'
import {
  RESULTADOS,
  filasDeCodigos,
  formatoCodigo,
  lineaDelCodigo,
  resumenFamilia,
} from '../lib/familia.js'
import { familiasDelCurso, guardarCodigos } from '../lib/familiaQueries.js'
import {
  PREGUNTAS_EXPERIENCIA,
  experienciaDe,
  fraseDelCambio,
  ponerExperiencia,
} from '../lib/estrategiaRespaldo.js'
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
const TEXTO = { N: 'text-danger', P: 'text-accent-strong', L: 'text-success' }
const BARRA = { N: 'bg-danger', P: 'bg-accent', L: 'bg-success' }
const CORTO = { N: 'NL', P: 'EP', L: 'L' }

// Los cinco pasos caben a lo ancho de un celular: antes eran pestañas con
// desplazamiento lateral y «Familia» quedaba fuera de la pantalla, sin pista de
// que existía.
const VISTAS = [
  { id: 'identificar', icono: '🔍', etiqueta: 'Identificar' },
  { id: 'estaciones', icono: '👥', etiqueta: 'Estaciones' },
  { id: 'verificar', icono: '✅', etiqueta: 'Verificar' },
  { id: 'resumen', icono: '📊', etiqueta: 'Resumen' },
  { id: 'familia', icono: '🏡', etiqueta: 'Familia' },
]
// En el botón del área: «Comunicación y Lenguajes» partía el botón en dos líneas.
const AREA_CORTA = { mat: 'Matemática', cyl: 'Lenguaje', ini: 'Inicial' }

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
  guardadoEn = 'equipo',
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
          La estrategia de fortalecimiento del Ministerio trae los aprendizajes fundamentales de{' '}
          <strong>Inicial</strong> (1.er y 2.° año) y de <strong>Primaria</strong> de 1.° a 6.° en
          Matemática y Comunicación y Lenguajes. Ninguno de tus cursos elegidos es de esos niveles.
          En las demás áreas puedes anotar en cada semana de tu PDC el tema que necesitan reforzar
          (RM 0001/2026, Art. 50).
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
    const actual = marcaDe(refuerzo, {
      cursoId: curso.id,
      periodoId: periodo.id,
      clave,
      momento,
      indId: indicador.id,
    })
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
        Identifica, trabaja por estaciones y verifica al cierre. No suma a la nota.
      </p>

      <div className="mt-3 grid grid-cols-2 gap-2 sm:flex sm:flex-wrap">
        <select
          aria-label="Curso"
          value={curso.id}
          onChange={(e) => cambiarCurso(e.target.value)}
          className="min-w-0 rounded-lg border border-slate-300 bg-card px-3 py-2 text-sm font-semibold"
        >
          {conRuta.map((c) => (
            <option key={c.id} value={c.id}>
              {c.label}
            </option>
          ))}
        </select>
        {areas.length > 1 ? (
          <div
            className="order-last col-span-2 flex rounded-lg border border-slate-300 p-0.5 sm:order-none"
            role="group"
            aria-label="Área"
          >
            {areas.map((a) => (
              <button
                key={a}
                type="button"
                aria-pressed={a === areaClave}
                onClick={() => {
                  setAreaElegida(a)
                  setIndElegido('')
                }}
                title={AREAS_REFUERZO[a].nombre}
                className={`flex-1 rounded-md px-3 py-1.5 text-sm font-semibold ${a === areaClave ? 'bg-primary text-white' : 'text-slate-600'}`}
              >
                {AREA_CORTA[a] ?? AREAS_REFUERZO[a].nombre}
              </button>
            ))}
          </div>
        ) : null}
        <select
          aria-label="Trimestre"
          value={periodo.id}
          onChange={(e) => setPeriodoId(e.target.value)}
          className="min-w-0 rounded-lg border border-slate-300 bg-card px-3 py-2 text-sm"
        >
          {periodos.map((p) => (
            <option key={p.id} value={p.id}>
              {p.label}
            </option>
          ))}
        </select>
      </div>

      {/* Pegada arriba al desplazarse: en una lista de 35 estudiantes el maestro
          no tiene que volver al principio para cambiar de paso. */}
      <div className="sticky top-0 z-10 -mx-1 mt-3 bg-[var(--glass-bg)] px-1 pb-1 pt-0.5">
        <div className="grid grid-cols-5 gap-1 rounded-xl bg-slate-100 p-1" role="tablist">
          {VISTAS.map((v) => (
            <button
              key={v.id}
              type="button"
              role="tab"
              aria-selected={vista === v.id}
              onClick={() => setVista(v.id)}
              className={`flex min-w-0 flex-col items-center gap-0.5 rounded-lg px-0 py-1.5 text-[10.5px] font-semibold leading-tight tracking-tight sm:flex-row sm:tracking-normal sm:justify-center sm:gap-1.5 sm:text-sm ${vista === v.id ? 'bg-card text-primary shadow-sm' : 'text-slate-600'}`}
            >
              <span aria-hidden="true" className="text-base leading-none sm:text-sm">
                {v.icono}
              </span>
              <span className="max-w-full truncate">{v.etiqueta}</span>
            </button>
          ))}
        </div>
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
      {/* Lo que se fortalece es el CONTENIDO del Anexo 1; el indicador sólo lo
          verifica. Sin esto, la ruta parecía un apoyo genérico y no un tema. */}
      {vista !== 'resumen' && indicador.fundamental ? (
        <p className="mt-2 rounded-lg bg-primary/5 px-3 py-2 text-xs text-slate-700">
          <span className="font-semibold">Aprendizaje fundamental de {curso.label} (Anexo 1):</span>{' '}
          {indicador.fundamental}
        </p>
      ) : null}

      {vista === 'identificar' ? (
        <Marcar
          titulo="Diagnóstico"
          ayuda="Toca el nivel de cada estudiante. Se guarda solo, en tu cuaderno."
          momento="d"
          curso={curso}
          niveles={niveles}
          areaClave={areaClave}
          valorDe={(clave) =>
            marcaDe(refuerzo, {
              cursoId: curso.id,
              periodoId: periodo.id,
              clave,
              momento: 'd',
              indId: indicador.id,
            })
          }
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
          onInforme={() => descargar(['informe'])}
          descargandoInforme={descargando === 'informe'}
          experiencia={experienciaDe(refuerzo, curso.id, periodo.id)}
          onExperiencia={(id, texto) =>
            onRefuerzo(
              ponerExperiencia(refuerzo, { cursoId: curso.id, periodoId: periodo.id, id, texto }),
            )
          }
          guardadoEn={guardadoEn}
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

function Marcar({
  titulo,
  ayuda,
  momento,
  curso,
  niveles,
  areaClave,
  valorDe,
  conteo: c,
  onMarcar,
  onRestantes,
  pie,
}) {
  const total = curso.students?.length ?? 0
  return (
    <div className="mt-3 space-y-3">
      <div className="flex flex-wrap items-baseline justify-between gap-2">
        <p className="text-sm font-bold text-slate-800">{titulo}</p>
        <p className="text-xs text-slate-500">{ayuda}</p>
      </div>
      <Cuenta conteo={c} niveles={niveles} areaClave={areaClave} total={total} />
      {c.sin && c.sin < total ? (
        <button
          type="button"
          onClick={onRestantes}
          className="text-xs font-semibold text-primary underline"
        >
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
              <span className="min-w-0 flex-1 break-words text-sm font-medium leading-tight text-slate-800">
                {s.name}
              </span>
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

function Estaciones({
  refuerzo,
  curso,
  periodo,
  areaClave,
  indicador,
  niveles,
  onRefuerzo,
  onDescargar,
  descargando,
  onIdentificar,
}) {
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
        <button
          type="button"
          onClick={onIdentificar}
          className="font-semibold text-primary underline"
        >
          Ir a identificar
        </button>
      </div>
    )
  }
  const mover = (clave, a) =>
    onRefuerzo(
      moverDeEstacion(refuerzo, {
        cursoId: curso.id,
        periodoId: periodo.id,
        clave,
        indId: indicador.id,
        a,
      }),
    )
  return (
    <div className="mt-3 space-y-3">
      <p className="text-xs text-slate-500">
        {sec ? (
          <>
            Este indicador tiene <strong>secuencia del Ministerio</strong> ({sec}): cada grupo con
            su objetivo y sus pasos.
          </>
        ) : (
          <>
            Cada grupo con el enfoque de la estrategia y las sugerencias del Anexo 3 para el grado.
          </>
        )}{' '}
        Mueve a un niño con las flechas si tú lo ves distinto.
      </p>
      <div className={`grid gap-3 ${niveles.length === 2 ? 'md:grid-cols-2' : 'md:grid-cols-3'}`}>
        {niveles.map((n, i) => {
          const nv = nivelDe(areaClave, n)
          const act = actividadesDeEstacion({
            areaClave,
            grado: curso.grade,
            indId: indicador.id,
            nivel: n,
          })
          return (
            <section
              key={n}
              className={`flex min-w-0 flex-col gap-2 rounded-2xl border p-3 ${SUAVE[n]}`}
            >
              <h3
                className={`flex items-baseline justify-between gap-2 text-sm font-bold ${TEXTO[n]}`}
              >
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
                    <span className="min-w-0 flex-1 break-words font-medium leading-tight">
                      {x.estudiante.name}
                    </span>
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
                <p className="mt-1 font-semibold">
                  {act.oficial ? 'Secuencia:' : 'Sugerencias del Anexo 3:'}
                </p>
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
          Sin marcar todavía ({sinMarca.length}):{' '}
          {sinMarca.map((x) => x.estudiante.name).join(', ')}.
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
          <i
            key={n}
            className={BARRA[n]}
            style={{ width: `${total ? (c[n] / total) * 100 : 0}%` }}
          />
        ))}
      </div>
    </div>
  )
}

function Verificar({
  refuerzo,
  curso,
  periodo,
  areaClave,
  indicador,
  niveles,
  onMarcar,
  onRestantes,
  onFamilia,
}) {
  const v = verificacion({
    refuerzo,
    curso,
    periodoId: periodo.id,
    indId: indicador.id,
    claveDe: claveEstudiante,
  })
  const total = curso.students?.length ?? 0
  const conCierre = total - v.sinCierre
  const cd = conteo({
    refuerzo,
    curso,
    periodoId: periodo.id,
    momento: 'd',
    indId: indicador.id,
    claveDe: claveEstudiante,
  })
  const cc = conteo({
    refuerzo,
    curso,
    periodoId: periodo.id,
    momento: 'c',
    indId: indicador.id,
    claveDe: claveEstudiante,
  })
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
                  {v.siguen.length === 1
                    ? '1 estudiante sigue'
                    : `${v.siguen.length} estudiantes siguen`}{' '}
                  sin avanzar
                </p>
                <p className="mt-1">{v.siguen.map((s) => s.name).join(', ')}.</p>
                <p className="mt-1">
                  Apoyo inmediato el próximo trimestre y{' '}
                  <button
                    type="button"
                    onClick={onFamilia}
                    className="font-semibold text-primary underline"
                  >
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
            Al final del trimestre vuelve a marcar a cada estudiante en este mismo indicador. Aquí
            verás quién subió de nivel y quién necesita apoyo inmediato.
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

function Resumen({
  filas,
  prioridad,
  marcados,
  niveles,
  areaClave,
  total,
  onElegir,
  onInforme,
  descargandoInforme,
  experiencia,
  onExperiencia,
  guardadoEn,
}) {
  const bajo = niveles[0]
  return (
    <div className="mt-3 space-y-3">
      {/* La evidencia del Art. 50 para la dirección: inicio, cierre, quién sigue
          necesitando apoyo y qué respondieron las familias. */}
      <button
        type="button"
        onClick={onInforme}
        disabled={descargandoInforme}
        className="w-full rounded-xl border border-primary/40 bg-card px-3 py-2.5 text-left text-sm disabled:opacity-60"
      >
        <span className="font-semibold text-primary">
          📄 {descargandoInforme ? 'Preparando el informe…' : 'Informe del trimestre (PDF)'}
        </span>
        <span className="block text-xs text-slate-500">
          Inicio y cierre de cada estudiante, quién sigue necesitando apoyo y la respuesta de las
          familias. Para tu dirección (RM 0001/2026, Art. 50).
        </span>
      </button>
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
          Todavía no marcaste ningún indicador en este curso. El resumen aparece cuando haces el
          diagnóstico.
        </p>
      )}
      <div className="flex flex-wrap gap-3 text-xs text-slate-600">
        {niveles.map((n) => (
          <span key={n} className="inline-flex items-center gap-1.5">
            <i className={`h-2.5 w-2.5 rounded-full ${BARRA[n]}`} />{' '}
            {nivelDe(areaClave, n).etiqueta}
          </span>
        ))}
      </div>
      <ul className="space-y-1">
        {filas.flatMap((f, i) => {
          const cab =
            f.indicador.dominio !== filas[i - 1]?.indicador.dominio ? (
              <li
                key={`d-${f.indicador.dominioId}`}
                className="pt-2 text-xs font-bold uppercase tracking-wide text-slate-400"
              >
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
                {/* Cantidades de estudiantes, no porcentajes: el dueño pidió
                    algo que se entienda de un vistazo (19-10-2026). */}
                <span className="grid gap-1 text-xs text-slate-500">
                  {f.conteo.sin === total ? (
                    <span>sin marcar</span>
                  ) : (
                    <>
                      <Cantidades rotulo="Inicio" c={f.conteo} niveles={niveles} />
                      {f.cierre.sin < total ? (
                        <Cantidades rotulo="Cierre" c={f.cierre} niveles={niveles} />
                      ) : null}
                    </>
                  )}
                </span>
                {f.cierre.sin < total ? (
                  <span className="text-xs text-slate-600 md:col-span-2">
                    {fraseDelCambio(f.conteo, f.cierre, niveles)}
                  </span>
                ) : null}
              </button>
            </li>,
          ]
        })}
      </ul>
      <Experiencia respuestas={experiencia} onCambiar={onExperiencia} />
      <p className="text-xs text-slate-500">
        {guardadoEn === 'cuenta'
          ? '☁️ Marcas y experiencia guardadas en tu cuenta, sin nombres ni RUDE: si cambias de celular, vuelven al cargar la misma lista.'
          : '📱 Por ahora se guarda sólo en este equipo.'}
      </p>
    </div>
  )
}

/** Cuántos estudiantes hay en cada nivel, en el orden de la leyenda. */
function Cantidades({ rotulo, c, niveles }) {
  return (
    <span className="flex items-center gap-1">
      <span className="w-11">{rotulo}</span>
      {niveles.map((n) => (
        <span
          key={n}
          className={`min-w-[2rem] rounded-full px-1.5 py-0.5 text-center font-semibold tabular-nums text-white ${BARRA[n]}`}
        >
          {c[n]}
        </span>
      ))}
    </span>
  )
}

/**
 * La parte cualitativa del reporte de diciembre: el Ministerio pide el
 * «reporte cualitativo de experiencias» (1 al 4 de diciembre), no sólo
 * cantidades. Los botones sólo empiezan la frase; el maestro la termina.
 */
function Experiencia({ respuestas = {}, onCambiar }) {
  return (
    <div className="space-y-3 rounded-xl border border-slate-200 p-3">
      <p className="text-sm font-semibold">La experiencia, en tus palabras</p>
      <p className="text-xs text-slate-500">
        Sale en el informe del trimestre. Para el reporte de diciembre de la Estrategia.
      </p>
      {PREGUNTAS_EXPERIENCIA.map((q) => (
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
                  onClick={() =>
                    onCambiar(q.id, respuestas[q.id] ? `${respuestas[q.id]}\n${a}: ` : `${a}: `)
                  }
                  className="rounded-full border border-dashed border-primary/50 px-2 py-0.5 text-xs text-primary"
                >
                  {a}
                </button>
              ))}
            </div>
          ) : null}
          <textarea
            id={`exp-${q.id}`}
            value={respuestas[q.id] ?? ''}
            onChange={(e) => onCambiar(q.id, e.target.value)}
            rows={2}
            className="w-full rounded-lg border border-slate-200 bg-card px-2 py-1.5 text-sm"
          />
        </div>
      ))}
    </div>
  )
}

function Familia({
  curso,
  periodo,
  refuerzo,
  areaClave,
  indicador,
  niveles,
  maestro,
  elegido,
  onElegir,
  copiado,
  onCopiado,
  onDescargar,
  descargando,
}) {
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
  // El mensaje de cada familia, con su código si ya lo tiene: el mismo que
  // sale por WhatsApp desde la lista y desde la vista previa.
  const mensajeDe = (s) => {
    const codigo = esp.codigoDe(s)
    return (
      mensajeFamilia({
        nombre: s.name,
        areaClave,
        indicador,
        nivel: nivelDeEst(s) || niveles[0],
        maestro: maestro ? `Prof. ${maestro}` : '',
      }) + (codigo ? `\n\n${lineaDelCodigo(codigo, window.location.origin)}` : '')
    )
  }
  const texto = mensajeDe(est)
  const copiar = async () => {
    try {
      await navigator.clipboard.writeText(texto)
      onCopiado('Copiado. Pégalo en el chat de la familia.')
    } catch {
      onCopiado('No se pudo copiar: mantén presionado el texto para copiarlo.')
    }
  }
  // Con el Espacio familia activo, lo primero es la lista con los códigos y un
  // botón de WhatsApp por estudiante. La vista previa del mensaje queda
  // plegada: en el celular empujaba los códigos fuera de la pantalla.
  const conCodigos = esp.estado === 'ok'
  return (
    <>
      <EspacioFamilia
        esp={esp}
        curso={curso}
        indicador={indicador}
        nivelDeEst={nivelDeEst}
        mensajeDe={mensajeDe}
      />
      <details
        open={!conCodigos || undefined}
        className="group mt-4 rounded-2xl border border-border"
      >
        <summary className="flex cursor-pointer list-none items-center justify-between gap-2 px-4 py-3 text-sm font-bold text-slate-800">
          <span>
            💬 {conCodigos ? 'Ver el mensaje o imprimir tiras' : 'Mensaje para la familia'}
          </span>
          <span
            aria-hidden="true"
            className="text-slate-400 transition-transform group-open:rotate-180"
          >
            ▾
          </span>
        </summary>
        <div className="grid gap-4 px-4 pb-4 md:grid-cols-2">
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
              Sin notas ni comparaciones con otros: qué está practicando y 10 minutos para la casa.
              A los que ya lo lograron les llega un reto, no un aviso.
            </p>
          </div>
          <div className="space-y-2 rounded-2xl bg-success/10 p-3">
            <p className="whitespace-pre-wrap rounded-xl bg-card p-3 text-sm leading-relaxed text-slate-800">
              {texto}
            </p>
            <div className="flex flex-wrap items-center gap-2">
              <button
                type="button"
                onClick={copiar}
                className="rounded-lg bg-success px-3 py-2 text-sm font-semibold text-white"
              >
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
      </details>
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
    Promise.all(
      (curso.students ?? []).map(async (s) => [s, await codigoDeEstudiante(s, curso)]),
    ).then((pares) => vivo && setHashes(new Map(pares)))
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
      setError(
        err.sinActivar
          ? 'El Espacio familia todavía no está activado.'
          : 'No se pudieron guardar los códigos. Revisa tu conexión.',
      )
    } finally {
      setGuardando(false)
    }
  }

  return {
    datos,
    estado,
    guardando,
    error,
    crear,
    filaDe,
    codigoDe: (s) => filaDe(s)?.codigo ?? '',
  }
}

function EspacioFamilia({ esp, curso, indicador, nivelDeEst, mensajeDe }) {
  const { datos, estado, guardando, error, crear, filaDe } = esp
  const caja = 'mt-3 rounded-2xl border border-primary/25 bg-primary/5 p-4'
  if (estado === 'cargando') {
    return <div className={`${caja} h-28 animate-pulse`} aria-label="Cargando el Espacio familia" />
  }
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
  const boton = (texto) => (
    <button
      type="button"
      disabled={guardando}
      onClick={crear}
      className="mt-3 w-full rounded-xl bg-primary px-4 py-3 text-sm font-bold text-white shadow-sm disabled:opacity-50"
    >
      {guardando ? 'Guardando…' : texto}
    </button>
  )

  if (!hay) {
    return (
      <div className={caja}>
        <p className="text-base font-bold text-slate-800">🏡 Espacio familia</p>
        <p className="mt-1 text-sm text-slate-600">
          Las familias practican en casa 10 minutos y te cuentan cómo les fue.
        </p>
        <ol className="mt-3 space-y-1.5 text-sm text-slate-700">
          <li>
            <strong>1.</strong> Crea un código para cada estudiante.
          </li>
          <li>
            <strong>2.</strong> Mándalo a su familia por WhatsApp.
          </li>
          <li>
            <strong>3.</strong> La familia entra a pdcfaster.com/familia y aquí ves cómo les va.
          </li>
        </ol>
        {boton('Crear códigos del curso')}
        {error ? <p className="mt-2 text-xs text-danger">{error}</p> : null}
      </div>
    )
  }

  return (
    <div className={caja}>
      <div className="flex items-baseline justify-between gap-2">
        <p className="text-base font-bold text-slate-800">🏡 Espacio familia</p>
        <p className="shrink-0 text-xs font-semibold text-slate-600">
          {vinculadas} de {datos.codigos.length} vinculadas
        </p>
      </div>
      <p className="mt-0.5 text-xs text-slate-500">
        Toca WhatsApp para mandarle a cada familia su código.
      </p>
      {desactualizado ? (
        <div className="mt-2 rounded-lg bg-accent/10 px-3 py-2 text-xs text-slate-700">
          Las familias todavía ven lo de antes (otro indicador, marcas nuevas o estudiantes nuevos).
          {boton('Actualizar para las familias')}
        </div>
      ) : null}
      {error ? <p className="mt-2 text-xs text-danger">{error}</p> : null}
      {/* Tarjetas y no tabla: la tabla de 5 columnas obligaba a desplazarse de
          lado en el celular. */}
      <ul className="mt-3 divide-y divide-border rounded-xl border border-border bg-card">
        {estudiantes.map((s) => {
          const fila = filaDe(s)
          if (!fila) return null
          const r = resumenFamilia({
            codigo: fila.codigo,
            vinculos: datos.vinculos,
            registros: datos.registros,
          })
          return (
            <li key={fila.codigo} className="flex items-center gap-3 px-3 py-2.5">
              <div className="min-w-0 flex-1">
                <p className="line-clamp-2 break-words text-sm font-semibold leading-tight text-slate-800">
                  {s.name}
                </p>
                <div className="mt-0.5 flex flex-wrap items-center gap-x-2 gap-y-1 text-xs">
                  <span className="font-mono font-bold tracking-wider text-slate-700">
                    {formatoCodigo(fila.codigo)}
                  </span>
                  <span
                    className={`rounded-full px-2 py-0.5 text-[11px] font-bold ${r.vinculada ? 'bg-success/15 text-success' : 'bg-slate-100 text-slate-500'}`}
                  >
                    {r.vinculada ? 'Vinculada' : 'Sin vincular'}
                  </span>
                  {r.ultimos.length ? (
                    <span title={r.ultimos.map((u) => RESULTADOS[u.resultado]?.texto).join(', ')}>
                      {r.ultimos.map((u) => RESULTADOS[u.resultado]?.icono).join(' ')}
                    </span>
                  ) : null}
                </div>
                {r.nota ? (
                  <p className="mt-0.5 truncate text-xs italic text-slate-600">«{r.nota}»</p>
                ) : null}
              </div>
              <a
                href={`https://wa.me/?text=${encodeURIComponent(mensajeDe(s))}`}
                target="_blank"
                rel="noreferrer"
                aria-label={`Mandar el código a la familia de ${s.name} por WhatsApp`}
                className="shrink-0 rounded-lg bg-success px-3 py-2 text-xs font-bold text-white"
              >
                WhatsApp
              </a>
            </li>
          )
        })}
      </ul>
    </div>
  )
}
