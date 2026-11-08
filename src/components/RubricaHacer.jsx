import { useState } from 'react'
import Modal from './ui/Modal.jsx'
import { useToast } from './ui/Toast.jsx'
import {
  MAX_CRITERIOS,
  MAX_PUNTOS_CRITERIO,
  NIVELES,
  PLANTILLAS_RUBRICA,
  crearTrabajoConRubrica,
  criterioVacio,
  pts,
  puntosDeNivel,
  rubricaDesde,
  rubricaLista,
  totalRubrica,
} from '../lib/rubricas.js'

const input = 'rounded-lg border border-slate-300 bg-card px-3 py-2 text-sm'
const chip = (activo) =>
  `rounded-full px-3 py-1.5 text-sm ${
    activo ? 'bg-primary font-semibold text-white' : 'border border-border bg-card text-slate-700'
  }`
const ddmm = (iso) => (iso ? `${iso.slice(8, 10)}/${iso.slice(5, 7)}` : '')

/** La clase que trae marcada: la próxima desde hoy (el trabajo se hace después). */
function proximaClase(fechas, hoy) {
  if (!fechas.length) return hoy
  return fechas.find((f) => f >= hoy) ?? fechas[fechas.length - 1]
}

/**
 * «📋 Rúbrica para el Hacer» (parte 3c): elige una rúbrica lista (maqueta,
 * exposición…), la ajusta, la imprime con una planilla por curso y crea el
 * trabajo de Hacer con puntaje en esos cursos (lib/rubricas.js).
 */
