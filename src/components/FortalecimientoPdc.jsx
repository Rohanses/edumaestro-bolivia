import { useState } from 'react'
import Modal from './ui/Modal.jsx'
import {
  ESTACIONES,
  MAX_POR_MATERIA,
  agregarFortalecimiento,
  cargarBanco,
  cuantosDe,
  estacionesDe,
  fortalecimientoParaPdc,
  materiasDelPdc,
  objetivosDe,
  objetivoPorId,
  quitarFortalecimiento,
  relacionadosConAvance,
  rotuloFortalecimiento,
} from '../lib/bancoFortalecimiento.js'
import {
  AVISO_TRANSVERSAL,
  CAPACIDADES,
  cargarTransversal,
  rotuloTransversal,
  tieneTransversal,
  transversalParaPdc,
} from '../lib/bancoTransversal.js'

/**
 * «Añadir actividades de fortalecimiento», debajo de «Armar mi plan» (pedido
 * del usuario, 15-10-2026). Va en su propio apartado del PDC; no toca las
 * semanas ni las adaptaciones curriculares. Dos caminos según la materia:
 * - Inicial, Lenguaje, Matemática, Naturales y Sociales: tema del PDC →
 *   capacidad a fortalecer → las 3 actividades del banco transversal escritas
 *   con ese tema (lib/bancoTransversal.js, documento del usuario 15-10-2026).
 * - Las demás: objetivo concreto → actividades por estaciones
 *   (lib/bancoFortalecimiento.js).
 */
