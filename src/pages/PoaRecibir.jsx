import { useState } from 'react'
import { Link, useLocation } from 'react-router-dom'
import Button from '../components/ui/Button.jsx'
import Card from '../components/ui/Card.jsx'
import { useAuth } from '../hooks/useAuth.js'
import {
  MESES,
  guardarDelColegio,
  leerDelColegio,
  leerEnlace,
  olvidarDelColegio,
} from '../lib/poa/poa.js'

/**
 * Lo que abre el MAESTRO cuando su director le manda el enlace del POA. El
 * objetivo viene después del «#» (no pasa por el servidor); al aceptarlo se
 * guarda en este aparato y entra solo en sus planificaciones nuevas. Si el
 * PDC ya tiene un objetivo escrito, no se pisa. Se abre aun sin sesión: el
 * paso por /login perdería el «#», así que se guarda y lo toma la cuenta que
 * entre después en este aparato.
 */
const meses = (e) =>
  e.desde === e.hasta ? MESES[e.desde - 1] : `${MESES[e.desde - 1]} a ${MESES[e.hasta - 1]}`

export default function PoaRecibir() {
  const { user } = useAuth()
  const { hash } = useLocation()
  const llegado = leerEnlace(hash)
  const uid = user?.id ?? null
  const [guardado, setGuardado] = useState(() => leerDelColegio(uid))
  const mismo = guardado && llegado && guardado.objetivo === llegado.objetivo && guardado.colegio === llegado.colegio
  const mostrado = llegado ?? guardado

  const aceptar = () => {
    guardarDelColegio(uid, llegado)
    setGuardado({ ...llegado })
  }
  const olvidar = () => {
    olvidarDelColegio(uid)
    setGuardado(null)
  }

  return (
    <div className="mx-auto max-w-2xl space-y-4 p-4">
      <h1 className="text-xl font-bold">📋 Objetivo del POA de tu colegio</h1>
      {!mostrado ? (
        <Card className="p-4 text-sm text-slate-600">
          Este enlace llegó incompleto. Pídele a tu director que te lo mande otra vez desde PDCFaster.
        </Card>
      ) : (
        <Card className="space-y-3 p-4">
          <p className="text-sm text-slate-500">
            {mostrado.colegio ? `U.E. ${mostrado.colegio} · ` : ''}Gestión {mostrado.gestion}
          </p>
          <blockquote className="rounded-xl bg-primary/5 p-3 text-sm text-slate-800">{mostrado.objetivo}</blockquote>
          {mostrado.eventos.length > 0 && (
            <div className="text-sm">
              <p className="font-semibold">Eventos del POA</p>
              <ul className="ml-5 list-disc text-slate-600">
                {mostrado.eventos.map((e) => (
                  <li key={e.nombre}>
                    {e.nombre} · {meses(e)}
                  </li>
                ))}
              </ul>
            </div>
          )}
          {llegado && !mismo ? (
            <>
              <Button onClick={aceptar}>✅ Usar en mis planificaciones</Button>
              {guardado && (
                <p className="text-xs text-slate-500">Reemplaza el objetivo del POA que tenías guardado.</p>
              )}
            </>
          ) : (
            <>
              <p className="rounded-xl bg-success/10 p-3 text-sm text-success">
                Listo. Va solo en tus planificaciones nuevas, y sus eventos aparecen al registrar una
                clase extra en el Cuaderno.
              </p>
              <div className="flex flex-wrap gap-2">
                <Link to={uid ? '/nuevo-pdc' : '/login'} className="inline-flex rounded-2xl btn-grad px-4 py-2.5 text-sm font-semibold text-white">
                  {uid ? 'Hacer un PDC' : 'Entrar a mi cuenta'}
                </Link>
                <Button variant="ghost" size="sm" onClick={olvidar}>
                  Quitar este objetivo
                </Button>
              </div>
            </>
          )}
        </Card>
      )}
    </div>
  )
}
