import { Link } from 'react-router-dom'
import Card from './ui/Card.jsx'
import { leerResumenHoy } from '../lib/resumenHoy.js'

const HERRAMIENTAS = [
  { herramienta: 'lista', icono: '📋', etiqueta: 'Pasar lista', tono: 'bg-success/15' },
  { herramienta: 'evaluar', icono: '✍️', etiqueta: 'Evaluar', tono: 'bg-primary/10' },
  { herramienta: 'notas', icono: '📊', etiqueta: 'Notas', tono: 'bg-accent/15' },
  { herramienta: 'ruta', icono: '🧭', etiqueta: 'Refuerzo', tono: 'bg-accent-soft' },
  { herramienta: 'nee', icono: '🧩', etiqueta: 'NEE', tono: 'bg-primary/10' },
  { herramienta: 'ausencias', icono: '✈️', etiqueta: 'Ausencias', tono: 'bg-danger/10' },
]

/**
 * El Cuaderno, a un toque desde Inicio (pedido del usuario, 14-10-2026).
 *
 * POR QUÉ. De 131 maestros que bajaron PDC en 30 días, sólo 30 abrieron el
 * Cuaderno (panel de admin, 13-10-2026): estaba escondido detrás de «Más».
 * Con cuaderno en este equipo, sus herramientas abren directo; sin él, se
 * invita a armarlo desde los PDC que ya tiene.
 */
export default function MiCuadernoInicio({ userId }) {
  const cursos = leerResumenHoy(userId)?.cursos ?? []
  const estudiantes = cursos.reduce((t, c) => t + (c.total ?? 0), 0)

  if (!cursos.length) {
    return (
      <Card className="flex flex-wrap items-center gap-4 p-5">
        <span className="flex h-12 w-12 shrink-0 items-center justify-center rounded-2xl bg-primary/10 text-2xl" aria-hidden="true">
          📒
        </span>
        <div className="min-w-0 flex-1">
          <h2 className="text-base font-bold text-slate-900">Tu Cuaderno pedagógico</h2>
          <p className="text-sm text-slate-500">
            Asistencia, notas y evaluación del trimestre con tus mismos PDC. Sube tu lista y listo.
          </p>
        </div>
        <Link
          to="/cuaderno"
          className="w-full rounded-xl bg-primary px-4 py-2.5 text-center text-sm font-semibold text-white hover:bg-primary-dark sm:w-auto"
        >
          Armar mi cuaderno
        </Link>
      </Card>
    )
  }

  return (
    <Card className="p-5">
      <div className="mb-3 flex items-baseline justify-between gap-3">
        <div className="min-w-0">
          <h2 className="text-base font-bold text-slate-900">Mi Cuaderno</h2>
          <p className="truncate text-xs text-slate-500">
            {cursos.map((c) => c.label).join(' · ')} · {estudiantes} estudiantes
          </p>
        </div>
        <Link to="/cuaderno" className="shrink-0 py-1 text-xs font-bold text-primary hover:underline">
          Abrir
        </Link>
      </div>
      <div className="grid grid-cols-3 gap-2 sm:grid-cols-6">
        {HERRAMIENTAS.map((h) => (
          <Link
            key={h.herramienta}
            to="/cuaderno"
            state={{ herramienta: h.herramienta }}
            className="group flex flex-col items-center gap-1.5 rounded-xl px-1 py-2 text-center text-xs font-semibold text-slate-600 hover:bg-primary/5"
          >
            <span
              className={`flex h-11 w-11 items-center justify-center rounded-full text-xl transition-transform group-hover:-translate-y-0.5 ${h.tono}`}
              aria-hidden="true"
            >
              {h.icono}
            </span>
            {h.etiqueta}
          </Link>
        ))}
      </div>
    </Card>
  )
}
