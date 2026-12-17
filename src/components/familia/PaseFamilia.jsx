import { useState } from 'react'
import { DIAS_PRUEBA, PLANES_PASE } from '../../lib/paseFamilia.js'
import { traducirError } from '../../lib/traducirError.js'
import {
  PROMO_ILIMITADO,
  ULTIMO_DIA_FAMILIA_TEXTO,
  VENCE_FAMILIA_TEXTO,
  promoAbierta,
} from '../../lib/promoIlimitado.js'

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
      // Hasta el 31-01 se paga sólo la promo, sin créditos (dueño, 15-11-2026).
      s: promoAbierta(undefined, { familia: true })
        ? `${loDelMaestro}Todos los juegos hasta el ${VENCE_FAMILIA_TEXTO}: Bs. ${PROMO_ILIMITADO.precioFamilia} por hijo, Bs. ${PROMO_ILIMITADO.precioHermano} cada hermano ›`
        : delMaestro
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
export default function PaseFamilia(props) {
  // Hasta el 31-01 la familia paga sólo la promo por hijo (dueño, 15-11-2026).
  if (props.promo && !props.admin) return <PasePromo {...props} />
  return <PaseConCreditos {...props} />
}

/**
 * La promo de fin de año en lugar del pase con créditos: Bs 30 el primer hijo
 * y Bs 20 cada hermano, todos los juegos hasta el 31-01 (dueño, 17-12-2026). Se paga con el mismo
 * QR y comprobante que la recarga (`onRecargar` abre la promo de familia).
 */
function PasePromo({ hijo, pase, pagados = 0, onVolver, onRecargar }) {
  const { precioFamilia, precioHermano } = PROMO_ILIMITADO
  // Ya pagó la promo para otros hijos: éste se suma a Bs 20 (15-11-2026).
  if (pagados > 0) {
    return (
      <section className="pase">
        <div className="barra-camino">
          <button type="button" className="salir" onClick={onVolver}>
            ‹ Volver
          </button>
          <div className="bc-tit">♾️ Sumar a {hijo.apodo}</div>
        </div>
        <div className="pase-cab">
          <div className="pase-para">Ya pagó la promo de sus otros hijos</div>
          <div className="pase-estado">
            Sume a {hijo.apodo} por Bs. {precioHermano} y tendrá todos los juegos abiertos hasta el{' '}
            {VENCE_FAMILIA_TEXTO}.
          </div>
        </div>
        <div className="pase-planes" role="list">
          <div className="pase-plan activo" role="listitem">
            <span className="pp-nom">Hermano</span>
            <span className="pp-bs">
              Bs. <b>{precioHermano}</b>
            </span>
            <span className="pp-dia">hasta el {VENCE_FAMILIA_TEXTO}</span>
          </div>
        </div>
        <p className="pase-nota">
          Se paga una sola vez con QR de cualquier banco, sin créditos. Se compra hasta el{' '}
          {ULTIMO_DIA_FAMILIA_TEXTO}.
        </p>
        <button type="button" className="jugar" onClick={onRecargar}>
          Pagar Bs. {precioHermano} con QR
        </button>
      </section>
    )
  }
  return (
    <section className="pase">
      <div className="barra-camino">
        <button type="button" className="salir" onClick={onVolver}>
          ‹ Volver
        </button>
        <div className="bc-tit">♾️ Juegos ilimitados</div>
      </div>

      <div className="pase-cab">
        <div className="pase-para">Para {hijo.apodo} y sus hermanos</div>
        <div className="pase-estado">
          {pase?.estado === 'prueba'
            ? `Está en sus ${DIAS_PRUEBA} días de prueba gratis. Con la promo, sigue jugando hasta el ${VENCE_FAMILIA_TEXTO}.`
            : `Todos los juegos de Matemática y Lenguaje abiertos hasta el ${VENCE_FAMILIA_TEXTO}.`}
        </div>
      </div>

      <div className="pase-planes" role="list">
        <div className="pase-plan activo" role="listitem">
          <span className="pp-nom">Primer hijo</span>
          <span className="pp-bs">
            Bs. <b>{precioFamilia}</b>
          </span>
          <span className="pp-dia">hasta el {VENCE_FAMILIA_TEXTO}</span>
        </div>
        <div className="pase-plan" role="listitem">
          <span className="pp-nom">Cada hermano</span>
          <span className="pp-bs">
            Bs. <b>{precioHermano}</b>
          </span>
          <span className="pp-dia">más</span>
        </div>
      </div>

      <div className="pase-lista">
        <h3>Con la promo</h3>
        <ul>
          <li>🎮 Todos los juegos de cada hijo que pague</li>
          <li>🎈 Globos y ¿Verdad o mentira? en cada juego</li>
          <li>✨ Chispas y álbum de figuritas</li>
        </ul>
        <h3>Siempre gratis</h3>
        <ul className="gratis">
          <li>🏠 Las actividades en casa de cada aprendizaje</li>
          <li>🎮 El primer juego de cada materia</li>
        </ul>
        <p className="pase-nota">
          Se paga una sola vez con QR de cualquier banco, sin créditos, y no se renueva sola. Se
          compra hasta el {ULTIMO_DIA_FAMILIA_TEXTO}.
        </p>
      </div>

      <button type="button" className="jugar" onClick={onRecargar}>
        Pagar con QR
      </button>
    </section>
  )
}

function PaseConCreditos({ hijo, pase, saldo, admin, onVolver, onPagado, onRecargar }) {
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
              <li>✨ Chispas y álbum de figuritas</li>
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