export default function FortalecimientoPdc({ datos, areas = [], valor = [], onChange }) {
  const materias = materiasDelPdc({ nivel: datos?.nivel, areas })
  const conBanco = materias.filter((m) => m.clave)
  const [abierto, setAbierto] = useState(false)
  const [clave, setClave] = useState(null)
  const [id, setId] = useState(null)
  // El banco llega al abrir la ventana (lib/bancoFortalecimiento.js).
  const [listo, setListo] = useState(false)
  // Camino transversal: el tema elegido ('' = los ejemplos del banco) y la capacidad.
  const [tema, setTema] = useState(null)
  const [cap, setCap] = useState(null)

  // Sin banco para ninguna materia del PDC (Secundaria, por ahora), el botón
  // no promete nada que no pueda dar.
  if (!conBanco.length) return null

  const abrir = () => {
    setClave(conBanco.length === 1 ? conBanco[0].clave : null)
    setId(null)
    setTema(null)
    setCap(null)
    setAbierto(true)
    Promise.all([cargarBanco(), cargarTransversal()]).then(() => setListo(true))
  }
  // Los temas que el PDC avanza en esa materia (en Inicial, todos los campos).
  const temas = areas
    .filter((a) => clave === 'ini' || materias.find((m) => m.area === a?.area)?.clave === clave)
    .flatMap((a) => (a?.semanas ?? []).map((s) => s?.contenido?.titulo))
  const relacionados = clave
    ? relacionadosConAvance({ clave, grado: datos?.grado, trimestre: datos?.trimestre, temas })
    : new Set()
  // Los relacionados con el avance van arriba, en su propio grupo: en Matemática
  // de 3.° el de «La adición» es de 2.° y, abajo de la lista, nadie lo vería.
  const porGrado = clave ? objetivosDe({ clave, grado: datos?.grado }) : []
  const delAvance = porGrado.flatMap((g) => g.items).filter((o) => relacionados.has(o.id))
  const grupos = [
    ...(delAvance.length ? [{ clave: 'avance', titulo: '★ Con lo que avanzas en este PDC', items: delAvance }] : []),
    ...porGrado.map((g, gi) => ({
      clave: g.grado,
      titulo:
        clave === 'ini' && !delAvance.length
          ? null
          : clave === 'ini'
            ? 'Los demás'
            : gi === 0
              ? `De ${g.grado}.° (este grado)`
              : `De ${g.grado}.° (si arrastran rezago)`,
      items: g.items.filter((o) => !relacionados.has(o.id)),
    })),
  ].filter((g) => g.items.length)
  const transversal = !!clave && tieneTransversal(clave)
  const temasUnicos = [...new Set(temas.map((t) => String(t ?? '').trim()).filter(Boolean))]
  const materiaNombre = materias.find((m) => m.clave === clave)?.area ?? ''
  const propuesta =
    transversal && listo && tema !== null && cap
      ? transversalParaPdc({ clave, materia: materiaNombre, grado: datos?.grado, capacidad: cap, tema })
      : null
  const elegido = !transversal && clave && id ? objetivoPorId(clave, id) : null
  const yaEsta = (oid) => valor.some((x) => x.id === oid)
  const nuevo = propuesta ?? (elegido ? fortalecimientoParaPdc({ clave, id }) : null)
  const lleno = clave && cuantosDe(valor, clave) >= MAX_POR_MATERIA

  return (
    <div id="sec-fortalecimiento" className="rounded-2xl border border-border bg-card p-3">
      <button
        type="button"
        onClick={abrir}
        className="w-full rounded-xl border border-primary/40 bg-card px-4 py-2.5 text-sm font-semibold text-primary hover:bg-primary/5"
      >
        🧭 Añadir actividades de fortalecimiento
      </button>
      <p className="mt-1.5 text-center text-xs text-slate-500">
        Para practicar lo que al curso aún le cuesta, dentro del tema que avanzas. Van en un
        apartado propio del PDC (RM 0001/2026, Art. 50).
      </p>

      {valor.length ? (
        <ul className="mt-2 space-y-1.5">
          {valor.map((f) => (
            <li
              key={f.id}
              className="flex items-start justify-between gap-2 rounded-lg bg-primary/5 px-3 py-2 text-xs text-slate-700"
            >
              <span>
                {f.tipo === 'transversal' ? (
                  <>
                    <span className="font-semibold">{rotuloTransversal(f)}:</span>{' '}
                    {f.tema || 'ejemplos del banco'}
                  </>
                ) : (
                  <>
                    <span className="font-semibold">{rotuloFortalecimiento(f)}:</span> {f.objetivo}
                  </>
                )}
              </span>
              <button
                type="button"
                onClick={() => onChange?.(quitarFortalecimiento(valor, f.id))}
                className="shrink-0 underline text-slate-500"
              >
                Quitar
              </button>
            </li>
          ))}
        </ul>
      ) : null}

      <Modal
        open={abierto}
        onClose={() => setAbierto(false)}
        title="🧭 Actividades de fortalecimiento"
        size="lg"
        footer={
          nuevo ? (
            <div className="flex justify-end gap-2">
              <button
                type="button"
                onClick={() => {
                  setId(null)
                  setCap(null)
                }}
                className="rounded-lg border border-border px-4 py-2 text-sm text-slate-600"
              >
                Elegir otro
              </button>
              <button
                type="button"
                disabled={yaEsta(nuevo.id) || lleno}
                onClick={() => {
                  onChange?.(agregarFortalecimiento(valor, nuevo))
                  setAbierto(false)
                }}
                className="rounded-lg bg-primary px-4 py-2 text-sm font-semibold text-white disabled:opacity-50"
              >
                {yaEsta(nuevo.id)
                  ? 'Ya está en tu PDC'
                  : lleno
                    ? `Ya tienes ${MAX_POR_MATERIA} de esta materia`
                    : 'Añadir a mi PDC'}
              </button>
            </div>
          ) : null
        }
      >
        <p className="text-xs font-semibold text-slate-600">1. Materia</p>
        <div className="mt-1.5 flex flex-wrap gap-1.5">
          {materias.map((m) => (
            <button
              key={m.area}
              type="button"
              disabled={!m.clave}
              aria-pressed={clave === m.clave && !!m.clave}
              onClick={() => {
                setClave(m.clave)
                setId(null)
                setTema(null)
                setCap(null)
              }}
              className={`rounded-full border px-3 py-1.5 text-xs ${
                clave === m.clave && m.clave
                  ? 'border-primary bg-primary text-white'
                  : 'border-border bg-card text-slate-700'
              } disabled:opacity-50`}
            >
              {m.area}
              {m.clave ? '' : ' · pronto'}
            </button>
          ))}
        </div>

        {clave && !listo ? <p className="mt-4 text-xs text-slate-500">Cargando los objetivos…</p> : null}

        {transversal && listo ? (
          <>
            <p className="mt-4 text-xs font-semibold text-slate-600">2. Tema que estás avanzando</p>
            <p className="mt-0.5 text-[11px] text-slate-500">
              La capacidad se practica dentro de este tema: fortalecer sin dejar de avanzar.
            </p>
            <div className="mt-1.5 flex flex-wrap gap-1.5">
              {temasUnicos.map((t) => (
                <button
                  key={t}
                  type="button"
                  aria-pressed={tema === t}
                  onClick={() => setTema(t)}
                  className={`rounded-lg border px-3 py-1.5 text-left text-xs ${
                    tema === t ? 'border-primary bg-primary text-white' : 'border-border bg-card text-slate-700'
                  }`}
                >
                  {t}
                </button>
              ))}
              <button
                type="button"
                aria-pressed={tema === ''}
                onClick={() => setTema('')}
                className={`rounded-lg border px-3 py-1.5 text-xs ${
                  tema === '' ? 'border-primary bg-primary text-white' : 'border-dashed border-border bg-card text-slate-500'
                }`}
              >
                {temasUnicos.length ? 'Otro: los ejemplos del banco' : 'Sin temas todavía: usar los ejemplos del banco'}
              </button>
            </div>

            {tema !== null ? (
              <>
                <p className="mt-4 text-xs font-semibold text-slate-600">3. Capacidad que el curso necesita fortalecer</p>
                <div className="mt-1.5 grid gap-1.5">
                  {CAPACIDADES.map((c) => (
                    <button
                      key={c.id}
                      type="button"
                      aria-pressed={cap === c.id}
                      onClick={() => setCap(c.id)}
                      className={`rounded-lg border px-3 py-2 text-left text-sm ${
                        cap === c.id ? 'border-primary bg-primary/10 text-slate-900' : 'border-border bg-card text-slate-800'
                      }`}
                    >
                      <span className="font-medium">{c.nombre}</span>
                      <span className="block text-[11px] text-slate-500">{clave === 'ini' ? c.ini : c.pri}</span>
                    </button>
                  ))}
                </div>
              </>
            ) : null}

            {propuesta ? (
              <div className="mt-4 space-y-2">
                <p className="text-xs font-semibold text-slate-600">4. Así sale en tu PDC y le llega a la familia</p>
                {propuesta.actividades.map((a) => (
                  <div key={a.id} className="rounded-lg border border-border px-3 py-2 text-sm text-slate-700">
                    <p className="text-[11px] font-semibold uppercase tracking-wide text-slate-500">
                      {a.momento} · {a.apoyo} · {a.duracion}
                    </p>
                    <p className="font-medium text-slate-800">{a.titulo}</p>
                    <p className="text-xs">{a.pasos}</p>
                    <p className="mt-1 text-[11px] text-slate-500">
                      <span className="font-semibold">Materiales:</span> {a.materiales}{' '}
                      <span className="font-semibold">Evidencia:</span> {a.evidencia}
                    </p>
                  </div>
                ))}
                <p className="text-[11px] text-slate-500">{AVISO_TRANSVERSAL}</p>
              </div>
            ) : null}
          </>
        ) : null}

        {!transversal && clave && listo && !elegido ? (
          <>
            <p className="mt-4 text-xs font-semibold text-slate-600">2. Objetivo de fortalecimiento</p>
            <p className="mt-0.5 text-[11px] text-slate-500">
              {relacionados.size
                ? '★ = se relaciona con lo que avanzas en este PDC. Puedes elegir cualquiera.'
                : 'Elige el que tu evaluación mostró que el curso aún no logra.'}{' '}
              Lo recomendable es 1 por materia en cada PDC, 2 si hay mucho rezago.
            </p>
            {grupos.map((g) => (
              <div key={g.clave} className="mt-2">
                {g.titulo ? (
                  <p className="text-[11px] font-medium uppercase tracking-wide text-slate-500">{g.titulo}</p>
                ) : null}
                <ul className="mt-1 space-y-1">
                  {g.items.map((o) => (
                    <li key={o.id}>
                      <button
                        type="button"
                        onClick={() => setId(o.id)}
                        className="w-full rounded-lg border border-border bg-card px-3 py-2 text-left text-sm text-slate-800 hover:border-primary/50"
                      >
                        <span className="block text-[11px] text-slate-500">
                          {g.clave === 'avance' && clave !== 'ini' ? `${o.grado}.° · ` : ''}
                          {o.dominio}
                          {o.trimestre ? ` · ${['1.er', '2.º', '3.er'][o.trimestre - 1]} trimestre` : ''}
                        </span>
                        {o.objetivo}
                        {yaEsta(o.id) ? <span className="ml-1 text-xs text-success">✓ en tu PDC</span> : null}
                      </button>
                    </li>
                  ))}
                </ul>
              </div>
            ))}
          </>
        ) : null}

        {elegido ? (
          <div className="mt-4 space-y-2">
            <p className="text-xs font-semibold text-slate-600">3. Así sale en tu PDC</p>
            <div className="rounded-lg bg-primary/5 px-3 py-2 text-sm text-slate-800">
              <p className="text-[11px] text-slate-500">{elegido.dominio}</p>
              <p className="font-semibold">{elegido.objetivo}</p>
              <p className="mt-1 text-xs">Propósito: {elegido.proposito}</p>
            </div>
            {estacionesDe(clave).map((k) => (
              <div key={k} className="rounded-lg border border-border px-3 py-2 text-sm text-slate-700">
                <p className="text-[11px] font-semibold uppercase tracking-wide text-slate-500">
                  {ESTACIONES[k]}
                </p>
                <p className="font-medium text-slate-800">{elegido.estaciones[k].titulo}</p>
                <p className="text-xs">{elegido.estaciones[k].actividad}</p>
              </div>
            ))}
            <p className="text-xs text-slate-600">
              <span className="font-semibold">Cómo verificas al cierre:</span> {elegido.verificacion}
            </p>
          </div>
        ) : null}
      </Modal>
    </div>
  )
}
