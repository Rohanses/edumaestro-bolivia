import { useState } from 'react'
import { nombreCompleto } from '../../lib/direccion/reglas.js'

/** Buscar un estudiante por nombre (2 letras o más) y elegirlo. */
export default function ElegirEstudiante({
  estudiantes,
  cursoDe,
  valor,
  onElegir,
  id = 'elegir-estudiante',
}) {
  const [q, setQ] = useState('')
  const t = q.trim().toLowerCase()
  const lista =
    t.length >= 2
      ? estudiantes.filter((e) => nombreCompleto(e).toLowerCase().includes(t)).slice(0, 8)
      : []
  if (valor) {
    return (
      <div className="flex items-center justify-between rounded-xl border border-border px-3.5 py-2.5 text-sm">
        <span>
          {nombreCompleto(valor)}{' '}
          <span className="text-xs text-slate-500">· {cursoDe(valor) ?? 'Sin curso'}</span>
        </span>
        <button
          type="button"
          className="text-primary text-xs font-semibold"
          onClick={() => onElegir(null)}
        >
          Cambiar
        </button>
      </div>
    )
  }
  return (
    <div>
      <label htmlFor={id} className="block text-sm font-medium text-slate-700 mb-1.5">
        Estudiante
      </label>
      <input
        id={id}
        value={q}
        onChange={(e) => setQ(e.target.value)}
        placeholder="Escribe al menos 2 letras del nombre"
        className="w-full rounded-xl border border-border bg-card/70 px-3.5 py-2.5 text-sm"
      />
      <ul className="mt-1">
        {lista.map((e) => (
          <li key={e.id}>
            <button
              type="button"
              className="w-full text-left px-3 py-2 text-sm hover:bg-primary/10 rounded-lg"
              onClick={() => {
                onElegir(e)
                setQ('')
              }}
            >
              {nombreCompleto(e)}{' '}
              <span className="text-xs text-slate-500">· {cursoDe(e) ?? 'Sin curso'}</span>
            </button>
          </li>
        ))}
      </ul>
    </div>
  )
}
