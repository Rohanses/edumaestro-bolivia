// Muro de logros del taller: las familias inscritas suben una foto de lo que
// hizo su hijo (la planta que creció, el experimento, la exposición) y ven lo
// de las demás. Sólo lo ven los inscritos y el admin (RLS + bucket privado).
// Los nombres de los niños de otras familias no se muestran: cada familia sólo
// puede leer a sus propios hijos, y así debe quedar.
import { useEffect, useState } from 'react'
import { achicarFoto } from '../../lib/fotosCuaderno.js'
import { borrarLogro, fetchLogros, subirLogro } from '../../lib/talleresQueries.js'

const MAX_TEXTO = 280

function hace(fecha) {
  const d = Math.floor((Date.now() - new Date(fecha).getTime()) / 86400000)
  if (d <= 0) return 'hoy'
  if (d === 1) return 'ayer'
  return `hace ${d} días`
}

export default function MuroLogros({ t, inscritos }) {
  const [logros, setLogros] = useState(undefined)
  const [abierto, setAbierto] = useState(false)
  const [hijoId, setHijoId] = useState(inscritos[0]?.id ?? '')
  const [texto, setTexto] = useState('')
  const [foto, setFoto] = useState(null)
  const [vista, setVista] = useState('')
  const [estado, setEstado] = useState('')
  const [error, setError] = useState('')

  useEffect(() => {
    let vivo = true
    fetchLogros(t.id)
      .then((x) => vivo && setLogros(x))
      .catch(() => vivo && setLogros([]))
    return () => {
      vivo = false
    }
  }, [t.id])

  useEffect(() => () => vista && URL.revokeObjectURL(vista), [vista])

  // Sin la tabla (migración sin aplicar) el muro no aparece.
  if (logros === null) return null

  const propios = new Set(inscritos.map((h) => h.id))
  const apodoDe = (id) => inscritos.find((h) => h.id === id)?.apodo ?? ''

  const elegirFoto = async (e) => {
    const f = e.target.files?.[0]
    e.target.value = ''
    if (!f) return
    const chica = await achicarFoto(f)
    setFoto(chica)
    setVista(URL.createObjectURL(chica))
  }

  const publicar = async () => {
    if (!foto && !texto.trim()) {
      setError('Pon una foto o escribe qué logró.')
      return
    }
    setEstado('subiendo')
    setError('')
    try {
      await subirLogro(t.id, hijoId, texto.slice(0, MAX_TEXTO), foto)
      setTexto('')
      setFoto(null)
      setVista('')
      setAbierto(false)
      setLogros(await fetchLogros(t.id))
    } catch {
      setError('No se pudo subir. Revisa tu internet y vuelve a intentar.')
    } finally {
      setEstado('')
    }
  }

  const quitar = async (l) => {
    setLogros((xs) => xs.filter((x) => x.id !== l.id))
    try {
      await borrarLogro(l)
    } catch {
      setLogros(await fetchLogros(t.id).catch(() => []))
    }
  }

  return (
    <section className="flex flex-col gap-2 rounded-2xl bg-card p-3.5 shadow-sm">
      <h3 className="font-display text-base font-black text-slate-800">🌟 Muro de logros</h3>
      <p className="text-xs text-slate-500">
        Lo que van logrando los niños del taller. Sólo lo ven las familias inscritas.
      </p>
      {!abierto ? (
        <button
          type="button"
          onClick={() => setAbierto(true)}
          className="rounded-xl bg-amber-300 py-2.5 font-display text-sm font-black text-slate-900"
        >
          📸 Compartir un logro
        </button>
      ) : (
        <div className="flex flex-col gap-2 rounded-xl bg-amber-50 p-3">
          {inscritos.length > 1 ? (
            <div className="flex flex-wrap gap-1.5">
              {inscritos.map((h) => (
                <button
                  key={h.id}
                  type="button"
                  onClick={() => setHijoId(h.id)}
                  className={`rounded-full px-3 py-1 text-sm font-bold ${
                    hijoId === h.id ? 'bg-primary text-white' : 'bg-card text-slate-700'
                  }`}
                >
                  {h.apodo}
                </button>
              ))}
            </div>
          ) : null}
          <label className="flex cursor-pointer items-center justify-center gap-2 rounded-xl border-2 border-dashed border-amber-300 bg-card py-3 text-sm font-bold text-slate-700">
            {vista ? (
              <img src={vista} alt="" className="max-h-40 rounded-lg object-contain" />
            ) : (
              '📷 Tomar o elegir una foto'
            )}
            <input type="file" accept="image/*" className="hidden" onChange={elegirFoto} />
          </label>
          <p className="text-[11px] leading-snug text-slate-500">
            Mejor una foto del trabajo (la planta, el experimento, el dibujo) que de la cara de tu
            hijo.
          </p>
          <textarea
            value={texto}
            onChange={(e) => setTexto(e.target.value.slice(0, MAX_TEXTO))}
            rows={2}
            placeholder={`¿Qué logró ${apodoDe(hijoId) || 'tu hijo'}?`}
            className="rounded-xl border border-border bg-card px-3 py-2 text-sm"
          />
          {error ? <p className="text-sm font-bold text-danger">{error}</p> : null}
          <div className="flex gap-2">
            <button
              type="button"
              onClick={() => {
                setAbierto(false)
                setError('')
              }}
              className="flex-1 rounded-xl border border-border bg-card py-2.5 text-sm font-bold text-slate-600"
            >
              Cancelar
            </button>
            <button
              type="button"
              disabled={estado === 'subiendo'}
              onClick={publicar}
              className="flex-1 rounded-xl bg-success py-2.5 text-sm font-bold text-white disabled:opacity-60"
            >
              {estado === 'subiendo' ? 'Subiendo…' : 'Publicar'}
            </button>
          </div>
        </div>
      )}
      {logros === undefined ? (
        <p className="text-center text-xs text-slate-400">Cargando…</p>
      ) : logros.length === 0 ? (
        <p className="rounded-xl bg-slate-50 p-3 text-center text-sm text-slate-500">
          Todavía no hay logros. ¡Sé la primera familia en compartir uno!
        </p>
      ) : (
        <ul className="grid grid-cols-2 gap-2">
          {logros.map((l) => {
            const mio = propios.has(l.hijo_id)
            return (
              <li key={l.id} className="overflow-hidden rounded-xl bg-slate-50">
                {l.url ? (
                  <img
                    src={l.url}
                    alt=""
                    loading="lazy"
                    className="aspect-square w-full object-cover"
                  />
                ) : null}
                <div className="p-2">
                  {l.texto ? (
                    <p className="text-xs leading-snug text-slate-700">{l.texto}</p>
                  ) : null}
                  <p className="mt-0.5 text-[11px] text-slate-400">
                    {mio ? `${apodoDe(l.hijo_id)} · ` : ''}
                    {hace(l.creado)}
                    {mio ? (
                      <button
                        type="button"
                        onClick={() => quitar(l)}
                        className="ml-1.5 font-bold text-slate-500 underline"
                      >
                        Quitar
                      </button>
                    ) : null}
                  </p>
                </div>
              </li>
            )
          })}
        </ul>
      )}
    </section>
  )
}
