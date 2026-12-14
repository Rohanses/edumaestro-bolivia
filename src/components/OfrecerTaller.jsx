// «¿Quieres dar un taller para niños?»: un maestro se ofrece como tallerista
// para la práctica en vivo de los talleres del Espacio familia. Se manda una
// sola vez; el admin lo ve en /admin → Talleres y lo contacta por WhatsApp.
import { useEffect, useState } from 'react'
import Card from './ui/Card.jsx'
import Input from './ui/Input.jsx'
import Button from './ui/Button.jsx'
import { fetchMiPostulacion, guardarPostulacion } from '../lib/talleresQueries.js'

const MODALIDADES = [
  ['virtual', 'Por clase virtual'],
  ['presencial', 'Presencial'],
  ['las dos', 'Las dos'],
]

export default function OfrecerTaller({ telefono = '' }) {
  const [mia, setMia] = useState(undefined)
  const [abierto, setAbierto] = useState(false)
  const [f, setF] = useState({
    talleres: '',
    experiencia: '',
    modalidad: 'virtual',
    lugar: '',
    telefono,
  })
  const [enviando, setEnviando] = useState(false)
  const [error, setError] = useState('')

  useEffect(() => {
    let vivo = true
    fetchMiPostulacion()
      .then((x) => vivo && setMia(x))
      .catch(() => vivo && setMia(null))
    return () => {
      vivo = false
    }
  }, [])

  // Sin la tabla (migración sin aplicar) o cargando: no se muestra.
  if (mia === null || mia === undefined) return null

  const cambiar = (k) => (e) => setF((x) => ({ ...x, [k]: e.target.value }))
  const enviar = async (e) => {
    e.preventDefault()
    if (!f.talleres.trim()) return setError('Cuéntanos qué taller podrías dar.')
    if (f.telefono.replace(/\D/g, '').length < 7)
      return setError('Pon tu WhatsApp para poder escribirte.')
    setEnviando(true)
    setError('')
    try {
      await guardarPostulacion(f)
      setMia(await fetchMiPostulacion())
    } catch {
      setError('No se pudo enviar. Revisa tu internet y vuelve a intentar.')
    } finally {
      setEnviando(false)
    }
  }

  return (
    <Card className="p-5">
      <h2 className="mb-1 text-base font-bold text-slate-900">
        🎨 ¿Quieres dar un taller para niños?
      </h2>
      {mia ? (
        <p className="text-sm text-slate-600">
          ✅ Ya nos llegó tu propuesta ({mia.talleres}).{' '}
          {mia.estado === 'aceptado'
            ? '¡Fue aceptada! Te escribimos por WhatsApp con los detalles.'
            : 'Te escribimos por WhatsApp para coordinar.'}
        </p>
      ) : !abierto ? (
        <>
          <p className="mb-4 text-sm text-slate-500">
            Los talleres del Espacio familia tienen una práctica en vivo, presencial o por clase
            virtual. Si sabes de danza, música, ciencia, huerto, oratoria u otro tema, puedes darla
            tú.
          </p>
          <Button variant="secondary" onClick={() => setAbierto(true)}>
            Quiero dar un taller
          </Button>
        </>
      ) : (
        <form onSubmit={enviar} className="space-y-3">
          <Input
            label="¿Qué taller podrías dar?"
            value={f.talleres}
            onChange={cambiar('talleres')}
            maxLength={300}
            placeholder="Ej.: danza folclórica, ajedrez, huerto"
          />
          <label className="block text-sm font-medium text-slate-700">
            Tu experiencia (opcional)
            <textarea
              value={f.experiencia}
              onChange={cambiar('experiencia')}
              maxLength={600}
              rows={3}
              className="mt-1 w-full rounded-xl border border-border bg-card px-3 py-2 text-sm"
              placeholder="Ej.: 8 años enseñando danza en la unidad educativa"
            />
          </label>
          <div className="flex flex-wrap gap-1.5">
            {MODALIDADES.map(([v, txt]) => (
              <button
                key={v}
                type="button"
                onClick={() => setF((x) => ({ ...x, modalidad: v }))}
                className={`rounded-full px-3 py-1.5 text-sm font-medium ${
                  f.modalidad === v ? 'bg-primary text-white' : 'bg-slate-100 text-slate-700'
                }`}
              >
                {txt}
              </button>
            ))}
          </div>
          {f.modalidad !== 'virtual' ? (
            <Input
              label="¿Dónde? (ciudad o zona)"
              value={f.lugar}
              onChange={cambiar('lugar')}
              maxLength={120}
              placeholder="Ej.: El Alto, zona 16 de Julio"
            />
          ) : null}
          <Input
            label="Tu WhatsApp"
            value={f.telefono}
            onChange={cambiar('telefono')}
            inputMode="tel"
            maxLength={20}
          />
          {error ? <p className="text-sm text-danger">{error}</p> : null}
          <div className="flex gap-2">
            <Button type="button" variant="secondary" onClick={() => setAbierto(false)}>
              Cancelar
            </Button>
            <Button type="submit" loading={enviando}>
              Enviar
            </Button>
          </div>
        </form>
      )}
    </Card>
  )
}
