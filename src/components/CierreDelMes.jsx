import { useState } from 'react'
import CameraQR from './CameraQR.jsx'
import { useToast } from './ui/Toast.jsx'
import { useCarga } from '../hooks/useCarga.js'
import { claveEstudiante, codigosDelCurso, firmaDeLista, leerQR } from '../lib/asistenciaCuaderno.js'
import {
  casillasDelRegistro,
  huecosDelMes,
  pendientesPorClase,
  ponerNota,
} from '../lib/notasDeClase.js'
import { APROBACION, notaDelPdc } from '../lib/notasDelTrimestre.js'
import { aISO } from '../lib/calendarioEscolar.js'

/**
 * El cierre del mes: revisar los cuadernillos, ver lo que falta y confirmar.
 *
 * POR QUÉ. El usuario decidió (24-09-2026) revisar el cuadernillo UNA vez al
 * mes y llevar un registro aparte que se promedia al oficial. Faltaban dos
 * cosas: dónde anotar la revisión del cuadernillo (el recuadro «Revisado 1 2 3»
 * sólo existía en papel) y un paso en que el maestro mire lo que falta y dé su
 * visto bueno: sólo los meses confirmados llegan al registro oficial.
 *
 * La credencial con QR va pegada en la portada del cuadernillo (desde el
 * 13-10-2026 el cuadernillo ya no trae QR propio): escanearla resalta al
 * estudiante y lleva la lista hasta él.
 */