export default function RubricaHacer({
  abierto,
  onVolver,
  cursos,
  fechasDe,
  hoy,
  trabajos,
  onTrabajos,
  config,
  onCreado,
}) {
  const { toast } = useToast()
  const [rubrica, setRubrica] = useState(() => rubricaDesde(PLANTILLAS_RUBRICA[0].id))
  const [abiertoCriterio, setAbiertoCriterio] = useState(null)
  const [elegidos, setElegidos] = useState([cursos[0]?.id].filter(Boolean))
  const [fechas, setFechas] = useState({})
  const [imprimiendo, setImprimiendo] = useState(false)
  const lista = rubricaLista(rubrica)
  const total = totalRubrica(rubrica)
  const elegidosEnOrden = cursos.filter((c) => elegidos.includes(c.id))
  const fechaDe = (c) => fechas[c.id] || proximaClase(fechasDe?.(c) ?? [], hoy)

  const cambiarCriterio = (i, cambios) =>
    setRubrica((r) => ({
      ...r,
      criterios: r.criterios.map((c, k) => (k === i ? { ...c, ...cambios } : c)),
    }))

  async function imprimir() {
    setImprimiendo(true)
    try {
      const [{ crearRubricaPdf }, { descargarArchivo }] = await Promise.all([
        import('../lib/rubricasPdf.js'),
        import('../lib/descargarArchivo.js'),
      ])
      const doc = await crearRubricaPdf({ rubrica, cursos: elegidosEnOrden, config })
      descargarArchivo(doc.output('blob'), `Rubrica - ${rubrica.titulo.trim()}.pdf`)
    } catch (e) {
      toast(`No se pudo armar el PDF: ${e.message}`, 'error')
    } finally {
      setImprimiendo(false)
    }
  }

  function crear() {
    const r = crearTrabajoConRubrica(
      trabajos,
      elegidosEnOrden.map((c) => ({ cursoId: c.id, fecha: fechaDe(c) })),
      rubrica,
    )
    if (!r) {
      toast('Revisa la rúbrica y elige al menos un curso.', 'error')
      return
    }
    onTrabajos(r.trabajos)
    toast(
      `Trabajo de Hacer «${rubrica.titulo.trim()}» creado sobre ${total} en ${r.creados.length} ${
        r.creados.length === 1 ? 'curso' : 'cursos'
      }. Califícalo tocando L, EP o I.`,
    )
    if (onCreado) onCreado(r.creados[0])
    else onVolver()
  }

  return (
    <Modal open={abierto} onClose={onVolver} title="📋 Rúbrica para el Hacer" size="lg">
      <div className="space-y-3">
        <p className="text-xs text-slate-500">
          Dice antes qué vas a mirar y cuánto vale cada cosa. Muéstrala al curso, márcala en el aula
          con la planilla y la nota entra al Hacer de la clase.
        </p>
        <div className="flex flex-wrap gap-1.5" role="group" aria-label="Rúbricas listas">
          {PLANTILLAS_RUBRICA.map((p) => (
            <button
              key={p.id}
              type="button"
              aria-pressed={rubrica.plantilla === p.id}
              onClick={() => {
                setRubrica(rubricaDesde(p.id))
                setAbiertoCriterio(null)
              }}
              className={chip(rubrica.plantilla === p.id)}
            >
              {p.titulo.split(' (')[0]}
            </button>
          ))}
        </div>

        <label className="block space-y-1 text-sm text-slate-700">
          <span className="font-semibold">Nombre del trabajo</span>
          <input
            aria-label="Nombre del trabajo"
            value={rubrica.titulo}
            onChange={(e) => setRubrica((r) => ({ ...r, titulo: e.target.value }))}
            className={`${input} w-full`}
          />
        </label>

        <ol className="space-y-2">
          {rubrica.criterios.map((c, i) => (
            <li key={i} className="rounded-xl border border-border p-2">
              <div className="flex items-center gap-2">
                <input
                  aria-label={`Criterio ${i + 1}`}
                  placeholder="Qué se mira"
                  value={c.texto}
                  onChange={(e) => cambiarCriterio(i, { texto: e.target.value })}
                  className={`${input} min-w-0 flex-1 py-1.5`}
                />
                <select
                  aria-label={`Puntos del criterio ${i + 1}`}
                  value={c.puntos}
                  onChange={(e) => cambiarCriterio(i, { puntos: Number(e.target.value) })}
                  className="rounded-md border border-border bg-card px-1 py-1.5 text-xs text-slate-600"
                >
                  {Array.from({ length: MAX_PUNTOS_CRITERIO }, (_, k) => k + 1).map((v) => (
                    <option key={v} value={v}>
                      {v} {v === 1 ? 'pto' : 'ptos'}
                    </option>
                  ))}
                </select>
              </div>
              <div className="mt-1 flex items-center gap-3 text-xs">
                <button
                  type="button"
                  onClick={() => setAbiertoCriterio(abiertoCriterio === i ? null : i)}
                  className="font-semibold text-primary"
                >
                  {abiertoCriterio === i ? 'Ocultar niveles' : 'Ver niveles'}
                </button>
                {rubrica.criterios.length > 1 ? (
                  <button
                    type="button"
                    onClick={() =>
                      setRubrica((r) => ({
                        ...r,
                        criterios: r.criterios.filter((_, k) => k !== i),
                      }))
                    }
                    className="text-slate-500"
                  >
                    Quitar
                  </button>
                ) : null}
              </div>
              {abiertoCriterio === i ? (
                <div className="mt-2 space-y-1.5">
                  {NIVELES.map((n) => (
                    <label key={n.id} className="block text-xs text-slate-600">
                      <span className="font-semibold">
                        {n.etiqueta} · {pts(puntosDeNivel(c.puntos, n.id))}
                      </span>
                      <textarea
                        aria-label={`${n.etiqueta} en el criterio ${i + 1}`}
                        rows={2}
                        value={c.niveles?.[n.id] ?? ''}
                        onChange={(e) =>
                          cambiarCriterio(i, { niveles: { ...c.niveles, [n.id]: e.target.value } })
                        }
                        className={`${input} mt-0.5 w-full resize-y py-1.5`}
                      />
                    </label>
                  ))}
                </div>
              ) : null}
            </li>
          ))}
        </ol>
        <div className="flex items-center justify-between text-sm">
          {rubrica.criterios.length < MAX_CRITERIOS ? (
            <button
              type="button"
              onClick={() =>
                setRubrica((r) => ({ ...r, criterios: [...r.criterios, criterioVacio()] }))
              }
              className="font-semibold text-primary"
            >
              ➕ Agregar criterio
            </button>
          ) : (
            <span />
          )}
          <span className="font-semibold text-slate-700">Sobre {total} puntos</span>
        </div>

        <div className="space-y-1">
          <p className="text-sm font-semibold text-slate-700">¿En qué cursos?</p>
          <div className="flex flex-wrap gap-1.5" role="group" aria-label="Cursos de la rúbrica">
            {cursos.map((c) => (
              <button
                key={c.id}
                type="button"
                aria-pressed={elegidos.includes(c.id)}
                onClick={() =>
                  setElegidos((e) =>
                    e.includes(c.id) ? e.filter((x) => x !== c.id) : [...e, c.id],
                  )
                }
                className={chip(elegidos.includes(c.id))}
              >
                {elegidos.includes(c.id) ? '✓ ' : ''}
                {c.label}
              </button>
            ))}
          </div>
          {elegidosEnOrden.map((c) => {
            const lista = fechasDe?.(c) ?? []
            return (
              <label key={c.id} className="flex items-center gap-2 text-sm text-slate-700">
                <span className="w-24 shrink-0">{c.label}</span>
                {lista.length ? (
                  <select
                    aria-label={`Clase de ${c.label}`}
                    value={fechaDe(c)}
                    onChange={(e) => setFechas((f) => ({ ...f, [c.id]: e.target.value }))}
                    className={`${input} min-w-0 flex-1 py-1.5`}
                  >
                    {lista.map((f) => (
                      <option key={f} value={f}>
                        {ddmm(f)}
                        {f === hoy ? ' · hoy' : ''}
                      </option>
                    ))}
                  </select>
                ) : (
                  <input
                    type="date"
                    aria-label={`Clase de ${c.label}`}
                    value={fechaDe(c)}
                    onChange={(e) => setFechas((f) => ({ ...f, [c.id]: e.target.value }))}
                    className={`${input} min-w-0 flex-1 py-1.5`}
                  />
                )}
              </label>
            )
          })}
        </div>

        <div className="grid gap-2 sm:grid-cols-2">
          <button
            type="button"
            disabled={!lista || imprimiendo}
            onClick={imprimir}
            className="rounded-xl border border-primary/40 bg-card px-4 py-2.5 text-sm font-semibold text-primary disabled:opacity-50"
          >
            {imprimiendo ? 'Armando el PDF…' : '🖨️ Imprimir rúbrica y planillas'}
          </button>
          <button
            type="button"
            disabled={!lista || !elegidosEnOrden.length}
            onClick={crear}
            className="rounded-xl bg-primary px-4 py-2.5 text-sm font-semibold text-white disabled:opacity-50"
          >
            Crear el trabajo de Hacer →
          </button>
        </div>
        {!lista ? <p className="text-xs text-danger">Cada criterio necesita su nombre.</p> : null}
        <button type="button" onClick={onVolver} className="text-sm font-semibold text-slate-600">
          ← Volver a Evaluaciones
        </button>
      </div>
    </Modal>
  )
}
