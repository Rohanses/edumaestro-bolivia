import { useEffect, useMemo, useState } from 'react'
import { RETOS_PATIO } from '../../../lib/juegosFamilia/patio.js'
import { sumarSegundos } from '../../../lib/juegosFamilia/progreso.js'
import './patio.css'

/**
 * El molde de los juegos del patio (dueño, 14-11-2026: «crea los juegos que
 * propusiste»). Todos se juegan igual que el ábaco: una portada para elegir el
 * modo y una ronda de retos. Resuelto al primer intento es «solo»; con pista o
 * al segundo intento, «con ayuda»; si se mira la respuesta, «no». Así cada
 * juego suma monedas y escalera en su aprendizaje del Anexo 1.
 *
 * Cada juego (components/familia/patio/juegos.jsx) da:
 *   modos(grado) → [{ k, nombre, d, ic }]   aprendizaje(grado, modo) → id
 *   armar(grado, nivel, modo) → retos        inicial(reto) → valor
 *   revisar(reto, valor) → { ok, msg }       pista(reto, valor) → texto
 *   respuesta(reto) → valor                  enunciado(reto) → { titulo, sub }
 *   Area({ reto, valor, setValor, listo, nivel }) → la parte para tocar
 */
export default function JuegoPatio({ juego, hijo, prDe, onSalir, onTerminar }) {
  const [modo, setModo] = useState(null)
  useEffect(() => {
    if (!modo) return undefined
    const t = setInterval(() => sumarSegundos(hijo.id, 1), 1000)
    return () => clearInterval(t)
  }, [modo, hijo.id])
  if (!modo) return <Portada juego={juego} hijo={hijo} onSalir={onSalir} onElegir={setModo} />
  const id = juego.aprendizaje(hijo.grado, modo)
  return (
    <Ronda
      key={modo}
      juego={juego}
      hijo={hijo}
      modo={modo}
      nivel={prDe(id)?.nivel ?? 'N'}
      onSalir={() => setModo(null)}
      onTerminar={(fin) => onTerminar(fin, id)}
    />
  )
}

function Portada({ juego, hijo, onSalir, onElegir }) {
  return (
    <section className={`pt-juego juego-${juego.id}`} aria-label={juego.titulo}>
      <div className="pt-hud">
        <button type="button" className="pt-redondo" aria-label="Volver" onClick={onSalir}>
          ‹
        </button>
        <span className="pt-titulo">
          {juego.ic} {juego.titulo}
        </span>
      </div>
      <div className="pt-globo">
        <span aria-hidden="true">🦙</span>
        <p>{juego.saludo(hijo)}</p>
      </div>
      <div className="pt-modos">
        {juego.modos(hijo.grado).map((m) => (
          <button key={m.k} type="button" className="pt-modo" onClick={() => onElegir(m.k)}>
            <span className="pt-ic" aria-hidden="true">
              {m.ic}
            </span>
            <span>
              <b>{m.nombre}</b>
              <span>{m.d}</span>
            </span>
            <span aria-hidden="true">›</span>
          </button>
        ))}
      </div>
      <p className="pt-nota">
        {juego.nota ?? `${RETOS_PATIO} retos por ronda. Al final ves cómo te fue.`}
      </p>
    </section>
  )
}

