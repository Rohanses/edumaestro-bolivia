import { useEffect, useState } from 'react'
import { decir } from './practicaDibujos.js'
import { ExplicaDibujo } from './ExplicaDibujo.jsx'
import { ejemplos } from '../../lib/juegosFamilia/tablero.js'

/**
 * Las mesas para manipular (lib/juegosFamilia/tablero.js): clasificar en
 * canastas y unir parejas. Se toca una tarjeta y después su lugar, porque
 * arrastrar con el dedo en un celular chico frustra a los de 1.° y 2.°.
 */

function Dibujo({ emoji }) {
  if (!emoji) return null
  if (emoji.startsWith('/')) return <img className="tb-img" src={emoji} alt="" loading="lazy" />
  return (
    <span className="tb-emoji" aria-hidden="true">
      {emoji}
    </span>
  )
}

/** Una tarjeta mal puesta dos veces ya no cuenta «a la primera» y se muestra dónde va. */
export function Clasifica({ paso, chico, onListo, onRepasar }) {
  const [elegida, setElegida] = useState(null)
  const [puestas, setPuestas] = useState({})
  const [fallos, setFallos] = useState({})
  const [aviso, setAviso] = useState(null)
  const quedan = paso.tarjetas.filter((t) => !(t.k in puestas))
  const listo = quedan.length === 0

  useEffect(() => {
    if (chico)
      decir(
        paso.mapa
          ? 'Toca una tarjeta y después su lugar.'
          : 'Toca una tarjeta y llévala a su canasta.',
      )
  }, [chico, paso])

  const tocarTarjeta = (t) => {
    setElegida(t.k)
    setAviso(null)
    if (chico) decir(t.texto)
  }
  const tocarCanasta = (g) => {
    const t = paso.tarjetas.find((x) => x.k === elegida)
    if (!t) {
      setAviso({ tipo: 'ayuda', texto: 'Primero toca una tarjeta de abajo.' })
      return
    }
    if (t.grupo === g) {
      setPuestas((p) => ({ ...p, [t.k]: g }))
      setElegida(null)
      setAviso({ tipo: 'bien', texto: `¡Sí! «${t.texto}» va en «${g}».` })
      if (chico) decir('¡Muy bien!')
      return
    }
    const n = (fallos[t.k] ?? 0) + 1
    setFallos((f) => ({ ...f, [t.k]: n }))
    // El error explicado (30-12-2026): la tabla «¿va aquí?» del búho.
    const dibujo = {
      tipo: 'canasta',
      tarjeta: t.texto,
      grupo: t.grupo,
      grupos: paso.grupos,
      ejemplos: ejemplos(paso.tarjetas, paso.grupos, t.k),
      elegido: g,
    }
    if (n >= 2) {
      // A la segunda, se lo mostramos y se pone solo: aprende viendo dónde va.
      setPuestas((p) => ({ ...p, [t.k]: t.grupo }))
      setElegida(null)
      setAviso({
        tipo: 'mal',
        texto: `«${t.texto}» va en «${t.grupo}». Ya la puse ahí: mírala.`,
        dibujo,
      })
    } else {
      setAviso({ tipo: 'mal', texto: `No va en «${g}». Piensa otra vez.`, dibujo })
    }
  }

  const bienALaPrimera = paso.tarjetas.filter((t) => !fallos[t.k]).length
  return (
    <div className="tb-mesa">
      <div className={`tb-canastas n${paso.grupos.length}`}>
        {paso.grupos.map((g) => (
          <button
            key={g}
            type="button"
            className={`tb-canasta ${paso.mapa ? 'lugar' : ''} ${elegida !== null ? 'lista' : ''}`}
            onClick={() => tocarCanasta(g)}
          >
            <b>
              {paso.mapa ? '📍' : '🧺'} {g}
            </b>
            <span className="tb-dentro">
              {paso.tarjetas
                .filter((t) => puestas[t.k] === g)
                .map((t) => (
                  <i key={t.k} className={fallos[t.k] >= 2 ? 'ayudada' : ''}>
                    {t.emoji && !t.emoji.startsWith('/') ? `${t.emoji} ` : ''}
                    {t.texto}
                  </i>
                ))}
            </span>
          </button>
        ))}
      </div>
      {aviso ? (
        <p className={`tb-aviso ${aviso.tipo}`} role="status">
          {aviso.texto}
          {aviso.tipo === 'mal' && onRepasar ? (
            <button type="button" className="pr-repasar en-pista" onClick={onRepasar}>
              📖 Repasa la lección
            </button>
          ) : null}
        </p>
      ) : (
        <p className="tb-aviso ayuda">
          {paso.mapa
            ? 'Toca una tarjeta y después su lugar.'
            : 'Toca una tarjeta y después su canasta.'}
        </p>
      )}
      {aviso?.dibujo ? <ExplicaDibujo d={aviso.dibujo} /> : null}
      {!listo ? (
        <div className="tb-tarjetas">
          {quedan.map((t) => (
            <button
              key={t.k}
              type="button"
              className={`tb-tarjeta ${elegida === t.k ? 'elegida' : ''}`}
              aria-pressed={elegida === t.k}
              onClick={() => tocarTarjeta(t)}
            >
              <Dibujo emoji={t.emoji} />
              <span>{t.texto}</span>
            </button>
          ))}
        </div>
      ) : (
        <div className="tb-listo">
          <p>
            ¡Mesa lista! {bienALaPrimera} de {paso.tarjetas.length} a la primera.
          </p>
          <button type="button" className="jugar" onClick={() => onListo(bienALaPrimera)}>
            Seguir
          </button>
        </div>
      )}
    </div>
  )
}

