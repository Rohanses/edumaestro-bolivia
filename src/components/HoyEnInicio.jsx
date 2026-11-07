import { useNavigate } from 'react-router-dom'
import Card from './ui/Card.jsx'
import Button from './ui/Button.jsx'
import { fechaLarga, horarioDe } from '../lib/hoyEnClase.js'
import { nombreDia } from '../lib/horarioCuaderno.js'
import { desdeISO } from '../lib/calendarioEscolar.js'
import { hoySegunResumen, leerResumenHoy } from '../lib/resumenHoy.js'
import { cuantoFalta } from '../lib/hoyEnClase.js'
import useAhora from '../hooks/useAhora.js'

const ESTADO = {
  'en-curso': { texto: 'Ahora', clase: 'bg-success/15 text-success' },
  siguiente: { texto: 'Después', clase: 'bg-primary/10 text-primary' },
  terminada: { texto: 'Ya pasó', clase: 'bg-slate-100 text-slate-500' },
  'sin-hora': { texto: 'Hoy', clase: 'bg-primary/10 text-primary' },
}

/**
 * «Hoy: 5° A a las 08:00» en Inicio, con «Pasar lista» a un toque (ver
 * lib/resumenHoy.js). Sin cuaderno guardado en este equipo no muestra nada: el
 * resto de Inicio sigue igual.
 */
export default function HoyEnInicio({ userId, ahora: ahoraFijo }) {
  const navigate = useNavigate()
  // La hora avanza sola, para que «Ahora» no se quede en la clase de las 08:00.
  const reloj = useAhora()
  const ahora = ahoraFijo ?? reloj
  const minutos = ahora.getHours() * 60 + ahora.getMinutes()
  const hoy = hoySegunResumen(leerResumenHoy(userId), ahora)
  if (!hoy) return null
  const { items, proxima } = hoy

  return (
    <Card className="border-primary/30 bg-primary/5 p-4">
      <p className="text-xs font-semibold uppercase tracking-wide text-primary">
        Hoy, {fechaLarga(ahora)}
      </p>
      {items.length === 0 ? (
        <p className="mt-1 text-sm text-slate-600">
          Hoy no tienes clases.
          {proxima
            ? ` La próxima: ${nombreDia(desdeISO(proxima.fecha).getDay()).toLowerCase()} ${Number(
                proxima.fecha.slice(8),
              )} con ${proxima.curso.label}.`
            : ''}
        </p>
      ) : (
        <ul className="mt-2 space-y-2">
          {items.map(({ curso, bloque, estado }) => {
            const e = ESTADO[estado] ?? ESTADO['sin-hora']
            const completa = curso.total && curso.lista >= curso.total
            return (
              <li
                key={curso.id}
                className="flex flex-wrap items-center justify-between gap-2 rounded-xl border border-border bg-card p-3"
              >
                <div className="min-w-0">
                  <p className="flex flex-wrap items-center gap-2">
                    <span className="font-bold text-slate-800">{curso.label}</span>
                    {horarioDe(bloque) ? (
                      <span className="text-sm text-slate-500">{horarioDe(bloque)}</span>
                    ) : null}
                    <span className={`rounded-full px-2 py-0.5 text-xs font-semibold ${e.clase}`}>
                      {e.texto}
                    </span>
                    {cuantoFalta(bloque, minutos) ? (
                      <span className="text-xs font-semibold text-slate-600">{cuantoFalta(bloque, minutos)}</span>
                    ) : null}
                  </p>
                  <p className="text-xs text-slate-500">
                    {completa
                      ? 'Lista pasada'
                      : curso.lista
                        ? `Lista: ${curso.lista} de ${curso.total}`
                        : 'Lista sin pasar'}
                    {curso.ausentes
                      ? ` · ✈️ ${curso.ausentes} ${curso.ausentes === 1 ? 'ausente con tareas' : 'ausentes con tareas'}`
                      : ''}
                  </p>
                </div>
                <Button
                  variant={completa ? 'secondary' : 'primary'}
                  onClick={() => navigate('/cuaderno', { state: { pasarLista: curso.id } })}
                >
                  {completa ? 'Ver lista' : 'Pasar lista'}
                </Button>
              </li>
            )
          })}
        </ul>
      )}
    </Card>
  )
}
