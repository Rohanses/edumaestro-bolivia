import { useState } from 'react'
import Modal from './ui/Modal.jsx'
import { track } from '../lib/analytics.js'
import { CRITERIOS } from '../lib/estrategiaSecundariaDatos.js'
import {
  MINUTOS,
  SEMANAS_POR_DEFECTO,
  actividadPorId,
  capacidad,
  capacidadesDelArea,
  capacidadesSugeridas,
  claveAreaSecundaria,
  esEstrategiaSecundaria,
  esSecundaria,
  lineaSesion,
  nombreAreaSec,
  opcionesDe,
  proponerSesiones,
} from '../lib/estrategiaSecundaria.js'
import { useDiagnosticoDelPdc } from '../hooks/useDiagnosticoDelPdc.js'
import { GESTION_DIAG, etiquetaNivel, nivelacionSugerida, nombreParte } from '../lib/diagnosticoInicio.js'

// Inicio, desarrollo o cierre de la clase, como dice el documento, puestos en
// los momentos del PDC.
const MOMENTOS_SEC = [
  ['practica', 'Inicio', 'Práctica'],
  ['teoria', 'Desarrollo', 'Teoría'],
  ['valoracion', 'Reflexión', 'Valoración'],
  ['produccion', 'Cierre', 'Producción'],
]

/**
 * «Estrategia Nacional en Secundaria» (dueño, 19-10-2026). Debajo de «Armar
 * mi plan», sólo en Secundaria: el maestro elige el área, la capacidad, las
 * semanas y la actividad del Anexo 1 de su área; el PDC la lleva dentro del
 * momento y el criterio aparte, y el Word adjunta las páginas del Ministerio.
 * La lógica y el porqué, en lib/estrategiaSecundaria.js.
 */
