import { useState } from 'react'
import Modal from './ui/Modal.jsx'
import { track } from '../lib/analytics.js'
import {
  CUANDO,
  MOMENTOS_ESTRATEGIA,
  actividadesEstrategia,
  aprendizajePorId,
  claveMateriaEstrategia,
  nombreAreaAprendizaje,
  nombreMomento,
  opcionesPara,
} from '../lib/estrategiaEnMateria.js'
import { NORMA } from '../lib/normaVigente.js'

/**
 * «Trabajar la Estrategia Nacional desde tu materia» (pedido del usuario,
 * 18-10-2026). Debajo de «Armar mi plan»: el maestro elige la materia, un
 * aprendizaje fundamental de Matemática o Lenguaje, el momento y las semanas,
 * y el PDC lleva la actividad dentro de ese momento y el criterio aparte. No
 * hace falta el Cuaderno. La lógica y el porqué, en lib/estrategiaEnMateria.js.
 */
export default function EstrategiaEnMateria({ datos, areas = [], onChangeAreas }) {
  const materias = areas
    .map((a, i) => ({
      i,
      area: a?.area,
      clave: claveMateriaEstrategia({ nivel: datos?.nivel, area: a?.area, grado: datos?.grado }),
    }))
    .filter((m) => m.clave)
  const [abierto, setAbierto] = useState(false)
  const [indice, setIndice] = useState(null)
  const [id, setId] = useState(null)
  const [momento, setMomento] = useState('practica')
  const [cuando, setCuando] = useState('todas')
  const [verDemas, setVerDemas] = useState(false)

  if (!materias.length) return null

  const elegirMateria = (i) => {
    const est = areas[i]?.estrategia
    setIndice(i)
    setId(est?.id ?? null)
    setMomento(est?.momento ?? 'practica')
    setCuando(est?.semanas?.length === 2 ? 'alternas' : 'todas')
    setVerDemas(false)
  }
  const abrir = (i = materias.length === 1 ? materias[0].i : null) => {
    if (i == null) {
      setIndice(null)
      setId(null)
    } else elegirMateria(i)
    setAbierto(true)
    track('estrategia_abierta', { nivel: datos?.nivel })
  }
  const guardar = (valor) =>
    onChangeAreas?.(areas.map((a, j) => (j === indice ? { ...a, estrategia: valor } : a)))
  const quitar = (i) =>
    onChangeAreas?.(
      areas.map((a, j) => {
        if (j !== i) return a
        const { estrategia: _fuera, ...resto } = a
        return resto
      }),
    )

  const materia = materias.find((m) => m.i === indice)
  const area = materia ? areas[indice] : null
  const opciones = materia ? opcionesPara({ clave: materia.clave, grado: datos?.grado }) : null
  const temas = [0, 1, 2, 3].map((k) => area?.semanas?.[k]?.contenido?.titulo ?? '')
  const vista = materia && id ? actividadesEstrategia({ clave: materia.clave, id, temas }) : null
  const semanas = CUANDO[cuando]
  const conEstrategia = materias.filter((m) => areas[m.i]?.estrategia?.id)

  return (
    <div id="sec-estrategia" className="rounded-2xl border border-border bg-card p-3">
      <button
        type="button"
        onClick={() => abrir()}
        className="w-full rounded-xl border-2 border-dashed border-primary/50 bg-primary/5 px-4 py-2.5 text-sm font-semibold text-primary hover:bg-primary/10"
      >
        🎯 Trabajar la Estrategia Nacional desde tu materia
      </button>
      <p className="mt-1.5 text-center text-xs text-slate-500">
        Una actividad por semana que refuerza un aprendizaje fundamental de Matemática o Lenguaje,
        desde tu tema. No necesitas el Cuaderno.
      </p>

      {conEstrategia.length ? (
        <ul className="mt-2 space-y-1.5">
          {conEstrategia.map((m) => {
            const est = areas[m.i].estrategia
            const a = aprendizajePorId(est.id)
            return (
              <li
                key={m.i}
                className="flex items-start justify-between gap-2 rounded-lg bg-primary/5 px-3 py-2 text-xs text-slate-700"
              >
                <button type="button" onClick={() => abrir(m.i)} className="text-left">
                  <span className="font-semibold">{m.area}:</span> {a?.texto}{' '}
                  <span className="text-slate-500">
                    · {nombreMomento(est.momento)} ·{' '}
                    {est.semanas?.length === 2 ? 'semanas 1 y 3' : 'las 4 semanas'}
                  </span>
                </button>
                <button
                  type="button"
                  onClick={() => quitar(m.i)}
                  className="shrink-0 underline text-slate-500"
                >
                  Quitar
                </button>
              </li>
            )
          })}
        </ul>
      ) : null}

      <Modal
        open={abierto}
        onClose={() => setAbierto(false)}
        title="🎯 Estrategia Nacional desde tu materia"
        size="lg"
        footer={
          vista ? (
            <div className="flex justify-end gap-2">
              {area?.estrategia?.id ? (
                <button
                  type="button"
                  onClick={() => {
                    quitar(indice)
                    setAbierto(false)
                  }}
                  className="rounded-lg border border-border px-4 py-2 text-sm text-slate-600"
                >
                  Quitar
                </button>
              ) : null}
              <button
                type="button"
                onClick={() => {
                  guardar({ id, momento, semanas })
                  track('estrategia_anadida', { area: materia.clave, id, momento })
                  setAbierto(false)
                }}
                className="rounded-lg bg-primary px-4 py-2 text-sm font-semibold text-white"
              >
                {area?.estrategia?.id ? 'Guardar cambios' : 'Añadir a mi PDC'}
              </button>
            </div>
          ) : null
        }
      >
        {materias.length > 1 ? (
          <>
            <p className="text-xs font-semibold text-slate-600">1. Materia</p>
            <div className="mt-1.5 flex flex-wrap gap-1.5">
              {materias.map((m) => (
                <button
                  key={m.i}
                  type="button"
                  aria-pressed={indice === m.i}
                  onClick={() => elegirMateria(m.i)}
                  className={`rounded-full border px-3 py-1.5 text-xs ${
                    indice === m.i
                      ? 'border-primary bg-primary text-white'
                      : 'border-border bg-card text-slate-700'
                  }`}
                >
                  {m.area}
                  {areas[m.i]?.estrategia?.id ? ' ✓' : ''}
                </button>
              ))}
            </div>
          </>
        ) : null}

        {opciones ? (
          <>
            <p className="mt-4 text-xs font-semibold text-slate-600">
              {materias.length > 1 ? '2. ' : ''}¿Qué aprendizaje fundamental refuerzas?
            </p>
            <p className="mt-0.5 text-[11px] text-slate-500">
              Son los del Anexo 1 de la Estrategia Nacional para {opciones.encajan[0]?.grado ?? ''}
              .°. Elige el que tu curso todavía no logra.
            </p>
            {opciones.encajan.length ? (
              <>
                <p className="mt-2 text-[11px] font-medium uppercase tracking-wide text-slate-500">
                  ★ Encajan con {materia.area}
                </p>
                <ul className="mt-1 space-y-1">
                  {opciones.encajan.map((a) => (
                    <OpcionAprendizaje key={a.id} a={a} elegido={id === a.id} onElegir={setId} />
                  ))}
                </ul>
              </>
            ) : null}
            <button
              type="button"
              onClick={() => setVerDemas(!verDemas)}
              aria-expanded={verDemas}
              className="mt-2 text-xs text-primary underline"
            >
              {verDemas
                ? 'Ocultar los demás'
                : `Ver los demás aprendizajes (${opciones.demas.length})`}
            </button>
            {verDemas ? (
              <ul className="mt-1 space-y-1">
                {opciones.demas.map((a) => (
                  <OpcionAprendizaje key={a.id} a={a} elegido={id === a.id} onElegir={setId} />
                ))}
              </ul>
            ) : null}
          </>
        ) : (
          <p className="mt-3 text-xs text-slate-500">Elige la materia.</p>
        )}

        {vista ? (
          <div className="mt-4 space-y-2">
            <p className="text-xs font-semibold text-slate-600">¿En qué momento?</p>
            <div className="flex flex-wrap gap-1.5">
              {MOMENTOS_ESTRATEGIA.map(([k, nombre]) => (
                <button
                  key={k}
                  type="button"
                  aria-pressed={momento === k}
                  onClick={() => setMomento(k)}
                  className={`rounded-full border px-3 py-1.5 text-xs ${
                    momento === k
                      ? 'border-primary bg-primary text-white'
                      : 'border-border bg-card text-slate-700'
                  }`}
                >
                  {nombre}
                  {k === 'practica' ? ' · recomendado' : ''}
                </button>
              ))}
            </div>
            <p className="text-xs font-semibold text-slate-600">¿Cuándo?</p>
            <div className="flex flex-wrap gap-1.5">
              {[
                ['todas', 'Las 4 semanas'],
                ['alternas', 'Semanas 1 y 3'],
              ].map(([k, nombre]) => (
                <button
                  key={k}
                  type="button"
                  aria-pressed={cuando === k}
                  onClick={() => setCuando(k)}
                  className={`rounded-full border px-3 py-1.5 text-xs ${
                    cuando === k
                      ? 'border-primary bg-primary text-white'
                      : 'border-border bg-card text-slate-700'
                  }`}
                >
                  {nombre}
                </button>
              ))}
            </div>

            <p className="pt-1 text-xs font-semibold text-slate-600">Así sale en tu PDC</p>
            {semanas.map((k) => (
              <div
                key={k}
                className="rounded-lg border-l-4 border-primary bg-primary/5 px-3 py-2 text-sm text-slate-800"
              >
                <p className="text-[11px] font-semibold text-primary">
                  Semana {k + 1}
                  {temas[k] ? ` · ${temas[k]}` : ''} · {nombreMomento(momento)}
                </p>
                {vista.actividades[k]}
              </div>
            ))}
            <div className="rounded-lg border border-border px-3 py-2 text-xs text-slate-700">
              <span className="font-semibold">Por grupos:</span> {vista.apoyo}
            </div>
            <div className="rounded-lg border border-border px-3 py-2 text-xs text-slate-700">
              <span className="font-semibold">Criterio de verificación (no suma a la nota):</span>{' '}
              {vista.criterio} Logrado / En proceso / No logrado.
            </div>
            {!temas.some(Boolean) ? (
              <p className="text-[11px] text-amber-700">
                Elige primero los temas de {materia.area}: la actividad se escribe con cada tema.
              </p>
            ) : null}
            <p className="text-[11px] text-slate-500">
              En el PDC va rotulada como «Actividad articulada a la Estrategia Nacional de
              Fortalecimiento», con el aprendizaje que trabaja. Son actividades propuestas, no del
              Ministerio ({NORMA.rm}, Art. 50 y 51).
            </p>
          </div>
        ) : null}
      </Modal>
    </div>
  )
}

function OpcionAprendizaje({ a, elegido, onElegir }) {
  return (
    <li>
      <button
        type="button"
        aria-pressed={elegido}
        onClick={() => onElegir(a.id)}
        className={`w-full rounded-lg border px-3 py-2 text-left text-sm ${
          elegido ? 'border-primary bg-primary/5' : 'border-border bg-card hover:border-primary/50'
        }`}
      >
        <span className="block text-[11px] text-slate-500">
          {nombreAreaAprendizaje(a)} · {a.dominio}
        </span>
        <span className="text-slate-800">{a.texto}</span>
      </button>
    </li>
  )
}
