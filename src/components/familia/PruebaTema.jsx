import { useState } from 'react'
import { ICONO, img3d } from '../../lib/juegosFamilia/imagenes3d.js'
import { MEDALLAS, medallaDe, umbral } from '../../lib/juegosFamilia/pruebaTema.js'
import { conRelieve3d } from '../../lib/juegosFamilia/relieve3d.js'
import './pruebaTema.css'

const BUHO = '/familia/3d/cosas/buho.webp'
// Una opción que es sólo un dibujo (🚪, 🍕): se ve grande, como en el juego.
const SOLO_EMOJI = /^(\p{Extended_Pictographic}|\p{Emoji_Component}|\u200d|\ufe0f|\s)+$/u
const EMOJI = { oro: '🥇', plata: '🥈', bronce: '🥉' }
const sinHtml = (s) =>
  String(s ?? '')
    .replace(/<[^>]+>/g, '')
    .replace(/\s+/g, ' ')
    .trim()

/** El sello de una medalla en su círculo de arcilla. */
export function SelloMedalla({ id, grande = false, apagado = false }) {
  return (
    <span className={`pz-sello pz-${id} ${grande ? 'grande' : ''} ${apagado ? 'apagado' : ''}`}>
      <span aria-hidden="true">{EMOJI[id]}</span>
    </span>
  )
}

/**
 * La prueba del tema (lib/juegosFamilia/pruebaTema.js): 10 preguntas de los
 * juegos del tema, una por una, sin reloj y sin pistas. Al final, la medalla.
 * `onTerminar(aciertos)` guarda la medalla; `onOtra` arma otra prueba.
 */
