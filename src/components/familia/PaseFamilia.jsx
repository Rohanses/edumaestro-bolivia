import { useEffect, useRef, useState } from 'react'
import { DIAS_PRUEBA, PLANES_PASE } from '../../lib/paseFamilia.js'
import { traducirError } from '../../lib/traducirError.js'

// Las consultas se cargan al usarlas: este archivo lo importan los juegos, y
// así sus pruebas no arrastran el cliente de Supabase (ver CLAUDE.md, Node 20).
const pagos = () => import('../../lib/pagosQueries.js')
const familia = () => import('../../lib/familiaQueries.js')

const fechaLarga = (ms) =>
  new Date(ms).toLocaleDateString('es-BO', { weekday: 'long', day: 'numeric', month: 'long' })

/**
 * La franja del pase sobre las materias: cuánto le queda de prueba o de pase,
 * o que se terminó. Toda la franja abre la pantalla del pase.
 */
export function TarjetaPase({ hijo, pase, onAbrir }) {
  if (!pase || pase.estado === 'abierto') return null
  const txt = {
    prueba: {
      t: `🎁 Prueba gratis: ${pase.dias === 1 ? 'último día' : `quedan ${pase.dias} días`}`,
      s: `Todos los juegos de ${hijo.apodo} abiertos. Ver el Pase familia ›`,
    },
    pase: {
      t: `🎟️ Pase familia activo · ${pase.dias === 1 ? 'último día' : `${pase.dias} días`}`,
      s: `Hasta el ${fechaLarga(pase.hasta)}. Renovar ›`,
    },
    cerrado: {
      t: '🔒 Terminó el pase de juegos',
      s: `Desde Bs ${PLANES_PASE.semana.bs} la semana. Lo de casa y un juego por materia siguen gratis ›`,
    },
  }[pase.estado]
  return (
    <button type="button" className={`tarjeta-pase ${pase.estado}`} onClick={onAbrir}>
      <strong>{txt.t}</strong>
      <span>{txt.s}</span>
      {pase.estado === 'prueba' ? (
        <i className="pase-barra">
          <b style={{ width: `${(pase.dias / DIAS_PRUEBA) * 100}%` }} />
        </i>
      ) : null}
    </button>
  )
}

/**
 * Pagar el pase de UN hijo (dueño, 31-10-2026): Bs 5 la semana o Bs 10 el mes,
 * con el mismo QR que los maestros. Un paso por vez: elegir, pagar, subir la
 * foto. El pase se activa al subirla; el equipo lo confirma después.
 */
