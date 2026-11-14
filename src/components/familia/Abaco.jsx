import { useEffect, useMemo, useState } from 'react'
import {
  APRENDIZAJE_ABACO,
  MODOS_ABACO,
  RETOS_POR_RONDA,
  armarRonda,
  digitoDe,
  modosDelGrado,
  pista,
  pistaLlevar,
  ponerNumero,
  valorDe,
  varillasDe,
} from '../../lib/juegosFamilia/abaco.js'
import { sumarSegundos } from '../../lib/juegosFamilia/progreso.js'
import './abaco.css'

const NOMBRES = ['U', 'D', 'C', 'UM', 'DM']
const DEDOS = {
  formar: 'Pulgar: sube las cuentas de abajo. Índice: baja la cuenta de 5 y baja las de abajo.',
  sumar:
    'Amigos del 5: para sumar 4 sin cuentas libres, baja el 5 y quita 1. Amigos del 10: para sumar 9, sube 1 en la varilla de la izquierda y quita 1.',
  multiplicar: 'Suma el mismo número una vez tras otra. Toca «Revisar» después de cada vez.',
}

/**
 * El soroban del patio de juegos (lib/juegosFamilia/abaco.js). Se juega en
 * rondas de seis retos, como los demás juegos: resuelto al primer intento es
 * «solo»; con pista o al segundo intento, «con ayuda»; si se mira la respuesta,
 * «no». Así suma monedas y escalera en el aprendizaje del modo.
 *
 * `prDe(id)` da el avance del niño en cada aprendizaje: en 1.° «Formar números»
 * y «Sumar y restar» son aprendizajes distintos del Anexo 1.
 */
export default function Abaco({ hijo, prDe, onSalir, onTerminar }) {
  const [modo, setModo] = useState(null)
  useEffect(() => {
    if (!modo) return undefined
    const t = setInterval(() => sumarSegundos(hijo.id, 1), 1000)
    return () => clearInterval(t)
  }, [modo, hijo.id])
  if (!modo) return <Portada hijo={hijo} onSalir={onSalir} onElegir={setModo} />
  const id = APRENDIZAJE_ABACO[Number(hijo.grado)]?.[modo]
  return (
    <Ronda
      key={modo}
      hijo={hijo}
      modo={modo}
      nivel={prDe(id)?.nivel ?? 'N'}
      onSalir={() => setModo(null)}
      onTerminar={(fin) => onTerminar(fin, id)}
    />
  )
}

function Portada({ hijo, onSalir, onElegir }) {
  return (
    <section className="abaco abaco-portada" aria-label="El ábaco japonés">
      <div className="ab-hud">
        <button type="button" className="ab-redondo" aria-label="Volver" onClick={onSalir}>
          ‹
        </button>
        <span className="ab-titulo">🧮 El ábaco japonés</span>
      </div>
      <div className="ab-globo">
        <span aria-hidden="true">🦙</span>
        <p>
          ¡Hola, {hijo.apodo}! Este es un <b>soroban</b>. La cuenta de arriba vale 5 y las de abajo
          valen 1. Sólo cuentan las que tocan la viga del medio.
        </p>
      </div>
      <div className="ab-modos">
        {modosDelGrado(hijo.grado).map((k) => (
          <button key={k} type="button" className="ab-modo" onClick={() => onElegir(k)}>
            <span className="ab-ic" aria-hidden="true">
              {MODOS_ABACO[k].ic}
            </span>
            <span>
              <b>{MODOS_ABACO[k].nombre}</b>
              <span>{MODOS_ABACO[k].d}</span>
            </span>
            <span aria-hidden="true">›</span>
          </button>
        ))}
      </div>
      <p className="ab-nota">Seis retos por ronda. Al final ves cómo te fue.</p>
    </section>
  )
}