export default function PruebaTema({
  tema,
  preguntas,
  mejor,
  onTerminar,
  onOtra,
  onSalir,
  titulo = `Prueba: ${tema.titulo}`,
  pie = `Las ${preguntas.length} preguntas salen de los juegos del tema, mezcladas.`,
  // Otra pantalla final (la prueba del reto de vacaciones no da medalla).
  renderFin = null,
}) {
  const [i, setI] = useState(0)
  const [elegida, setElegida] = useState(null)
  const [respuestas, setRespuestas] = useState([])
  const terminado = respuestas.length === preguntas.length

  if (terminado && renderFin)
    return renderFin({ aciertos: respuestas.filter((r) => r.bien).length, respuestas })
  if (terminado) {
    const aciertos = respuestas.filter((r) => r.bien).length
    const total = preguntas.length
    const m = medallaDe(aciertos, total)
    const errores = respuestas.filter((r) => !r.bien)
    const sig = [...MEDALLAS].reverse().find((x) => umbral(x, total) > aciertos)
    const dice = !m
      ? `¡Casi! Con ${umbral(MEDALLAS[2], total)} ganas el bronce. Juega otra vez los juegos y vuelve.`
      : m.id === 'oro'
        ? '¡Perfecto! Lo sabes todo de este tema.'
        : `¡Te faltan ${umbral(sig, total) - aciertos} para ${sig.id === 'oro' ? 'el oro' : 'la plata'}! Prueba otra vez cuando quieras.`
    return (
      <section className="prueba-tema pz-fin" aria-label="Resultado de la prueba">
        <div className="pz-medalla-grande">
          {m ? <SelloMedalla id={m.id} grande /> : <Ic n={ICONO.medalla} className="pz-gris" />}
          <h2>{m ? `¡${m.nombre}!` : '¡Buen intento!'}</h2>
          <p>
            {aciertos} de {preguntas.length} en {tema.titulo}
          </p>
        </div>
        <div className="pz-buho">
          <img src={BUHO} alt="El búho" />
          <p className="pz-globo">{dice}</p>
        </div>
        {errores.length ? (
          <div className="pz-errores">
            <strong>
              {errores.length === 1
                ? 'Te equivocaste en esta'
                : `Te equivocaste en estas ${errores.length}`}
            </strong>
            <ul>
              {errores.map((r) => (
                <li key={r.n}>
                  <span>{sinHtml(r.p.contexto ? `${r.p.contexto} ${r.p.texto}` : r.p.texto)}</span>{' '}
                  <b>{sinHtml(r.p.buena)}</b>
                </li>
              ))}
            </ul>
          </div>
        ) : null}
        <div className="pz-fila-medallas">
          {[...MEDALLAS].reverse().map((x) => (
            <span key={x.id} className={m?.id === x.id ? 'sel' : ''}>
              <SelloMedalla id={x.id} apagado={aciertos < umbral(x, total)} />
              {x.nombre} · {umbral(x, total)}
            </span>
          ))}
        </div>
        {mejor && (!m || MEDALLAS.indexOf(mejor) < MEDALLAS.indexOf(m)) ? (
          <p className="pz-mejor">
            Tu mejor medalla en este tema sigue siendo {mejor.nombre.toLowerCase()}.
          </p>
        ) : null}
        <div className="pz-botones">
          {m?.id !== 'oro' ? (
            <button type="button" className="pz-principal" onClick={onOtra}>
              {m ? 'Ir por el oro' : 'Probar otra vez'}
            </button>
          ) : null}
          <button type="button" className="pz-secundario" onClick={onSalir}>
            {errores.length ? 'Repasar esos juegos' : 'Volver al tema'}
          </button>
        </div>
      </section>
    )
  }

  const p = preguntas[i]
  const siguiente = () => {
    if (elegida === null) return
    const r = [...respuestas, { n: i, p, bien: elegida === p.buena }]
    setRespuestas(r)
    setElegida(null)
    if (r.length === preguntas.length)
      onTerminar(
        r.filter((x) => x.bien).length,
        preguntas.length,
        r.map((x) => x.bien),
      )
    else setI(i + 1)
  }
  return (
    <section className="prueba-tema" aria-label={titulo}>
      <div className="pz-arriba">
        <button
          type="button"
          className="pz-salir"
          aria-label="Salir de la prueba"
          onClick={onSalir}
        >
          ✕
        </button>
        <strong>{titulo}</strong>
      </div>
      <div className="pz-avance">
        <div>
          <span>
            Pregunta {i + 1} de {preguntas.length}
          </span>
          <span>Sin reloj · sin pistas</span>
        </div>
        <ol aria-hidden="true">
          {preguntas.map((_, k) => (
            <li
              key={k}
              className={
                k < respuestas.length
                  ? respuestas[k].bien
                    ? 'bien'
                    : 'mal'
                  : k === i
                    ? 'ahora'
                    : ''
              }
            />
          ))}
        </ol>
      </div>
      <div className="pz-buho pz-pregunta">
        <img src={BUHO} alt="El búho" />
        <div className="pz-globo">
          <small>De «{p.de}»</small>
          {p.lectura ? (
            <details className="pz-lectura">
              <summary>📖 Leer el texto{p.lectura.titulo ? `: ${p.lectura.titulo}` : ''}</summary>
              <div dangerouslySetInnerHTML={{ __html: p.lectura.texto }} />
            </details>
          ) : null}
          {p.contexto ? <p className="pz-contexto">{p.contexto}</p> : null}
          <p className="pz-texto" dangerouslySetInnerHTML={{ __html: p.texto }} />
        </div>
      </div>
      {p.serie ? (
        <div className="serie pz-serie">
          {p.serie.map((v, k) =>
            v === '?' ? (
              <span key={k} className="hueco">
                ?
              </span>
            ) : (
              <span key={k}>{v}</span>
            ),
          )}
        </div>
      ) : null}
      {p.visual ? (
        // El dibujo sale de los generadores (HTML propio, nunca del usuario), como en el juego.
        <div className="pz-visual" dangerouslySetInnerHTML={{ __html: conRelieve3d(p.visual) }} />
      ) : null}
      <div className={`pz-opciones ${p.opciones.some((o) => o.length > 18) ? 'largas' : ''}`}>
        {p.opciones.map((o) => (
          <button
            key={o}
            type="button"
            aria-pressed={elegida === o}
            className={`${elegida === o ? 'sel' : ''} ${SOLO_EMOJI.test(o) ? 'emoji' : ''}`}
            onClick={() => setElegida(o)}
            dangerouslySetInnerHTML={{ __html: o }}
          />
        ))}
      </div>
      <div className="pz-pie">
        <button
          type="button"
          className="pz-principal"
          disabled={elegida === null}
          onClick={siguiente}
        >
          {i + 1 === preguntas.length ? 'Terminar' : 'Siguiente'}
        </button>
        <p>{pie}</p>
      </div>
    </section>
  )
}

const Ic = ({ n, className = '' }) => (
  <img className={`ic3d ${className}`} src={img3d(n)} alt="" loading="lazy" />
)
