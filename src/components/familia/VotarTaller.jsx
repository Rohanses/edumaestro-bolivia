// «¿Qué taller quieres?»: cada familia marca las ideas que le gustan (puede
// marcar varias) y ve cuántas familias las quieren. Sirve para saber qué taller
// armar después; el admin ve el mismo conteo.
import { useEffect, useState } from 'react'
import { ideasParaVotar } from '../../lib/talleresOferta.js'
import { fetchVotos, votar } from '../../lib/talleresQueries.js'

export default function VotarTaller({ talleres = [] }) {
  const [votos, setVotos] = useState(undefined)
  const [error, setError] = useState('')

  useEffect(() => {
    let vivo = true
    fetchVotos()
      .then((v) => vivo && setVotos(v))
      .catch(() => vivo && setVotos(null))
    return () => {
      vivo = false
    }
  }, [])

  // Sin la tabla (migración sin aplicar) o cargando: no se muestra.
  if (!votos) return null
  const ideas = ideasParaVotar(talleres, votos.conteo)
  if (!ideas.length) return null

  const tocar = async (idea) => {
    const si = !votos.mios.has(idea)
    const antes = votos
    const mios = new Set(votos.mios)
    if (si) mios.add(idea)
    else mios.delete(idea)
    setVotos({
      mios,
      conteo: { ...votos.conteo, [idea]: Math.max(0, (votos.conteo[idea] ?? 0) + (si ? 1 : -1)) },
    })
    setError('')
    try {
      await votar(idea, si)
    } catch {
      setVotos(antes)
      setError('No se pudo guardar tu voto. Revisa tu internet.')
    }
  }

  return (
    <section id="que-taller-quieres" className="rounded-2xl bg-card p-3.5 shadow-sm">
      <h3 className="font-display text-base font-black text-slate-800">🙋 ¿Qué taller quieres?</h3>
      <p className="text-xs text-slate-500">
        Toca los que te gustaría para tus hijos. Armamos primero los más pedidos.
      </p>
      <ul className="mt-2 flex flex-col gap-1.5">
        {ideas.map((i) => {
          const mio = votos.mios.has(i.idea)
          return (
            <li key={i.idea}>
              <button
                type="button"
                onClick={() => tocar(i.idea)}
                aria-pressed={mio}
                className={`flex w-full items-center gap-2.5 rounded-xl border-[1.5px] px-3 py-2 text-left text-sm ${
                  mio ? 'border-success bg-success/10' : 'border-border bg-card'
                }`}
              >
                <span aria-hidden="true" className="text-xl">
                  {i.emoji}
                </span>
                <span className="min-w-0 flex-1 font-bold text-slate-800">{i.titulo}</span>
                {i.votos ? (
                  <span className="text-xs text-slate-500">
                    {i.votos === 1 ? '1 familia' : `${i.votos} familias`}
                  </span>
                ) : null}
                <span
                  className={`rounded-full px-2.5 py-1 text-xs font-black ${
                    mio ? 'bg-success text-white' : 'bg-amber-200 text-amber-900'
                  }`}
                >
                  {mio ? '✓ Lo quiero' : 'Lo quiero'}
                </span>
              </button>
            </li>
          )
        })}
      </ul>
      {error ? <p className="mt-1.5 text-sm font-bold text-danger">{error}</p> : null}
    </section>
  )
}