export default function PaseFamilia({ hijo, pase, onVolver, onPagado }) {
  const [plan, setPlan] = useState('mes')
  const [paso, setPaso] = useState('elegir') // elegir | pagar | listo
  const [qr, setQr] = useState('')
  const [foto, setFoto] = useState(null)
  const [enviando, setEnviando] = useState(false)
  const [error, setError] = useState('')
  const [resultado, setResultado] = useState(null)
  const archivo = useRef(null)
  const p = PLANES_PASE[plan]

  useEffect(() => {
    let vivo = true
    pagos()
      .then((m) => m.fetchConfigPago())
      .then((c) => vivo && setQr(c.qrUrl))
      .catch(() => {})
    return () => {
      vivo = false
    }
  }, [])

  const enviar = async () => {
    if (!foto) return
    setEnviando(true)
    setError('')
    try {
      const { pagarPaseHijo } = await familia()
      const r = await pagarPaseHijo({ hijoId: hijo.id, plan, monto: p.bs, file: foto })
      setResultado(r)
      setPaso('listo')
      onPagado?.(r.hijo)
    } catch (err) {
      setError(traducirError(err))
    } finally {
      setEnviando(false)
    }
  }

  return (
    <section className="pase">
      <div className="barra-camino">
        <button type="button" className="salir" onClick={onVolver}>
          ‹ Volver
        </button>
        <div className="bc-tit">🎟️ Pase familia</div>
      </div>

      {paso === 'listo' ? (
        <div className="pase-listo">
          <div className="pase-ic">{resultado?.pago?.adelantado ? '🎉' : '🧾'}</div>
          {resultado?.pago?.adelantado ? (
            <>
              <h2>¡Listo! {hijo.apodo} ya puede jugar</h2>
              <p>
                El pase de {p.nombre} está activo
                {resultado.hijo?.pase_hasta
                  ? ` hasta el ${fechaLarga(Date.parse(resultado.hijo.pase_hasta))}`
                  : ''}
                . Nuestro equipo revisa el comprobante en las próximas horas.
              </p>
            </>
          ) : (
            <>
              <h2>Recibimos su comprobante</h2>
              <p>
                Lo revisamos y activamos el pase de {hijo.apodo} en cuanto lo confirmemos. Las
                actividades en casa siguen abiertas mientras tanto.
              </p>
            </>
          )}
          <button type="button" className="jugar" onClick={onVolver}>
            Volver a los juegos
          </button>
        </div>
      ) : (
        <>
          <div className="pase-cab">
            <div className="pase-para">Para {hijo.apodo}</div>
            <div className="pase-estado">
              {pase?.estado === 'pase'
                ? `Tiene pase hasta el ${fechaLarga(pase.hasta)}. Si paga ahora, se suma.`
                : pase?.estado === 'prueba'
                  ? `Está en sus ${DIAS_PRUEBA} días de prueba gratis.`
                  : 'Abre todos los juegos de Matemática y Lenguaje.'}
            </div>
          </div>

          {paso === 'elegir' ? (
            <>
              <div className="pase-planes" role="radiogroup" aria-label="Elija el pase">
                {Object.entries(PLANES_PASE).map(([clave, x]) => (
                  <button
                    key={clave}
                    type="button"
                    role="radio"
                    aria-checked={plan === clave}
                    className={`pase-plan ${plan === clave ? 'activo' : ''}`}
                    onClick={() => setPlan(clave)}
                  >
                    {clave === 'mes' ? <em>Conviene</em> : null}
                    <span className="pp-nom">{x.nombre}</span>
                    <span className="pp-bs">
                      Bs <b>{x.bs}</b>
                    </span>
                    <span className="pp-dia">{x.dias} días de juegos</span>
                  </button>
                ))}
              </div>
              <div className="pase-lista">
                <h3>Con el pase</h3>
                <ul>
                  <li>🎮 Todos los juegos de {hijo.apodo}</li>
                  <li>🎈 Globos y ¿Verdad o mentira? en cada juego</li>
                  <li>🪙 Monedas y álbum de figuritas</li>
                </ul>
                <h3>Siempre gratis</h3>
                <ul className="gratis">
                  <li>🏠 Las actividades en casa de cada aprendizaje</li>
                  <li>🎮 El primer juego de cada materia</li>
                </ul>
                <p className="pase-nota">
                  El pase es por cada hijo. No se renueva solo: al terminar, usted decide.
                </p>
              </div>
              <button type="button" className="jugar" onClick={() => setPaso('pagar')}>
                Pagar Bs {p.bs} con QR
              </button>
            </>
          ) : (
            <div className="pase-pago">
              <ol>
                <li>
                  <strong>Pague Bs {p.bs}</strong> con la app de su banco escaneando este QR (o
                  guárdelo y súbalo en su app).
                  {qr ? (
                    <img src={qr} alt="QR de pago" className="pase-qr" />
                  ) : (
                    <span className="pase-nota"> Cargando el QR…</span>
                  )}
                </li>
                <li>
                  <strong>Suba la foto del comprobante.</strong>
                  <input
                    ref={archivo}
                    type="file"
                    accept="image/*"
                    className="sr-only"
                    onChange={(e) => setFoto(e.target.files?.[0] ?? null)}
                  />
                  <button
                    type="button"
                    className="sec pase-foto"
                    onClick={() => archivo.current?.click()}
                  >
                    {foto ? `📎 ${foto.name}` : '📷 Elegir la foto'}
                  </button>
                </li>
              </ol>
              {error ? <p className="pase-error">{error}</p> : null}
              <button type="button" className="jugar" disabled={!foto || enviando} onClick={enviar}>
                {enviando ? 'Enviando…' : `Enviar y activar ${p.nombre}`}
              </button>
              <button type="button" className="sec" onClick={() => setPaso('elegir')}>
                ‹ Cambiar de pase
              </button>
            </div>
          )}
        </>
      )}
    </section>
  )
}