function Ronda({ hijo, modo, nivel, onSalir, onTerminar }) {
  const varillas = varillasDe(hijo.grado)
  const retos = useMemo(() => armarRonda(modo, hijo.grado, nivel), [modo, hijo.grado, nivel])
  const [i, setI] = useState(0)
  const [paso, setPaso] = useState(0)
  const [estado, setEstado] = useState(() => ponerNumero(retos[0].inicio, varillas))
  const [res, setRes] = useState([])
  // Cómo va el reto: intentos fallidos, si pidió pista o si miró la respuesta.
  const [marca, setMarca] = useState({ fallos: 0, pista: false, vio: false })
  const [msg, setMsg] = useState({ tipo: '', texto: '' })
  const [listo, setListo] = useState(false)
  const reto = retos[i]
  const meta = reto.pasos[paso]
  const actual = valorDe(estado)

  const mover = (k, cambio) => {
    if (listo) return
    setEstado((e) => e.map((v, j) => (j === k ? { ...v, ...cambio } : v)))
    setMsg({ tipo: '', texto: '' })
  }
  const terminarReto = (r) => {
    setRes((x) => [...x, r])
    setListo(true)
  }
  const revisar = () => {
    if (actual === meta) {
      if (paso < reto.pasos.length - 1) {
        setPaso(paso + 1)
        setMsg({ tipo: 'bien', texto: `¡Bien! Ya van ${paso + 1}. Suma otra vez ${reto.sumando}.` })
        return
      }
      terminarReto(marca.vio ? 'no' : marca.fallos || marca.pista ? 'ayuda' : 'solo')
      setMsg({
        tipo: 'bien',
        texto: `¡Muy bien! ${reto.tipo === 'formar' ? 'Formaste el' : 'Es'} ${meta}.`,
      })
      return
    }
    setMarca((m) => ({ ...m, fallos: m.fallos + 1 }))
    setMsg({
      tipo: 'mal',
      texto: `El ábaco muestra ${actual}. ${actual < meta ? 'Falta.' : 'Te pasaste.'} Mira varilla por varilla.`,
    })
  }
  const darPista = () => {
    setMarca((m) => ({ ...m, pista: true }))
    const llevar = paso === 0 && actual === reto.inicio ? pistaLlevar(reto) : null
    setMsg({ tipo: 'pista', texto: llevar ?? pista(reto, actual, meta) })
  }
  const verRespuesta = () => {
    setMarca((m) => ({ ...m, vio: true }))
    setEstado(ponerNumero(reto.pasos[reto.pasos.length - 1], varillas))
    terminarReto('no')
    setMsg({ tipo: 'pista', texto: `Así se ve el ${reto.pasos[reto.pasos.length - 1]}.` })
  }
  const siguiente = () => {
    if (i + 1 >= retos.length) return onTerminar({ res, errores: [], fallos: [], miniReto: false })
    setI(i + 1)
    setPaso(0)
    setEstado(ponerNumero(retos[i + 1].inicio, varillas))
    setMarca({ fallos: 0, pista: false, vio: false })
    setMsg({ tipo: '', texto: '' })
    setListo(false)
  }

  const enunciado =
    reto.tipo === 'multiplicar'
      ? `${reto.texto}: suma ${reto.sumando} (vez ${paso + 1} de ${reto.veces})`
      : reto.tipo === 'sumar'
        ? `${reto.texto} = ?`
        : reto.texto
  return (
    <section className="abaco" aria-label="El ábaco japonés">
      <div className="ab-hud">
        <button type="button" className="ab-redondo" aria-label="Volver" onClick={onSalir}>
          ‹
        </button>
        <span className="ab-titulo">{MODOS_ABACO[modo].nombre}</span>
        <span className="ab-puntos" aria-label={`Reto ${i + 1} de ${RETOS_POR_RONDA}`}>
          {retos.map((_, k) => (
            <i key={k} className={k < res.length ? res[k] : k === i ? 'ahora' : ''} />
          ))}
        </span>
      </div>
      <div className="ab-reto">
        <span aria-hidden="true">🦙</span>
        <div>
          <strong>{enunciado}</strong>
          <small>
            {reto.tipo === 'sumar'
              ? `El ${reto.inicio} ya está puesto.`
              : reto.tipo === 'multiplicar' && paso > 0
                ? `Llevas ${reto.pasos[paso - 1]}.`
                : 'Empieza por la izquierda.'}
          </small>
        </div>
      </div>
      <Soroban estado={estado} onMover={mover} conDigitos={nivel === 'N'} />
      <div className={`ab-msg ${msg.tipo}`} aria-live="polite">
        {msg.texto || DEDOS[modo]}
      </div>
      <div className="ab-botones">
        {listo ? (
          <button type="button" className="ab-btn" onClick={siguiente}>
            {i + 1 >= retos.length ? 'Ver cómo me fue ›' : 'Siguiente reto ›'}
          </button>
        ) : (
          <>
            <button type="button" className="ab-btn sec" onClick={darPista}>
              💡 Pista
            </button>
            {marca.fallos >= 2 ? (
              <button type="button" className="ab-btn sec" onClick={verRespuesta}>
                Ver cómo es
              </button>
            ) : (
              <button
                type="button"
                className="ab-btn sec"
                onClick={() => {
                  setEstado(ponerNumero(paso ? reto.pasos[paso - 1] : reto.inicio, varillas))
                  setMsg({ tipo: '', texto: '' })
                }}
              >
                Limpiar
              </button>
            )}
            <button type="button" className="ab-btn" onClick={revisar}>
              Revisar
            </button>
          </>
        )}
      </div>
    </section>
  )
}

/** El soroban: tocar una cuenta la lleva a la viga o la aleja, con las que la empujan. */
export function Soroban({ estado, onMover, conDigitos = false }) {
  const n = estado.length
  return (
    <div className="ab-marco">
      <div className="ab-soroban" style={{ gridTemplateColumns: `repeat(${n}, minmax(0, 1fr))` }}>
        {estado.map((v, k) => {
          const nombre = NOMBRES[n - 1 - k]
          return (
            <div key={k} className="ab-varilla">
              <div className="ab-cielo">
                <button
                  type="button"
                  className={`ab-cuenta ${v.cinco ? 'on' : ''}`}
                  aria-label={`${nombre}: cuenta de 5, ${v.cinco ? 'cuenta' : 'no cuenta'}`}
                  onClick={() => onMover(k, { cinco: !v.cinco })}
                />
              </div>
              <div className="ab-viga" />
              <div className="ab-tierra">
                {[0, 1, 2, 3].map((b) => {
                  const on = b < v.unos
                  return (
                    <button
                      key={b}
                      type="button"
                      className={`ab-cuenta ${on ? 'on' : ''}`}
                      style={{ '--b': b }}
                      aria-label={`${nombre}: cuenta de 1, ${on ? 'cuenta' : 'no cuenta'}`}
                      onClick={() => onMover(k, { unos: on ? b : b + 1 })}
                    />
                  )
                })}
              </div>
              <div className="ab-nombre">
                {/* En 🌱 se ve cuánto vale cada varilla; después se lee el ábaco solo. */}
                {conDigitos ? <b>{digitoDe(v)}</b> : null}
                {nombre}
              </div>
            </div>
          )
        })}
      </div>
    </div>
  )
}