export default function EstrategiaSecundariaPdc({ datos, areas = [], onChangeAreas }) {
  const secundaria = esSecundaria(datos?.nivel)
  const materias = secundaria
    ? areas
        .map((a, i) => ({ i, area: a?.area, clave: claveAreaSecundaria(a?.area) }))
        .filter((m) => m.clave)
    : []
  const [abierto, setAbierto] = useState(false)
  const [indice, setIndice] = useState(null)
  const [cap, setCap] = useState(null)
  const [sesiones, setSesiones] = useState([])
  const [momento, setMomento] = useState('practica')
  const [minutos, setMinutos] = useState(20)
  // El diagnóstico de inicio del curso (lib/diagnosticoInicio.js): la capacidad
  // que más lo necesita va primero al abrir.
  const diagnostico = useDiagnosticoDelPdc(datos)
  const nivelar = secundaria && diagnostico?.escolar === 'secundaria' ? nivelacionSugerida(diagnostico) : []

  if (!materias.length) return null

  // La capacidad del diagnóstico si el área la trabaja; si no, la sugerida del área.
  const primeraCapacidad = (clave) => {
    const delArea = capacidadesDelArea(clave, datos?.grado).map((c) => c.k)
    return nivelar.map((x) => x.capacidad).find((k) => delArea.includes(k)) ?? capacidadesSugeridas(clave)[0]
  }

  const elegirCapacidad = (clave, k, semanas = SEMANAS_POR_DEFECTO) => {
    setCap(k)
    setSesiones(proponerSesiones(clave, k, semanas, datos?.grado))
  }
  const elegirMateria = (i) => {
    const m = materias.find((x) => x.i === i)
    const est = areas[i]?.estrategia
    setIndice(i)
    if (esEstrategiaSecundaria(est) && est.sesiones?.length) {
      setCap(actividadPorId(est.sesiones[0].act)?.cap ?? null)
      setSesiones(est.sesiones)
      setMomento(est.momento ?? 'practica')
      setMinutos(MINUTOS.includes(Number(est.minutos)) ? Number(est.minutos) : 20)
    } else {
      elegirCapacidad(m.clave, primeraCapacidad(m.clave))
      setMomento('practica')
      setMinutos(20)
    }
  }
  const abrir = (i = materias.length === 1 ? materias[0].i : null) => {
    if (i == null) {
      setIndice(null)
      setCap(null)
      setSesiones([])
    } else elegirMateria(i)
    setAbierto(true)
    track('estrategia_sec_abierta', {})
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
  const temas = [0, 1, 2, 3].map((k) => area?.semanas?.[k]?.contenido?.titulo ?? '')
  const opciones = materia && cap ? opcionesDe(materia.clave, cap, datos?.grado) : []
  const generales = opciones.some((o) => o.general)
  const yaTiene = esEstrategiaSecundaria(area?.estrategia)
  const conEstrategia = materias.filter((m) => esEstrategiaSecundaria(areas[m.i]?.estrategia))

  const alternarSemana = (s) => {
    if (sesiones.some((x) => x.s === s)) {
      setSesiones(sesiones.filter((x) => x.s !== s))
      return
    }
    // La nueva semana toma la siguiente actividad que todavía no se usó.
    const usadas = new Set(sesiones.map((x) => x.act))
    const act = opciones.find((o) => !usadas.has(o.id)) ?? opciones[0]
    if (!act) return
    setSesiones([...sesiones, { s, act: act.id, crit: act.crit }].sort((a, b) => a.s - b.s))
  }
  const cambiarSesion = (s, cambio) =>
    setSesiones(sesiones.map((x) => (x.s === s ? { ...x, ...cambio } : x)))

  return (
    <div id="sec-estrategia-secundaria" className="rounded-2xl border border-border bg-card p-3">
      <button
        type="button"
        onClick={() => abrir()}
        className="w-full rounded-xl border-2 border-dashed border-primary/50 bg-primary/5 px-4 py-2.5 text-sm font-semibold text-primary hover:bg-primary/10"
      >
        🎯 Añadir la Estrategia Nacional (Secundaria)
      </button>
      <p className="mt-1.5 text-center text-xs text-slate-500">
        Una actividad de 15 a 30 minutos del documento del Ministerio para tu área, que fortalece
        lectura, escritura, oralidad, lógico-matemático o indagación desde tu tema.
      </p>
      {nivelar.length ? (
        <p className="mt-2 rounded-lg border border-accent/40 bg-accent/10 px-3 py-2 text-xs text-slate-700">
          🧪 Tu diagnóstico de inicio {GESTION_DIAG} pide nivelar{' '}
          {nivelar
            .map((x) => `${nombreParte(x.parte)} (${x.n} de ${x.de} en ${etiquetaNivel('secundaria', 'N')} o ${etiquetaNivel('secundaria', 'P')})`)
            .join(', ')}
          . Al abrir, la capacidad que más lo necesita ya viene elegida.
        </p>
      ) : null}

      {conEstrategia.length ? (
        <ul className="mt-2 space-y-1.5">
          {conEstrategia.map((m) => {
            const est = areas[m.i].estrategia
            const caps = [
              ...new Set(
                (est.sesiones ?? []).map((x) => capacidad(actividadPorId(x.act)?.cap)?.nombre),
              ),
            ].filter(Boolean)
            const sem = (est.sesiones ?? []).map((x) => x.s + 1).join(' y ')
            return (
              <li
                key={m.i}
                className="flex items-start justify-between gap-2 rounded-lg bg-primary/5 px-3 py-2 text-xs text-slate-700"
              >
                <button type="button" onClick={() => abrir(m.i)} className="text-left">
                  <span className="font-semibold">{m.area}:</span> {caps.join(', ')}{' '}
                  <span className="text-slate-500">
                    · semana{est.sesiones?.length > 1 ? 's' : ''} {sem} · {est.minutos ?? 20} min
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
        title="🎯 Estrategia Nacional en Secundaria"
        size="lg"
        footer={
          materia && sesiones.length ? (
            <div className="flex justify-end gap-2">
              {yaTiene ? (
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
                  guardar({ id: 'sec', momento, minutos, sesiones })
                  track('estrategia_sec_anadida', { area: materia.clave, cap, momento })
                  setAbierto(false)
                }}
                className="rounded-lg bg-primary px-4 py-2 text-sm font-semibold text-white"
              >
                {yaTiene ? 'Guardar cambios' : 'Añadir a mi PDC'}
              </button>
            </div>
          ) : null
        }
      >
        {materias.length > 1 ? (
          <>
            <p className="text-xs font-semibold text-slate-600">Área</p>
            <div className="mt-1.5 flex flex-wrap gap-1.5">
              {materias.map((m) => (
                <Pastilla key={m.i} activa={indice === m.i} onClick={() => elegirMateria(m.i)}>
                  {m.area}
                  {esEstrategiaSecundaria(areas[m.i]?.estrategia) ? ' ✓' : ''}
                </Pastilla>
              ))}
            </div>
          </>
        ) : null}

        {materia ? (
          <>
            <p className="mt-4 text-xs font-semibold text-slate-600">¿Qué capacidad fortaleces?</p>
            <div className="mt-1.5 flex flex-wrap gap-1.5">
              {capacidadesDelArea(materia.clave, datos?.grado).map((c) => (
                <Pastilla
                  key={c.k}
                  activa={cap === c.k}
                  onClick={() =>
                    elegirCapacidad(
                      materia.clave,
                      c.k,
                      sesiones.length ? sesiones.map((x) => x.s) : SEMANAS_POR_DEFECTO,
                    )
                  }
                >
                  {c.nombre}
                  {c.delArea ? ` · ${c.delArea}` : ''}
                </Pastilla>
              ))}
            </div>
            <p className="mt-1 text-[11px] text-slate-500">
              El número es cuántas actividades hay para {nombreAreaSec(materia.clave)} en tu año:
              las del Ministerio y las propuestas del banco. Sin número, se usan las orientaciones
              generales del documento (punto 4).
            </p>
            {cap ? (
              <p className="mt-1 text-[11px] text-slate-600">{capacidad(cap)?.descripcion}</p>
            ) : null}

            <p className="mt-4 text-xs font-semibold text-slate-600">
              ¿En qué semanas? (el documento pide al menos 4 sesiones en el trimestre)
            </p>
            <div className="mt-1.5 flex flex-wrap gap-1.5">
              {[0, 1, 2, 3].map((s) => (
                <Pastilla
                  key={s}
                  activa={sesiones.some((x) => x.s === s)}
                  onClick={() => alternarSemana(s)}
                >
                  Semana {s + 1}
                </Pastilla>
              ))}
            </div>

            <p className="mt-4 text-xs font-semibold text-slate-600">
              ¿En qué momento de la clase?
            </p>
            <div className="mt-1.5 flex flex-wrap gap-1.5">
              {MOMENTOS_SEC.map(([k, nombre, pdc]) => (
                <Pastilla key={k} activa={momento === k} onClick={() => setMomento(k)}>
                  {nombre} ({pdc})
                </Pastilla>
              ))}
            </div>
            <p className="mt-3 text-xs font-semibold text-slate-600">¿Cuánto dura?</p>
            <div className="mt-1.5 flex flex-wrap gap-1.5">
              {MINUTOS.map((n) => (
                <Pastilla key={n} activa={minutos === n} onClick={() => setMinutos(n)}>
                  {n} min
                </Pastilla>
              ))}
            </div>

            {sesiones.length ? (
              <>
                <p className="mt-4 text-xs font-semibold text-slate-600">Así sale en tu PDC</p>
                {generales ? (
                  <p className="mt-1 text-[11px] text-amber-700">
                    El documento no trae actividades de {capacidad(cap)?.nombre} para{' '}
                    {nombreAreaSec(materia.clave)}. Va una orientación general del punto 4, rotulada
                    así.
                  </p>
                ) : null}
                <div className="mt-1.5 space-y-2">
                  {sesiones.map((x) => {
                    const act = actividadPorId(x.act)
                    if (!act) return null
                    const criterios = CRITERIOS[act.cap] ?? []
                    return (
                      <div
                        key={x.s}
                        className="rounded-lg border-l-4 border-primary bg-primary/5 px-3 py-2 text-sm text-slate-800"
                      >
                        <p className="text-[11px] font-semibold text-primary">
                          Semana {x.s + 1}
                          {temas[x.s] ? ` · ${temas[x.s]}` : ''}
                        </p>
                        {opciones.length > 1 ? (
                          <select
                            value={x.act}
                            onChange={(e) => {
                              const nueva = actividadPorId(e.target.value)
                              cambiarSesion(x.s, { act: nueva.id, crit: nueva.crit })
                            }}
                            className="mt-1 w-full rounded-md border border-border bg-card px-2 py-1 text-xs"
                            aria-label={`Actividad de la semana ${x.s + 1}`}
                          >
                            {opciones.map((o) => (
                              <option key={o.id} value={o.id}>
                                {o.general
                                  ? o.r.slice(0, 70) + '…'
                                  : o.banco
                                    ? `${o.titulo} · propuesta`
                                    : `${o.titulo} · Ministerio`}
                              </option>
                            ))}
                          </select>
                        ) : null}
                        <p className="mt-1 text-xs">
                          {lineaSesion(act, {
                            tema: temas[x.s],
                            minutos,
                            clave: materia.clave,
                          })}
                        </p>
                        <label className="mt-1.5 block text-[11px] text-slate-600">
                          Criterio con que lo verificas (no suma a la nota):
                          <select
                            value={x.crit}
                            onChange={(e) => cambiarSesion(x.s, { crit: Number(e.target.value) })}
                            className="mt-0.5 w-full rounded-md border border-border bg-card px-2 py-1 text-xs"
                          >
                            {criterios.map((c, i) => (
                              <option key={i} value={i}>
                                {c}
                              </option>
                            ))}
                          </select>
                        </label>
                      </div>
                    )
                  })}
                </div>
                {!temas.some(Boolean) ? (
                  <p className="mt-2 text-[11px] text-amber-700">
                    Elige primero los temas de {materia.area}: la actividad se relaciona con cada
                    tema.
                  </p>
                ) : null}
                <p className="mt-2 text-[11px] text-slate-500">
                  Se valora en Inicial / En proceso / Logrado, sin nota. Al final del Word van las
                  páginas del documento del Ministerio con la actividad completa (lectura, tablas y
                  dibujos), para que la tengas a mano en clase.
                </p>
              </>
            ) : (
              <p className="mt-3 text-xs text-slate-500">Elige al menos una semana.</p>
            )}
          </>
        ) : (
          <p className="mt-3 text-xs text-slate-500">Elige el área.</p>
        )}
      </Modal>
    </div>
  )
}

function Pastilla({ activa, onClick, children }) {
  return (
    <button
      type="button"
      aria-pressed={activa}
      onClick={onClick}
      className={`rounded-full border px-3 py-1.5 text-xs ${
        activa ? 'border-primary bg-primary text-white' : 'border-border bg-card text-slate-700'
      }`}
    >
      {children}
    </button>
  )
}
