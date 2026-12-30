import { useEffect, useState } from 'react'
import Modal from './ui/Modal.jsx'
import LectorHojas from './LectorHojas.jsx'
import { claveEstudiante, codigosDelCurso } from '../lib/asistenciaCuaderno.js'
import { disenoDePrueba, leerQRHoja, mismaPrueba } from '../lib/hojaRespuestas.js'
import { descargarPdf } from '../lib/descargarArchivo.js'
import { track } from '../lib/analytics.js'
import { cargarBanco } from '../lib/bancoFortalecimiento.js'
import { CAPACIDADES } from '../lib/estrategiaSecundariaDatos.js'
import {
  GESTION_DIAG,
  GRUPOS,
  ID_PRUEBA,
  ORDEN_NIVELES,
  PARTES,
  conDiagnostico,
  cursoConNivel,
  etiquetaNivel,
  guardarHoja,
  nivelacionSugerida,
  nombreParte,
  objetivosDeNivelacion,
  ponerPuntaje,
  pruebaDelCurso,
  resultadoDe,
  resumenDelCurso,
  totalesDe,
} from '../lib/diagnosticoInicio.js'

// Los mismos colores que la Ruta de refuerzo.
const CHIP = {
  N: 'bg-danger/10 text-danger',
  P: 'bg-accent/15 text-accent-strong',
  L: 'bg-success/10 text-success',
}
const BARRA = { N: 'bg-danger', P: 'bg-accent', L: 'bg-success' }
const VISTAS = [
  { id: 'imprimir', icono: '🖨️', etiqueta: 'Imprimir' },
  { id: 'registrar', icono: '📷', etiqueta: 'Registrar' },
  { id: 'grupos', icono: '👥', etiqueta: 'Grupos' },
  { id: 'informe', icono: '📊', etiqueta: 'Informe y PDC' },
]

const nombreArchivo = (que, curso) =>
  `diagnostico-${GESTION_DIAG}-${que}-${String(curso?.label ?? 'curso')
    .toLowerCase()
    .normalize('NFD')
    .replace(/[̀-ͯ]/g, '')
    .replace(/[^a-z0-9]+/g, '-')
    .replace(/^-|-$/g, '')}`

/**
 * El diagnóstico de inicio 2027 en el Cuaderno (dueño, 29-12-2026): imprimir la
 * prueba del curso, registrar lo que sacó cada estudiante (con la cámara o a
 * mano), ver los grupos por nivel y bajar el informe para la dirección. La
 * nivelación pasa sola al PDC (FortalecimientoPdc / EstrategiaSecundariaPdc).
 * La lógica, en lib/diagnosticoInicio.js.
 */
