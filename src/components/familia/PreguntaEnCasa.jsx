import { useState } from 'react'
import { img3d } from '../../lib/juegosFamilia/imagenes3d.js'
import {
  conversada,
  marcarConversada,
  preguntaDeLaSemana,
} from '../../lib/familia/preguntaEnCasa.js'

/**
 * Tarjeta «Pregunta en casa» para papá y mamá de un hijo de Secundaria (ver
 * lib/familia/preguntaEnCasa.js). La pista va escondida: primero escuchar lo
 * que el hijo explica, después mirar si se acerca.
 */
export default function PreguntaEnCasa({ hijo, hoy = new Date() }) {
  const p = preguntaDeLaSemana(hoy)
  const [verPista, setVerPista] = useState(false)
  const [hecha, setHecha] = useState(() => conversada(hijo.id, p.semana))

  return (
    <div className="rounded-2xl bg-accent-soft p-3">
      <p className="flex items-center gap-1.5 font-display text-[15px] font-extrabold text-slate-900">
        <img src={img3d('ic-lupa')} alt="" className="h-6 w-6" /> Pregunta en casa de la semana
      </p>
      <p className="mt-0.5 text-xs font-bold text-slate-500">{p.area}</p>
      <p className="mt-1 text-[15px] font-semibold leading-snug text-slate-800">
        Pregúntenle a {hijo.apodo}: «{p.pregunta}»
      </p>
      <p className="mt-1 text-xs text-slate-500">
        En la cena o en el camino. No es tarea ni lleva nota: es para conversar.
      </p>
      {verPista ? (
        <p className="mt-2 rounded-xl bg-card p-2.5 text-sm leading-snug text-slate-700">
          <b>Qué buscar en su respuesta:</b> {p.pista}
        </p>
      ) : null}
      <div className="mt-2 flex flex-wrap items-center gap-3">
        <button
          type="button"
          aria-pressed={hecha}
          onClick={() => setHecha(marcarConversada(hijo.id, p.semana, !hecha))}
          className={`rounded-full px-3 py-1 text-xs font-bold ${
            hecha ? 'bg-success text-white' : 'border border-success/40 text-success'
          }`}
        >
          {hecha ? '✓ Lo conversamos' : 'Marcar: lo conversamos'}
        </button>
        <button
          type="button"
          onClick={() => setVerPista((v) => !v)}
          className="text-sm font-bold text-primary"
          aria-expanded={verPista}
        >
          {verPista ? 'Ocultar la pista' : 'Ver la pista ›'}
        </button>
      </div>
    </div>
  )
}
