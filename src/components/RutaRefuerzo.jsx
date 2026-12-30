import { useState } from 'react'
import Modal from './ui/Modal.jsx'
import { claveEstudiante } from '../lib/asistenciaCuaderno.js'
import { useRefuerzoCasa } from '../hooks/useRefuerzoCasa.js'
import { filasDelInforme } from '../lib/refuerzoCasaFilas.js'
import { encargoDelCurso } from '../lib/refuerzoCasa.js'
import { EnviarFamilias, InformeFinal } from './RefuerzoEnCasa.jsx'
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
import { NORMA } from '../lib/normaVigente.js'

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

// Refuerzo en casa (dueño, 08-11-2026): todo el refuerzo se hace en el
// Espacio familia y al maestro le llega el informe final. Sus dos pasos son
// estos; «Marcar en clase» queda para los niños sin celular en casa.
const VISTAS_CASA = [
  { id: 'enviar', icono: '🏡', etiqueta: 'Enviar a las familias' },
  { id: 'informe', icono: '📄', etiqueta: 'Informe final' },
]
// Los cuatro pasos en clase caben a lo ancho de un celular.
const VISTAS_CLASE = [
  { id: 'identificar', icono: '🔍', etiqueta: 'Identificar' },
  { id: 'estaciones', icono: '👥', etiqueta: 'Estaciones' },
  { id: 'verificar', icono: '✅', etiqueta: 'Verificar' },
  { id: 'resumen', icono: '📊', etiqueta: 'Resumen' },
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
  const [vista, setVista] = useState('enviar')
  const [descargando, setDescargando] = useState('')
  const enClase = VISTAS_CLASE.some((v) => v.id === vista)
  const VISTAS = enClase ? VISTAS_CLASE : VISTAS_CASA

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
          ({NORMA.rm}, Art. 50).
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
  const descargar = async (partes, extra = {}) => {
    setDescargando(partes.join())
    try {
      await onDescargar?.({ curso, periodo, areaClave, indicador, partes, ...extra })
    } finally {
      setDescargando('')
    }
  }

  const cambiarCurso = (id) => {
    setCursoId(id)
    setIndElegido('')
  }

  return (
    <Modal open={abierto} onClose={onCerrar} title="🧭 Ruta de refuerzo" size="xl">
      <p className="text-xs text-slate-500">
        {enClase
          ? 'En clase: identifica, trabaja por estaciones y verifica al cierre. No suma a la nota.'
          : 'El refuerzo se hace en casa, con la familia. A ti te llega el informe final. No suma a la nota.'}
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
        <div
          className={`grid gap-1 rounded-xl bg-slate-100 p-1 ${enClase ? 'grid-cols-4' : 'grid-cols-2'}`}
          role="tablist"
        >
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

      {enClase ? (
        <button
          type="button"
          onClick={() => setVista('enviar')}
          className="mt-2 text-xs font-semibold text-primary underline"
        >
          ← Volver al refuerzo en casa
        </button>
      ) : (
        <button
          type="button"
          onClick={() => setVista('identificar')}
          className="mt-2 text-xs font-semibold text-slate-500 underline"
        >
          ✏️ Marcar en clase (para los niños sin celular en casa)
        </button>
      )}

      {!enClase ? (
        <Casa
          vista={vista}
          curso={curso}
          periodo={periodo}
          areaClave={areaClave}
          maestro={maestro}
          refuerzo={refuerzo}
          descargando={descargando}
          onDescargar={descargar}
          extra={
            <>
              <Experiencia
                respuestas={experienciaDe(refuerzo, curso.id, periodo.id)}
                onCambiar={(id, texto) =>
                  onRefuerzo(
                    ponerExperiencia(refuerzo, { cursoId: curso.id, periodoId: periodo.id, id, texto }),
                  )
                }
              />
              <p className="text-xs text-slate-500">
                {guardadoEn === 'cuenta'
                  ? '☁️ Lo que escribes se guarda en tu cuenta.'
                  : '📱 Por ahora lo que escribes se guarda sólo en este equipo.'}
              </p>
            </>
          }
        />
      ) : null}

      {enClase && vista !== 'resumen' ? (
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
      {enClase && vista !== 'resumen' && indicador.fundamental ? (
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
          onFamilia={() => setVista('enviar')}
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
          familias. Para tu dirección ({NORMA.rm}, Art. 50).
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

/** El refuerzo en casa: enviar a las familias y el informe final (RefuerzoEnCasa.jsx). */
function Casa({ vista, curso, periodo, areaClave, maestro, refuerzo, descargando, onDescargar, extra }) {
  const esp = useRefuerzoCasa({ curso, areaClave, maestro })
  const encargoId = encargoDelCurso(esp.datos?.codigos ?? [])
  const filas = filasDelInforme({ curso, periodo, areaClave, esp, encargoId, refuerzo })
  if (vista === 'informe')
    return (
      <InformeFinal
        esp={esp}
        filas={filas}
        encargoId={encargoId}
        descargando={descargando === 'casa-informe'}
        onInforme={(datos) => onDescargar(['casa-informe'], datos)}
        extra={extra}
      />
    )
  return (
    <EnviarFamilias
      curso={curso}
      areaClave={areaClave}
      maestro={maestro}
      esp={esp}
      filas={filas}
      descargandoHoja={descargando === 'casa-hoja'}
      onHoja={({ mensaje }) =>
        onDescargar(['casa-hoja'], {
          mensaje,
          filas: filas.filter((f) => f.codigo).map((f) => ({ nombre: f.estudiante.name, codigo: f.codigo })),
        })
      }
    />
  )
}
