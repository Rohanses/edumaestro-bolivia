import { useState } from 'react'
import { cambiarCursoHijo } from '../../lib/familiaQueries.js'
import { cursoDelHijo, esTiempoDePasar, siguienteCurso } from '../../lib/familiaHijos.js'
import { traducirError } from '../../lib/traducirError.js'

const CURSOS = [
  ...[1, 2].map((g) => ({ nivel: 'Inicial', grado: g })),
  ...[1, 2, 3, 4, 5, 6].map((g) => ({ nivel: 'Primaria', grado: g })),
  ...[1, 2, 3, 4, 5, 6].map((g) => ({ nivel: 'Secundaria', grado: g })),
]
const clave = (c) => `${c.nivel}-${c.grado}`

/**
 * «Pasar de curso» (dueño, 18-11-2026). Antes, al empezar el año, la familia
 * tenía que agregar otra vez al mismo niño y perdía sus monedas, su álbum y el
 * pase (todo va con el id del hijo). Aquí se cambia el curso de la MISMA fila.
 * Entre diciembre y marzo se ofrece con un botón a la vista; el resto del año
 * queda como enlace, para corregir un curso mal elegido.
 */
export default function PasarDeCurso({ hijo, onCambiado }) {
  const sig = siguienteCurso(hijo)
  const [abierto, setAbierto] = useState(false)
  const [elegido, setElegido] = useState(() => (sig ? clave(sig) : clave(hijo)))
  const [paralelo, setParalelo] = useState(hijo.paralelo ?? '')
  const [estado, setEstado] = useState('')
  const destacado = esTiempoDePasar() && sig

  const guardar = async () => {
    const c = CURSOS.find((x) => clave(x) === elegido)
    if (!c) return
    setEstado('Guardando…')
    try {
      const h = await cambiarCursoHijo(hijo.id, { ...c, paralelo: paralelo.trim().slice(0, 3) })
      setEstado('')
      setAbierto(false)
      onCambiado?.(h)
    } catch (err) {
      setEstado(traducirError(err))
    }
  }

  if (!abierto)
    return destacado ? (
      <button
        type="button"
        onClick={() => setAbierto(true)}
        className="mt-2 flex w-full items-center gap-2 rounded-xl border-2 border-dashed border-primary/40 px-3 py-2.5 text-left text-sm font-bold text-primary"
      >
        <span aria-hidden="true">🎒</span>
        <span className="flex-1">
          ¿Ya pasó a {cursoDelHijo({ ...sig, paralelo: '' })}?{' '}
          <span className="font-medium text-slate-600">Pasar de curso</span>
        </span>
        <span aria-hidden="true">›</span>
      </button>
    ) : (
      <button
        type="button"
        onClick={() => setAbierto(true)}
        className="mt-2 text-xs font-semibold text-slate-500 underline"
      >
        Cambiar de curso
      </button>
    )

  return (
    <div className="mt-2 rounded-xl bg-primary/5 p-3 text-sm">
      <p className="font-bold text-slate-800">Pasar de curso a {hijo.apodo}</p>
      <p className="mt-1 text-xs leading-snug text-slate-600">
        Se quedan sus monedas, su álbum, las figuras de la Aldea y los días de pase. Lo que avanzó
        en {cursoDelHijo({ ...hijo, paralelo: '' })} queda guardado.
      </p>
      <div className="mt-2 flex gap-2">
        <label className="flex-1">
          <span className="sr-only">Curso</span>
          <select
            value={elegido}
            onChange={(e) => setElegido(e.target.value)}
            className="w-full rounded-lg border border-slate-300 bg-white px-2 py-2"
          >
            {CURSOS.map((c) => (
              <option key={clave(c)} value={clave(c)}>
                {cursoDelHijo({ ...c, paralelo: '' })}
              </option>
            ))}
          </select>
        </label>
        <label className="w-20">
          <span className="sr-only">Paralelo</span>
          <input
            value={paralelo}
            onChange={(e) => setParalelo(e.target.value.toUpperCase())}
            maxLength={3}
            placeholder="Paralelo"
            className="w-full rounded-lg border border-slate-300 bg-white px-2 py-2"
          />
        </label>
      </div>
      {estado ? <p className="mt-2 text-xs text-danger">{estado}</p> : null}
      <div className="mt-2 flex gap-2">
        <button
          type="button"
          onClick={guardar}
          disabled={
            estado === 'Guardando…' ||
            (elegido === clave(hijo) && paralelo.trim() === (hijo.paralelo ?? ''))
          }
          className="boton-familia flex-1 text-sm font-bold disabled:opacity-50"
        >
          {estado === 'Guardando…' ? 'Guardando…' : 'Guardar el curso nuevo'}
        </button>
        <button
          type="button"
          onClick={() => setAbierto(false)}
          className="rounded-xl px-3 text-sm font-semibold text-slate-600"
        >
          Cancelar
        </button>
      </div>
    </div>
  )
}
