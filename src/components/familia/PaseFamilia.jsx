import { useState } from 'react'
import { DIAS_PRUEBA, PLANES_PASE } from '../../lib/paseFamilia.js'
import { traducirError } from '../../lib/traducirError.js'

// Las consultas se cargan al usarlas: este archivo lo importan los juegos, y
// así sus pruebas no arrastran el cliente de Supabase (ver CLAUDE.md, Node 20).
const familia = () => import('../../lib/familiaQueries.js')

const fechaLarga = (ms) =>
  new Date(ms).toLocaleDateString('es-BO', { weekday: 'long', day: 'numeric', month: 'long' })

/**
 * La franja del pase sobre las materias: cuánto le queda de prueba o de pase,
 * o que se terminó. Toda la franja abre la pantalla del pase.
 */
export function TarjetaPase({ hijo, pase, onAbrir, delMaestro = null, corto = false }) {
  if (!pase || pase.estado === 'abierto') return null
  // Lo que mandó el maestro (un solo aprendizaje) sigue gratis siempre: la
  // franja lo dice, para que nadie crea que perdió el refuerzo de la escuela.
  const quien = delMaestro?.docente ? `Prof. ${delMaestro.docente}` : 'su maestro'
  const loDelMaestro = delMaestro ? `Lo que mandó ${quien} sigue gratis siempre. ` : ''
  const txt = {
    prueba: {
      t: `🎁 Prueba gratis: ${pase.dias === 1 ? 'último día' : `quedan ${pase.dias} días`}`,
      s: `Todos los juegos de ${hijo.apodo} abiertos. ${loDelMaestro}Ver el Pase familia ›`,
    },
    pase: {
      t: `🎟️ Pase familia activo · ${pase.dias === 1 ? 'último día' : `${pase.dias} días`}`,
      s: `Hasta el ${fechaLarga(pase.hasta)}. Renovar ›`,
    },
    cerrado: {
      // Quien nunca pagó terminó su PRUEBA, no un pase.
      t: pase.vencio ? '🔒 Terminó el pase de juegos' : '🔒 Terminó la prueba gratis',
      s: delMaestro
        ? `${loDelMaestro}Para los demás juegos, Pase desde ${PLANES_PASE.semana.creditos} créditos la semana ›`
        : `Desde ${PLANES_PASE.semana.creditos} créditos la semana. Lo de casa y un juego por materia siguen gratis ›`,
    },
  }[pase.estado]
  // Corta sólo mientras los juegos están abiertos: cuando se cierra, el texto
  // completo importa (qué sigue gratis y cuánto cuesta).
  const chico = corto && pase.estado !== 'cerrado'
  return (
    <button
      type="button"
      className={`tarjeta-pase ${pase.estado} ${chico ? 'corto' : ''}`}
      onClick={onAbrir}
      aria-label={chico ? `${txt.t}. Ver el Pase familia` : undefined}
    >
      <strong>
        {txt.t}
        {chico ? ' ›' : ''}
      </strong>
      {chico ? null : <span>{txt.s}</span>}
      {pase.estado === 'prueba' && !chico ? (
        <i className="pase-barra">
          <b style={{ width: `${(pase.dias / DIAS_PRUEBA) * 100}%` }} />
        </i>
      ) : null}
    </button>
  )
}

/**
 * Pagar el pase de UN hijo con créditos (dueño, 06-11-2026): 5 la semana, 10 el
 * mes. Si no le alcanza el saldo, «Recargar créditos» abre la misma recarga por
 * QR que usan los maestros (RecargaProvider, montado en Familia.jsx); al volver
 * con saldo, paga con un toque.
 */
export default function PaseFamilia({ hijo, pase, saldo, admin, onVolver, onPagado, onRecargar }) {
  const [plan, setPlan] = useState('mes')
  const [listo, setListo] = useState(null)
  const [enviando, setEnviando] = useState(false)
  const [error, setError] = useState('')
  const p = PLANES_PASE[plan]
  const alcanza = admin || (Number(saldo) || 0) >= p.creditos

  const pagar = async () => {
    setEnviando(true)
    setError('')
    try {
      const { pagarPaseConCreditos } = await familia()
      const r = await pagarPaseConCreditos({ hijoId: hijo.id, plan })
      setListo(r)
      onPagado?.(r.hijo)
    } catch (err) {
      setError(
        /sin_creditos/.test(err?.message ?? '')
          ? 'No le alcanzan los créditos. Recargue y vuelva a intentarlo.'
          : traducirError(err),
      )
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

      {listo ? (
        <div className="pase-listo">
          <div className="pase-ic">🎉</div>
          <h2>¡Listo! {hijo.apodo} ya puede jugar</h2>
          <p>
            El pase de {p.nombre} está activo
            {listo.hijo?.pase_hasta
              ? ` hasta el ${fechaLarga(Date.parse(listo.hijo.pase_hasta))}`
              : ''}
            .{listo.creditos != null && !admin ? ` Le quedan ${listo.creditos} créditos.` : ''}
          </p>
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
                  <b>{x.creditos}</b> créditos
                </span>
                <span className="pp-dia">{x.dias} días de juegos</span>
              </button>
            ))}
          </div>

          <p className="pase-saldo">
            {admin
              ? '⚡ Administrador: no se descuentan créditos.'
              : `🪙 Su saldo: ${Number(saldo) || 0} créditos`}
          </p>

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
              El pase es por cada hijo. No se renueva solo: al terminar, usted decide. Los créditos
              se compran con QR y no vencen.
            </p>
          </div>

          {error ? <p className="pase-error">{error}</p> : null}
          {alcanza ? (
            <button type="button" className="jugar" disabled={enviando} onClick={pagar}>
              {enviando
                ? 'Activando…'
                : admin
                  ? `Activar ${p.nombre}`
                  : `Pagar ${p.creditos} créditos y activar ${p.nombre}`}
            </button>
          ) : (
            <>
              <p className="pase-nota">
                Le faltan {p.creditos - (Number(saldo) || 0)} créditos para {p.nombre}.
              </p>
              <button type="button" className="jugar" onClick={onRecargar}>
                Recargar créditos con QR
              </button>
            </>
          )}
        </>
      )}
    </section>
  )
}