export default function CierreDelMes({
  cursos = [],
  mesesDe,
  notas,
  onNotas,
  marcas,
  cierres,
  onCierres,
  onDescargarDetallado,
  onDescargarRespaldo,
  onDescargarEvaluacion,
  onPonerNotas,
}) {
  const { toast } = useToast()
  const [cursoId, setCursoId] = useState(cursos[0]?.id ?? '')
  const curso = cursos.find((c) => c.id === cursoId) ?? cursos[0]
  const meses = curso ? mesesDe(curso) : []
  const [mesId, setMesId] = useState('')
  const mes = meses.find((m) => m.id === mesId) ?? meses[0]
  const [vista, setVista] = useState('revisar')
  const [camara, setCamara] = useState(false)
  const [ultimo, setUltimo] = useState('')

  const { data: codigos } = useCarga(
    curso && camara ? `codigos:${curso.id}:${firmaDeLista(curso)}` : null,
    () => codigosDelCurso(curso),
  )

  if (!curso || !mes) {
    return (
      <p className="text-sm text-slate-600">
        Conecta tus PDC en el paso 3: el cierre se hace por mes, y cada mes es un PDC.
      </p>
    )
  }

  const claveDe = (e) => claveEstudiante(e, curso)
  const notasCurso = notas?.[curso.id] ?? {}
  const confirmadoEl = cierres?.[curso.id]?.[mes.id]
  const paginas = mes.clases.flatMap((c) =>
    (c.productos ?? []).filter((p) => p.cuadernillo).map((p) => ({ clase: c, producto: p })),
  )
  const huecos = huecosDelMes({
    clases: mes.clases,
    curso,
    notasCurso,
    marcasCurso: marcas?.[curso.id],
    claveDe,
  })
  const conPendientes = huecos.filter((h) => h.notas.length || h.paginas.length)
  const porClase = pendientesPorClase({ clases: mes.clases, huecos })
  // Sin páginas de cuadernillo, la pestaña «Revisar» no tiene nada: se abre en lo que falta.
  const vistaReal = paginas.length ? vista : 'faltan'
  // Cómo terminó el PDC: la nota de cada uno sobre 100 (Ser, Saber y Hacer) y
  // quiénes quedan por debajo de 51, para reforzar en el siguiente PDC
  // (RM 0001/2026, Art. 50). Es lo que da sentido a evaluar por PDC.
  const resultado = curso.students.map((e) => ({
    nombre: e.name,
    nota: notaDelPdc(
      casillasDelRegistro({ notasCurso, clave: claveDe(e), clases: mes.clases }).promedio,
    ),
  }))
  const conNota = resultado.filter((r) => r.nota !== null)
  const reforzar = conNota.filter((r) => r.nota < APROBACION).sort((a, b) => a.nota - b.nota)
  const promedioPdc = conNota.length
    ? Math.round(conNota.reduce((t, r) => t + r.nota, 0) / conNota.length)
    : null

  const revisar = (estudiante, { clase, producto }, valor) =>
    onNotas(
      ponerNota(notas, {
        cursoId: curso.id,
        fecha: clase.fecha,
        clave: claveDe(estudiante),
        productoId: producto.id,
        valor,
      }),
    )

  const alEscanear = async (texto) => {
    const clave = leerQR(texto, codigos)
    const estudiante = curso.students.find((s) => claveDe(s) === clave)
    if (!estudiante) return 'Ese código no es de este curso.'
    setUltimo(clave)
    document
      .getElementById(`cierre-${clave}`)
      ?.scrollIntoView({ block: 'center', behavior: 'smooth' })
    return `${estudiante.name}: califica sus páginas, está resaltado.`
  }

  const confirmar = () => {
    onCierres((c) => ({
      ...c,
      [curso.id]: { ...(c?.[curso.id] ?? {}), [mes.id]: aISO(new Date()) },
    }))
    toast(
      `${mes.etiqueta} confirmado: sus promedios ya van al registro oficial.${
        reforzar.length ? ` ${reforzar.length} para reforzar en el siguiente PDC.` : ''
      }`,
      'exito',
    )
  }
  const reabrir = () =>
    onCierres((c) => {
      const delCurso = { ...(c?.[curso.id] ?? {}) }
      delete delCurso[mes.id]
      return { ...c, [curso.id]: delCurso }
    })

  return (
    <div className="space-y-3">
      <div className="grid gap-2 sm:grid-cols-2">
        <label className="text-xs font-medium text-slate-600">
          Curso
          <select
            value={curso.id}
            onChange={(event) => {
              setCursoId(event.target.value)
              setMesId('')
            }}
            className="mt-1 w-full rounded-lg border border-slate-300 bg-card px-3 py-2 text-sm text-slate-800"
          >
            {cursos.map((c) => (
              <option key={c.id} value={c.id}>
                {c.label}
              </option>
            ))}
          </select>
        </label>
        <label className="text-xs font-medium text-slate-600">
          PDC (mes)
          <select
            value={mes.id}
            onChange={(event) => setMesId(event.target.value)}
            className="mt-1 w-full rounded-lg border border-slate-300 bg-card px-3 py-2 text-sm text-slate-800"
          >
            {meses.map((m) => (
              <option key={m.id} value={m.id}>
                {m.etiqueta}
                {cierres?.[curso.id]?.[m.id] ? ' · confirmado' : ''}
              </option>
            ))}
          </select>
        </label>
      </div>

      {/* A la vista en las dos pestañas: dentro de «Lo que falta» no se encontraba. */}
      {onDescargarEvaluacion ? (
        <div className="flex flex-wrap items-center justify-between gap-2 rounded-xl border border-primary/30 bg-primary/5 px-3 py-2">
          <p className="text-xs text-slate-700">
            Para la última clase del mes: circuito, preguntas y planilla con nombres.
          </p>
          <button
            type="button"
            onClick={() => onDescargarEvaluacion(curso, mes)}
            className="rounded-lg bg-primary px-3 py-1.5 text-sm font-semibold text-white hover:bg-primary/90"
          >
            Evaluación de cierre (PDF)
          </button>
        </div>
      ) : null}

      {/* Dos botones que caben a lo ancho del celular: con el texto largo de antes
          cada uno ocupaba tres líneas. */}
      {paginas.length ? (
        <div className="grid grid-cols-2 gap-2" role="group" aria-label="Qué hacer en el cierre">
          {[
            ['revisar', '📒 Cuadernillos', paginas.length],
            ['faltan', '✅ Lo que falta', conPendientes.length],
          ].map(([id, texto, n]) => (
            <button
              key={id}
              type="button"
              aria-pressed={vistaReal === id}
              onClick={() => setVista(id)}
              className={`rounded-xl px-2 py-2 text-sm font-semibold ${
                vistaReal === id
                  ? 'bg-primary text-white'
                  : 'border border-border bg-card text-slate-600'
              }`}
            >
              {texto}
              <span
                className={`ml-1 text-xs ${vistaReal === id ? 'text-white/80' : 'text-slate-400'}`}
              >
                {n}
              </span>
            </button>
          ))}
        </div>
      ) : null}

      {vistaReal === 'revisar' ? (
        paginas.length === 0 ? (
          <p className="rounded-xl border border-border bg-card p-3 text-sm text-slate-600">
            Este mes no tiene páginas de cuadernillo: sus clases no tienen guía. La nota de Saber se
            pone en la pantalla de cada clase.
          </p>
        ) : (
          <>
            <p className="text-xs text-slate-600">
              Califica cada página del cuadernillo con 1, 2 o 3, como el recuadro «Revisado por mi
              maestro/a». Es la nota de Saber de esa clase. ¿No trajo el cuadernillo? Hazle una
              pregunta de salida oral sobre el tema y califícala igual, con 1, 2 o 3.
            </p>
            <button
              type="button"
              onClick={() => setCamara((v) => !v)}
              className="rounded-xl border border-border bg-card px-3 py-2 text-sm font-medium text-slate-700 hover:border-primary hover:text-primary"
            >
              {camara ? 'Cerrar la cámara' : 'Escanear la credencial de la portada'}
            </button>
            {camara ? (
              <div className="rounded-xl border border-border p-2">
                <CameraQR onScan={alEscanear} onClose={() => setCamara(false)} />
              </div>
            ) : null}
            <div className="max-h-[28rem] overflow-y-auto rounded-xl border border-border">
              {curso.students.map((estudiante, i) => {
                const clave = claveDe(estudiante)
                return (
                  <div
                    key={clave}
                    id={`cierre-${clave}`}
                    className={`border-b border-border px-2 py-2 text-sm last:border-0 ${
                      ultimo === clave ? 'bg-accent-soft' : ''
                    }`}
                  >
                    <p className="truncate font-medium text-slate-800">
                      <span className="mr-2 text-xs text-slate-400">{i + 1}</span>
                      {estudiante.name}
                    </p>
                    <div className="mt-1 flex flex-wrap gap-x-4 gap-y-1">
                      {paginas.map((pagina) => {
                        const valor =
                          notasCurso?.[pagina.clase.fecha]?.[clave]?.[pagina.producto.id]
                        const falto = ['F', 'L'].includes(
                          marcas?.[curso.id]?.[pagina.clase.fecha]?.[clave],
                        )
                        return (
                          <div key={pagina.producto.id} className="flex items-center gap-1">
                            <span className="w-14 text-xs text-slate-500">
                              Clase {pagina.clase.numero}
                              {falto ? ' (faltó)' : ''}
                            </span>
                            {['1', '2', '3'].map((n) => (
                              <button
                                key={n}
                                type="button"
                                aria-label={`Clase ${pagina.clase.numero} de ${estudiante.name}: ${n}`}
                                aria-pressed={valor === n}
                                onClick={() => revisar(estudiante, pagina, valor === n ? '' : n)}
                                className={`h-8 w-8 rounded-lg border text-xs font-semibold ${
                                  valor === n
                                    ? 'border-primary bg-primary text-white'
                                    : 'border-border text-slate-500 hover:border-primary hover:text-primary'
                                }`}
                              >
                                {n}
                              </button>
                            ))}
                          </div>
                        )
                      })}
                    </div>
                  </div>
                )
              })}
            </div>
          </>
        )
      ) : (
        <>
          {conPendientes.length === 0 ? (
            <p className="rounded-xl border border-success/40 bg-success/10 p-3 text-sm text-slate-700">
              Todo completo: cada estudiante tiene sus notas del PDC (las faltas no cuentan como
              pendiente).
            </p>
          ) : (
            <>
              {/* Por clase y con su botón: el maestro abre esa clase y completa a
                todos de una vez (pidió «completa lo que falta», 14-10-2026). */}
              <ul className="space-y-2">
                {porClase.map((c) => (
                  <li
                    key={c.fecha}
                    className="flex items-center justify-between gap-2 rounded-xl border border-amber-300/60 bg-amber-50 px-3 py-2"
                  >
                    <div className="min-w-0 text-sm">
                      <p className="font-semibold text-slate-800">
                        Clase {c.numero}{' '}
                        <span className="font-normal text-slate-500">
                          · {c.fecha.split('-').reverse().slice(0, 2).join('/')}
                        </span>
                      </p>
                      <p className="text-xs text-slate-600">
                        {[
                          c.notas.length ? `${c.notas.length} sin nota` : '',
                          c.paginas.length ? `${c.paginas.length} cuadernillo(s) sin revisar` : '',
                        ]
                          .filter(Boolean)
                          .join(' · ')}
                      </p>
                    </div>
                    <div className="flex shrink-0 flex-col gap-1">
                      {c.notas.length && onPonerNotas ? (
                        <button
                          type="button"
                          onClick={() => onPonerNotas(curso, c.fecha)}
                          className="rounded-lg bg-primary px-3 py-1.5 text-xs font-semibold text-white hover:bg-primary-dark"
                        >
                          Poner notas
                        </button>
                      ) : null}
                      {c.paginas.length ? (
                        <button
                          type="button"
                          onClick={() => setVista('revisar')}
                          className="rounded-lg border border-primary/40 bg-card px-3 py-1.5 text-xs font-semibold text-primary"
                        >
                          Revisar
                        </button>
                      ) : null}
                    </div>
                  </li>
                ))}
              </ul>
              <details className="rounded-xl border border-border">
                <summary className="cursor-pointer px-3 py-2 text-sm font-medium text-slate-700">
                  Ver por estudiante ({conPendientes.length})
                </summary>
                <div className="max-h-80 overflow-y-auto border-t border-border">
                  {conPendientes.map((h) => (
                    <div
                      key={h.clave}
                      className="border-b border-border px-3 py-2 text-sm last:border-0"
                    >
                      <p className="font-medium text-slate-800">{h.estudiante.name}</p>
                      <p className="text-xs text-slate-600">
                        {[
                          h.notas.length ? `${h.notas.length} nota(s) sin poner` : '',
                          h.paginas.length
                            ? `cuadernillo sin revisar: clase ${h.paginas.join(', ')}`
                            : '',
                          h.faltas ? `${h.faltas} falta(s)` : '',
                        ]
                          .filter(Boolean)
                          .join(' · ')}
                      </p>
                    </div>
                  ))}
                </div>
              </details>
            </>
          )}
          <div className="rounded-xl border border-border bg-card p-3">
            <p className="text-sm font-semibold text-slate-800">
              Resultado del {mes.etiqueta.split(' · ')[0]}
              {promedioPdc !== null ? (
                <span className="font-normal text-slate-500">
                  {' '}
                  · promedio del curso {promedioPdc} · {conNota.length} de {resultado.length} con
                  nota
                </span>
              ) : null}
            </p>
            {conNota.length === 0 ? (
              <p className="mt-1 text-xs text-slate-500">
                Todavía no hay notas de Ser, Saber y Hacer en este PDC.
              </p>
            ) : reforzar.length ? (
              <p className="mt-1 text-xs text-slate-700">
                <strong className="text-danger">
                  Reforzar en el siguiente PDC ({reforzar.length}):
                </strong>{' '}
                {reforzar.map((r) => `${r.nombre} (${r.nota})`).join(' · ')}
              </p>
            ) : (
              <p className="mt-1 text-xs text-success">
                Nadie por debajo de {APROBACION} en este PDC.
              </p>
            )}
          </div>
          <p className="text-xs text-slate-600">
            Al confirmar, los promedios de este PDC pasan a las casillas del registro oficial (una
            por criterio del PDC). Lo que quede sin nota no baja el promedio: en blanco no es cero.
          </p>
          <div className="flex flex-wrap gap-2">
            {confirmadoEl ? (
              <>
                <span className="rounded-xl bg-success/10 px-3 py-2 text-sm font-semibold text-success">
                  Confirmado el {confirmadoEl.split('-').reverse().join('/')}
                </span>
                <button
                  type="button"
                  onClick={reabrir}
                  className="rounded-xl border border-border bg-card px-3 py-2 text-sm font-medium text-slate-700 hover:border-primary"
                >
                  Reabrir el PDC
                </button>
              </>
            ) : (
              <button
                type="button"
                onClick={confirmar}
                className="rounded-xl bg-primary px-4 py-2 text-sm font-semibold text-white hover:bg-primary-dark"
              >
                Confirmar {mes.etiqueta}
              </button>
            )}
            <button
              type="button"
              onClick={() => onDescargarDetallado(curso)}
              className="rounded-xl border border-border bg-card px-3 py-2 text-sm font-medium text-slate-700 hover:border-primary hover:text-primary"
            >
              Registro detallado (PDF)
            </button>
            {onDescargarRespaldo ? (
              <button
                type="button"
                onClick={() => onDescargarRespaldo(curso, mes.periodoId)}
                className="rounded-xl border border-border bg-card px-3 py-2 text-sm font-medium text-slate-700 hover:border-primary hover:text-primary"
              >
                📦 Respaldo del trimestre (.zip)
              </button>
            ) : null}
          </div>
        </>
      )}
    </div>
  )
}