/** Unir parejas: se toca una de la izquierda y después su pareja. */
export function Une({ paso, chico, onListo, onRepasar }) {
  const [elegida, setElegida] = useState(null)
  const [unidas, setUnidas] = useState([])
  const [fallos, setFallos] = useState({})
  const [mal, setMal] = useState(null)
  const listo = unidas.length === paso.izq.length

  useEffect(() => {
    if (chico) decir('Toca una de la izquierda y después su pareja.')
  }, [chico, paso])

  const tocarDer = (d) => {
    if (elegida === null) return
    const a = paso.izq.find((x) => x.k === elegida)
    // Por texto: dos tarjetas escritas igual son la misma respuesta.
    const b = paso.der.find((x) => x.k === a.k)
    if (d.texto === b.texto) {
      setUnidas((u) => [...u, a.k])
      setElegida(null)
      setMal(null)
      if (chico) decir(`${a.texto}, ${b.texto}`)
      return
    }
    const n = (fallos[a.k] ?? 0) + 1
    setFallos((f) => ({ ...f, [a.k]: n }))
    setMal({
      der: d.k,
      texto:
        n >= 2 ? `Su pareja es «${b.texto}». Búscala y tócala.` : 'No es su pareja. Prueba otra.',
    })
  }

  const bienALaPrimera = paso.izq.filter((t) => !fallos[t.k]).length
  const color = (k) => `c${unidas.indexOf(k) % 5}`
  return (
    <div className="tb-mesa">
      {paso.titulo ? <h3 className="vl-titulo">{paso.titulo}</h3> : null}
      <div className="tb-une">
        <div className="tb-col">
          {paso.izq.map((t) => (
            <button
              key={t.k}
              type="button"
              disabled={unidas.includes(t.k)}
              className={`tb-tarjeta ${unidas.includes(t.k) ? `unida ${color(t.k)}` : ''} ${elegida === t.k ? 'elegida' : ''}`}
              aria-pressed={elegida === t.k}
              onClick={() => {
                setElegida(t.k)
                setMal(null)
                if (chico) decir(t.texto)
              }}
            >
              <Dibujo emoji={t.emoji} />
              <span>{t.texto}</span>
            </button>
          ))}
        </div>
        <div className="tb-col">
          {paso.der.map((d) => {
            const unida = unidas.includes(d.k)
            return (
              <button
                key={d.k}
                type="button"
                disabled={unida}
                className={`tb-tarjeta ${unida ? `unida ${color(d.k)}` : ''} ${mal?.der === d.k ? 'mal' : ''}`}
                onClick={() => tocarDer(d)}
              >
                <Dibujo emoji={d.emoji} />
                <span>{d.texto}</span>
              </button>
            )
          })}
        </div>
      </div>
      {mal ? (
        <p className="tb-aviso mal" role="status">
          {mal.texto}
          {onRepasar ? (
            <button type="button" className="pr-repasar en-pista" onClick={onRepasar}>
              📖 Repasa la lección
            </button>
          ) : null}
        </p>
      ) : !listo ? (
        <p className="tb-aviso ayuda">
          {elegida === null ? 'Toca una de la izquierda.' : 'Ahora toca su pareja a la derecha.'}
        </p>
      ) : null}
      {listo ? (
        <div className="tb-listo">
          <p>
            ¡Todas unidas! {bienALaPrimera} de {paso.izq.length} a la primera.
          </p>
          <button type="button" className="jugar" onClick={() => onListo(bienALaPrimera)}>
            Seguir
          </button>
        </div>
      ) : null}
    </div>
  )
}