export default function DiagnosticoInicio({
  abierto,
  onCerrar,
  cursos = [],
  refuerzo = {},
  onRefuerzo,
  config = {},
  guardadoEn = 'equipo',
}) {
  const conPrueba = cursos.filter(conDiagnostico)
  const [cursoId, setCursoId] = useState(conPrueba[0]?.id ?? '')
  const [vista, setVista] = useState('imprimir')
  const [leyendo, setLeyendo] = useState(false)
  const [descargando, setDescargando] = useState('')
  const [error, setError] = useState('')
  const [sinDueno, setSinDueno] = useState(null)
  const [banco, setBanco] = useState(null)

  const curso = conPrueba.find((c) => c.id === cursoId) ?? conPrueba[0]
  // Sin useMemo: el React Compiler ya memoriza (y con useMemo a mano se salta).
  const armado = curso ? pruebaDelCurso(curso) : null
  const diseno = armado ? disenoDePrueba(armado.prueba) : null
  const totales = armado ? totalesDe(armado.prueba) : {}
  const resumen = curso ? resumenDelCurso(refuerzo, curso, claveEstudiante) : null
  const sugeridas = nivelacionSugerida(resumen)
  const primaria = armado?.escolar === 'primaria'

  // El banco (~500 KB) sólo cuando se mira el plan de nivelación de Primaria.
  useEffect(() => {
    if (vista === 'informe' && primaria && !banco) cargarBanco().then(setBanco).catch(() => {})
  }, [vista, primaria, banco])
  const conObjetivo = primaria && banco ? objetivosDeNivelacion(banco, sugeridas) : sugeridas

  if (!curso || !armado) return null
  const e = (v) => etiquetaNivel(armado.escolar, v)

  async function bajar(que) {
    setError('')
    setDescargando(que)
    try {
      const pdf = await import('../lib/diagnosticoInicioPdf.js')
      const crear = {
        prueba: pdf.crearPruebaPdf,
        hojas: pdf.crearHojasDiagnosticoPdf,
        guia: pdf.crearGuiaPdf,
        informe: pdf.crearInformePdf,
      }[que]
      let nivelacion = sugeridas
      if (que === 'informe' && primaria) nivelacion = objetivosDeNivelacion(banco ?? (await cargarBanco()), sugeridas)
      const doc = await crear({ curso, config, armado, resumen, nivelacion })
      descargarPdf(doc, nombreArchivo(que, curso))
      track('diagnostico_inicio_pdf', { que, nivel: armado.escolar, grado: armado.grado, estudiantes: curso.students?.length ?? 0 })
    } catch (err) {
      console.error(err)
      setError('No se pudo crear el PDF. Intenta de nuevo.')
    } finally {
      setDescargando('')
    }
  }

  const ponerHoja = (c, clave, respuestas) => {
    const r = guardarHoja(refuerzo, { curso: c, clave, prueba: armado.prueba, respuestas })
    onRefuerzo(r.refuerzo)
    return r.puntajes
  }
  const textoPuntajes = (p) =>
    PARTES.map(({ k, nombre }) => `${nombre} ${p[k].aciertos}/${p[k].total}`).join(' · ')

  async function alLeer({ texto, respuestas }) {
    const qr = leerQRHoja(texto)
    if (!qr || !mismaPrueba(qr.pruebaId, ID_PRUEBA))
      throw new Error('Esa hoja no es del diagnóstico de inicio.')
    if (qr.codigo === 'libre') {
      setSinDueno(respuestas)
      return 'Hoja sin nombre: elige abajo de quién es.'
    }
    // Las hojas de otros paralelos del MISMO año tienen la misma prueba.
    for (const c of conPrueba) {
      const clave = (await codigosDelCurso(c))[qr.codigo]
      if (!clave) continue
      const mismoAno = c.level === curso.level && String(c.grade) === String(curso.grade)
      if (!mismoAno) throw new Error(`Esa hoja es de ${c.label}: elige ese curso arriba y vuelve a leerla.`)
      const p = ponerHoja(c, clave, respuestas)
      const nombre = c.students.find((s) => claveEstudiante(s, c) === clave)?.name ?? ''
      track('diagnostico_inicio_hoja', { nivel: armado.escolar, grado: armado.grado })
      return `✓ ${nombre}${c.id !== curso.id ? ` (${c.label})` : ''}: ${textoPuntajes(p)}`
    }
    throw new Error('Esa hoja es de un estudiante que no está en tus cursos, o se imprimió antes de corregir la lista.')
  }

  const cambiarPuntaje = (s, parte, valor) =>
    onRefuerzo(
      ponerPuntaje(refuerzo, {
        curso,
        clave: claveEstudiante(s, curso),
        parte,
        puntos: valor === '' ? null : valor,
        total: totales[parte],
      }),
    )

  return (
    <Modal open={abierto} onClose={onCerrar} title={`🧪 Diagnóstico de inicio ${GESTION_DIAG}`} size="lg">
      <div className="flex flex-wrap items-center gap-2">
        {conPrueba.length > 1 ? (
          <select
            value={curso.id}
            onChange={(ev) => {
              setCursoId(ev.target.value)
              setSinDueno(null)
            }}
            className="rounded-lg border border-border bg-card px-2 py-1.5 text-sm"
            aria-label="Curso"
          >
            {conPrueba.map((c) => (
              <option key={c.id} value={c.id}>
                {c.label}
              </option>
            ))}
          </select>
        ) : (
          <span className="py-1.5 text-sm font-semibold">{curso.label}</span>
        )}
        <span className="text-xs text-slate-500">
          {cursoConNivel(armado.escolar, armado.grado)} · mide {armado.datos.mide}
        </span>
      </div>

      <div className="mt-3 grid grid-cols-4 gap-1 rounded-xl bg-slate-100 p-1" role="tablist">
        {VISTAS.map((v) => (
          <button
            key={v.id}
            type="button"
            role="tab"
            aria-selected={vista === v.id}
            onClick={() => setVista(v.id)}
            className={`rounded-lg px-1 py-1.5 text-xs font-semibold ${vista === v.id ? 'bg-card text-primary shadow-sm' : 'text-slate-600'}`}
          >
            <span aria-hidden="true">{v.icono}</span> {v.etiqueta}
          </button>
        ))}
      </div>

      {error ? <p className="mt-3 rounded-lg bg-danger/10 px-3 py-2 text-sm text-danger">{error}</p> : null}

      {vista === 'imprimir' ? (
        <div className="mt-3 space-y-3 text-sm text-slate-700">
          <p>
            El Ministerio anunció que desde el primer día de clases de {GESTION_DIAG} cada maestro hace un
            diagnóstico individual de <b>lectura, escritura y matemática</b>, y después un plan de nivelación.
            Esta prueba es la propuesta de PDCFaster para {curso.label}: no es oficial y no es nota.
          </p>
          <ol className="list-decimal space-y-1 pl-5 text-xs text-slate-600">
            {armado.datos.individual ? (
              <>
                <li>Se da de uno en uno, unos 10 minutos por estudiante, con la lámina impresa.</li>
                <li>En la hoja de respuestas de cada estudiante rellenas 1 si lo hizo solo y 0 si no.</li>
              </>
            ) : (
              <>
                <li>Reparte el cuadernillo y la hoja de respuestas de cada estudiante (con su QR).</li>
                <li>La escritura la corriges tú con la rúbrica de la guía y rellenas 0, 1 o 2 en la hoja.</li>
              </>
            )}
            <li>Pasa las hojas por la cámara en «Registrar»: suma sola las tres partes.</li>
          </ol>
          <div className="grid gap-2 sm:grid-cols-3">
            {[
              ['prueba', armado.datos.individual ? '🖼️ Lámina' : '📄 Cuadernillo', armado.datos.individual ? 'La que ve el niño' : 'Una por estudiante'],
              ['hojas', '🔘 Hojas de respuestas', `${curso.students?.length ?? 0} con nombre y 2 en blanco`],
              ['guia', '📘 Guía del maestro', 'Cómo aplicarla, clave y rúbrica'],
            ].map(([que, titulo, sub]) => (
              <button
                key={que}
                type="button"
                disabled={!!descargando}
                onClick={() => bajar(que)}
                className="rounded-xl border border-border bg-card px-3 py-3 text-left hover:border-primary/50 disabled:opacity-60"
              >
                <span className="block text-sm font-semibold text-slate-800">
                  {descargando === que ? 'Preparando…' : titulo}
                </span>
                <span className="block text-[11px] text-slate-500">{sub}</span>
              </button>
            ))}
          </div>
        </div>
      ) : null}

      {vista === 'registrar' ? (
        <div className="mt-3 space-y-3">
          <button
            type="button"
            onClick={() => setLeyendo(true)}
            className="w-full rounded-xl bg-primary px-4 py-2.5 text-sm font-semibold text-white"
          >
            📷 Leer las hojas con la cámara
          </button>
          {leyendo && diseno ? (
            <LectorHojas diseno={diseno} onLeida={alLeer} onCerrar={() => setLeyendo(false)} />
          ) : null}
          {sinDueno ? (
            <div className="rounded-xl border border-accent/40 bg-accent/10 p-3 text-sm">
              <p className="font-semibold">¿De quién es la hoja sin nombre?</p>
              <select
                className="mt-1 w-full rounded-lg border border-border bg-card px-2 py-1.5"
                defaultValue=""
                onChange={(ev) => {
                  const s = curso.students.find((x) => claveEstudiante(x, curso) === ev.target.value)
                  if (!s) return
                  ponerHoja(curso, ev.target.value, sinDueno)
                  setSinDueno(null)
                }}
              >
                <option value="" disabled>
                  Elige al estudiante…
                </option>
                {curso.students.map((s) => (
                  <option key={claveEstudiante(s, curso)} value={claveEstudiante(s, curso)}>
                    {s.name}
                  </option>
                ))}
              </select>
            </div>
          ) : null}
          <p className="text-xs text-slate-500">
            O escribe a mano lo que sacó cada uno. Lectura sobre {totales.lec}, Escritura sobre {totales.esc},
            Matemática sobre {totales.mat}.
          </p>
          <div className="overflow-x-auto">
            <table className="w-full text-sm">
              <thead>
                <tr className="text-left text-[11px] uppercase tracking-wide text-slate-500">
                  <th className="py-1 pr-2">Estudiante</th>
                  {PARTES.map((p) => (
                    <th key={p.k} className="px-1 py-1 text-center">
                      {p.nombre}
                    </th>
                  ))}
                </tr>
              </thead>
              <tbody>
                {(curso.students ?? []).map((s) => {
                  const res = resultadoDe(refuerzo, curso, claveEstudiante(s, curso))
                  return (
                    <tr key={claveEstudiante(s, curso)} className="border-t border-border">
                      <td className="py-1.5 pr-2 text-xs">{s.name}</td>
                      {PARTES.map((p) => (
                        <td key={p.k} className="px-1 py-1 text-center">
                          <div className="flex items-center justify-center gap-1">
                            <input
                              type="number"
                              inputMode="numeric"
                              min={0}
                              max={totales[p.k]}
                              value={res[p.k].puntos ?? ''}
                              onChange={(ev) => cambiarPuntaje(s, p.k, ev.target.value)}
                              aria-label={`${p.nombre} de ${s.name}`}
                              className="w-12 rounded-md border border-border bg-card px-1 py-1 text-center text-sm"
                            />
                            {res[p.k].nivel ? (
                              <span
                                className={`rounded px-1 text-[10px] font-semibold ${CHIP[res[p.k].nivel]}`}
                                title={e(res[p.k].nivel)}
                              >
                                {{ N: armado.escolar === 'secundaria' ? 'I' : 'NL', P: 'EP', L: 'L' }[res[p.k].nivel]}
                              </span>
                            ) : null}
                          </div>
                        </td>
                      ))}
                    </tr>
                  )
                })}
              </tbody>
            </table>
          </div>
          <p className="text-xs text-slate-500">
            {guardadoEn === 'cuenta'
              ? '☁️ Se guarda en tu cuenta, sin nombres.'
              : '📱 Por ahora se guarda sólo en este equipo.'}
          </p>
        </div>
      ) : null}

      {vista === 'grupos' ? (
        <div className="mt-3 space-y-3">
          {resumen.evaluados === 0 ? (
            <p className="text-sm text-slate-600">Todavía no registraste resultados de este curso.</p>
          ) : null}
          {PARTES.map((p) => {
            const g = resumen.partes[p.k]
            const de = g.N.length + g.P.length + g.L.length
            if (!de) return null
            return (
              <div key={p.k} className="rounded-xl border border-border p-3">
                <p className="text-sm font-semibold text-slate-800">
                  {p.icono} {p.nombre}
                </p>
                <div className="mt-1.5 flex h-2 overflow-hidden rounded-full bg-slate-100">
                  {ORDEN_NIVELES.map((v) => (
                    <span key={v} className={BARRA[v]} style={{ width: `${(g[v].length / de) * 100}%` }} />
                  ))}
                </div>
                <div className="mt-2 grid gap-2 sm:grid-cols-3">
                  {ORDEN_NIVELES.map((v) => (
                    <div key={v} className={`rounded-lg px-2 py-1.5 text-xs ${CHIP[v]}`}>
                      <p className="font-semibold">
                        {e(v)} · {GRUPOS[v]} ({g[v].length})
                      </p>
                      <p className="mt-0.5 text-slate-700">{g[v].join(', ') || '—'}</p>
                    </div>
                  ))}
                </div>
              </div>
            )
          })}
        </div>
      ) : null}

      {vista === 'informe' ? (
        <div className="mt-3 space-y-3 text-sm text-slate-700">
          <p>
            {resumen.evaluados} de {resumen.estudiantes} estudiantes con diagnóstico.
          </p>
          <div className="rounded-xl border border-border p-3">
            <p className="font-semibold text-slate-800">Plan de nivelación para febrero y marzo</p>
            {resumen.evaluados === 0 ? (
              <p className="mt-1 text-xs text-slate-500">Aparece cuando registres los resultados.</p>
            ) : conObjetivo.length ? (
              <ul className="mt-1.5 space-y-1.5">
                {conObjetivo.map((s) => (
                  <li key={s.parte} className="rounded-lg bg-primary/5 px-3 py-2 text-xs">
                    <span className="font-semibold">
                      {nombreParte(s.parte)}: {s.n} de {s.de} en {e('N')} o {e('P')}.
                    </span>{' '}
                    {primaria
                      ? s.objetivo
                        ? `Objetivo: ${s.objetivo.objetivo} (${s.grado}.° de Primaria).`
                        : 'Cargando el objetivo…'
                      : `Capacidad: ${CAPACIDADES.find((c) => c.k === s.capacidad)?.nombre}.`}
                  </li>
                ))}
              </ul>
            ) : (
              <p className="mt-1 text-xs">El curso logró las tres partes en su mayoría: no hace falta nivelar.</p>
            )}
            <p className="mt-2 text-[11px] text-slate-500">
              Cuando armes el PDC de {curso.label}, en{' '}
              {primaria ? '«🧭 Añadir actividades de fortalecimiento»' : '«🎯 Añadir la Estrategia Nacional»'} te
              aparece esta nivelación lista para añadir, con sus actividades por estaciones.
            </p>
          </div>
          <button
            type="button"
            disabled={!!descargando || resumen.evaluados === 0}
            onClick={() => bajar('informe')}
            className="w-full rounded-xl bg-primary px-4 py-2.5 text-sm font-semibold text-white disabled:opacity-50"
          >
            {descargando === 'informe' ? 'Preparando…' : '📊 Informe para la dirección (PDF)'}
          </button>
          <p className="text-[11px] text-slate-500">
            Lleva los resultados, los grupos con nombres y el plan de nivelación, con firmas. Es para la
            dirección del colegio: no lo compartas en grupos de padres.
          </p>
        </div>
      ) : null}
    </Modal>
  )
}