function Ronda({ juego, hijo, modo, nivel, onSalir, onTerminar }) {
  const retos = useMemo(
    () => juego.armar(hijo.grado, nivel, modo),
    [juego, hijo.grado, nivel, modo],
  )
  const [i, setI] = useState(0)
  const [valor, setValor] = useState(() => juego.inicial(retos[0]))
  const [res, setRes] = useState([])
  const [marca, setMarca] = useState({ fallos: 0, pista: false })
  const [msg, setMsg] = useState({ tipo: '', texto: '' })
  const [listo, setListo] = useState(false)
  const reto = retos[i]
  const { titulo, sub } = juego.enunciado(reto, nivel)

  const cambiar = (v) => {
    if (listo) return
    setValor(v)
    setMsg({ tipo: '', texto: '' })
  }
  const revisar = () => {
    const r = juego.revisar(reto, valor)
    if (r.ok) {
      setRes((x) => [...x, marca.fallos || marca.pista ? 'ayuda' : 'solo'])
      setListo(true)
      setMsg({ tipo: 'bien', texto: r.msg ?? '¡Muy bien!' })
      return
    }
    setMarca((m) => ({ ...m, fallos: m.fallos + 1 }))
    setMsg({ tipo: 'mal', texto: r.msg ?? 'Todavía no. Mira otra vez.' })
  }
  const darPista = () => {
    setMarca((m) => ({ ...m, pista: true }))
    setMsg({ tipo: 'pista', texto: juego.pista(reto, valor, nivel) })
  }
  const verRespuesta = () => {
    setValor(juego.respuesta(reto))
    setRes((x) => [...x, 'no'])
    setListo(true)
    setMsg({ tipo: 'pista', texto: juego.explicar?.(reto) ?? 'Así es. Mira bien para el próximo.' })
  }
  const siguiente = () => {
    if (i + 1 >= retos.length) return onTerminar({ res, errores: [], fallos: [], miniReto: false })
    setI(i + 1)
    setValor(juego.inicial(retos[i + 1]))
    setMarca({ fallos: 0, pista: false })
    setMsg({ tipo: '', texto: '' })
    setListo(false)
  }
  const { Area } = juego
  return (
    <section className={`pt-juego juego-${juego.id}`} aria-label={juego.titulo}>
      <div className="pt-hud">
        <button type="button" className="pt-redondo" aria-label="Volver" onClick={onSalir}>
          ‹
        </button>
        <span className="pt-titulo">
          {juego.modos(hijo.grado).find((m) => m.k === modo)?.nombre}
        </span>
        <span className="pt-puntos" aria-label={`Reto ${i + 1} de ${retos.length}`}>
          {retos.map((_, k) => (
            <i key={k} className={k < res.length ? res[k] : k === i ? 'ahora' : ''} />
          ))}
        </span>
      </div>
      <div className="pt-reto">
        <span aria-hidden="true">🦙</span>
        <div>
          <strong>{titulo}</strong>
          {sub ? <small>{sub}</small> : null}
        </div>
      </div>
      <Area reto={reto} valor={valor} setValor={cambiar} listo={listo} nivel={nivel} />
      <div className={`pt-msg ${msg.tipo}`} aria-live="polite">
        {msg.texto || juego.ayuda?.(reto, nivel) || ''}
      </div>
      <div className="pt-botones">
        {listo ? (
          <button type="button" className="pt-btn" onClick={siguiente}>
            {i + 1 >= retos.length ? 'Ver cómo me fue ›' : 'Siguiente ›'}
          </button>
        ) : (
          <>
            <button type="button" className="pt-btn sec" onClick={darPista}>
              💡 Pista
            </button>
            {marca.fallos >= 2 ? (
              <button type="button" className="pt-btn sec" onClick={verRespuesta}>
                Ver cómo es
              </button>
            ) : (
              <button
                type="button"
                className="pt-btn sec"
                onClick={() => cambiar(juego.inicial(reto))}
              >
                Limpiar
              </button>
            )}
            <button type="button" className="pt-btn" onClick={revisar}>
              Revisar
            </button>
          </>
        )}
      </div>
    </section>
  )
}

/** Respuestas para elegir: varios juegos preguntan así. */
export function Opciones({ opciones, valor, setValor, listo, etiqueta = (o) => o }) {
  return (
    <div className="pt-opciones" role="group" aria-label="Respuestas">
      {opciones.map((o) => (
        <button
          key={String(o)}
          type="button"
          className={`pt-op ${valor === o ? 'elegida' : ''}`}
          aria-pressed={valor === o}
          disabled={listo}
          onClick={() => setValor(o)}
        >
          {etiqueta(o)}
        </button>
      ))}
    </div>
  )
}
