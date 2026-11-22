import { useState } from 'react'
import { Link } from 'react-router-dom'
import BuscadorInicio from '../BuscadorInicio.jsx'
import ProgresoPerfil from '../ProgresoPerfil.jsx'

const HERRAMIENTAS = [
  { a: '/packs', icono: '🧰', titulo: 'Packs didácticos' },
  { a: '/familia', icono: '🧭', titulo: 'Apoyo en casa', detalle: 'Estrategia Nacional' },
  { a: '/cuaderno', estado: { herramienta: 'ruta' }, icono: '🗺️', titulo: 'Ruta de refuerzo' },
  { a: '/biblioteca', icono: '📚', titulo: 'Formatos' },
  { a: '/suscripcion', icono: '🧾', titulo: 'Mis créditos' },
  { a: '/ayuda', icono: '💬', titulo: 'Ayuda' },
]

/**
 * Lo que el maestro usa de vez en cuando: existe, pero no compite con el PDC y
 * el Cuaderno (dueño, 21-11-2026). Se abre recién cuando lo pide, con el
 * buscador adentro para lo que no esté en la lista.
 */
export default function MasHerramientas() {
  const [abierto, setAbierto] = useState(false)
  return (
    <section className="rounded-2xl border border-border bg-card">
      <button
        type="button"
        aria-expanded={abierto}
        onClick={() => setAbierto((v) => !v)}
        className="flex w-full items-center justify-between gap-3 px-5 py-4 text-left text-base font-semibold text-slate-700"
      >
        <span>
          <span aria-hidden="true">🧰 </span>Más herramientas
        </span>
        <span aria-hidden="true" className={`text-lg transition-transform ${abierto ? 'rotate-90' : ''}`}>
          ›
        </span>
      </button>
      {abierto && (
        <div className="space-y-4 border-t border-border px-4 pb-4 pt-4">
          <div className="grid grid-cols-3 gap-2">
            {HERRAMIENTAS.map((h) => (
              <Link
                key={h.titulo}
                to={h.a}
                state={h.estado}
                className="flex flex-col items-center gap-1 rounded-xl px-1 py-2.5 text-center text-xs font-semibold text-slate-600 hover:bg-primary/5"
              >
                <span className="text-2xl" aria-hidden="true">
                  {h.icono}
                </span>
                {h.titulo}
              </Link>
            ))}
          </div>
          {/* Sin los atajos: repetían «Pasar lista» y «Crear PDC», que ya están arriba. */}
          <BuscadorInicio sinAtajos />
          <ProgresoPerfil compacto />
        </div>
      )}
    </section>
  )
}
