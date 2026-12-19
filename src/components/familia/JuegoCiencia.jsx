import { useEffect, useState } from 'react'
import { NOMBRE_MOLDE, armarCiencia } from '../../lib/juegosFamilia/ciencias.js'

/** La voz del celular, para 1.° y 2.°. Sin voz, el texto sigue en pantalla. */
function decir(texto) {
  try {
    if (!('speechSynthesis' in window) || !texto) return
    window.speechSynthesis.cancel()
    const u = new SpeechSynthesisUtterance(String(texto))
    u.lang = 'es-ES'
    u.rate = 0.85
    window.speechSynthesis.speak(u)
  } catch {
    // sin voz
  }
}

/**
 * Los juegos de Ciencias Naturales y Sociales de la cartilla (lib/juegosFamilia/
 * ciencias.js). Seis moldes, dos formas de jugar: elegir una opción u ordenar.
 * No dan chispas ni mueven escaleras: al terminar, cuentan para la medalla del
 * tema.
 */
export default function JuegoCiencia({ juego, chico, volverTexto, onSalir, onTerminar }) {
  const [ronda, setRonda] = useState(() => armarCiencia(juego))
  const [i, setI] = useState(0)
  const [bien, setBien] = useState(0)
  const [hechas, setHechas] = useState([])
  const [vez, setVez] = useState(0)
  const paso = ronda.pasos[i]
  const fin = i >= ronda.pasos.length

  useEffect(() => {
    if (fin) onTerminar?.()
    // Sólo al llegar al final de esta ronda.
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [fin, vez])

  const siguiente = (aLaPrimera) => {
    if (aLaPrimera) setBien((b) => b + 1)
    if (paso.parte !== undefined) setHechas((h) => [...h, paso.parte])
    setI((x) => x + 1)
  }
  const otraVez = () => {
    setRonda(armarCiencia(juego))
    setI(0)
    setBien(0)
    setHechas([])
    setVez((v) => v + 1)
  }

  return (
    <section className="voz-letras juego-ciencia" aria-label={juego.nombre}>
      <div className="vl-barra">
        <button type="button" className="salir" onClick={onSalir}>
          ← {volverTexto}
        </button>
        <span className="vl-nombre">
          <span aria-hidden="true">{juego.emoji}</span> {juego.nombre}
        </span>
      </div>

      {!fin ? (
        <>
          <p className="vl-consigna">{juego.consigna}</p>
          <div className="jc-avance" aria-label={`Paso ${i + 1} de ${ronda.pasos.length}`}>
            {ronda.pasos.map((_, k) => (
              <span key={k} className={k < i ? 'hecho' : k === i ? 'aqui' : ''} />
            ))}
          </div>
          {ronda.hoja ? <Hoja ronda={ronda} hechas={hechas} actual={paso.parte} /> : null}
          {paso.tipo === 'orden' ? (
            <Orden key={`${vez}-${i}`} paso={paso} chico={chico} onListo={siguiente} />
          ) : (
            <Elegir key={`${vez}-${i}`} paso={paso} chico={chico} onListo={siguiente} />
          )}
        </>
      ) : (
        <div className="vl-fin">
          <div className="vl-fin-emoji" aria-hidden="true">
            🎉
          </div>
          <h2>¡Lo lograste!</h2>
          <p>
            {bien} de {ronda.pasos.length} a la primera. Este juego ya cuenta para la medalla del
            tema.
          </p>
          <p className="jc-molde">{NOMBRE_MOLDE[juego.molde]}</p>
          <div className="botones">
            <button type="button" className="jugar" onClick={otraVez}>
              Jugar otra vez
            </button>
            <button type="button" className="sec" onClick={onSalir}>
              {volverTexto}
            </button>
          </div>
        </div>
      )}
    </section>
  )
}

// ── arma el dibujo: la hoja con cada parte y su nombre ──────────────────────
function Hoja({ ronda, hechas, actual }) {
  return (
    <div className="vl-ordenar">
      {ronda.titulo ? <h3 className="vl-titulo">{ronda.titulo}</h3> : null}
      <ol className="vl-hoja jc-hoja">
        {ronda.hoja.map((h, k) => (
          <li key={k} className={hechas.includes(k) ? 'puesta' : k === actual ? 'aqui' : ''}>
            <small>
              <span aria-hidden="true">{h.emoji}</span> {h.pista}
            </small>
            <span>{hechas.includes(k) ? h.nombre : k === actual ? '¿…?' : '…'}</span>
          </li>
        ))}
      </ol>
    </div>
  )
}

// ── elegir una: canastas, mapa, parejas, ¿qué harías?, arma el dibujo ────────
function Elegir({ paso, chico, onListo }) {
  const [malas, setMalas] = useState([])
  const [ok, setOk] = useState(false)
  useEffect(() => {
    if (chico) decir(paso.tarjeta ? `${paso.tarjeta}. ${paso.pregunta}` : paso.pregunta)
  }, [chico, paso])
  const tocar = (op) => {
    if (ok || malas.includes(op)) return
    if (op !== paso.correcta) return setMalas((m) => [...m, op])
    setOk(true)
    if (chico) decir('¡Muy bien!')
  }
  return (
    <div className="vl-completar jc-elegir">
      {paso.tarjeta ? (
        <div className="jc-tarjeta">
          {paso.emoji ? (
            <span className="jc-emoji" aria-hidden="true">
              {paso.emoji}
            </span>
          ) : null}
          <span>{paso.tarjeta}</span>
        </div>
      ) : paso.emoji ? (
        <div className="jc-emoji grande" aria-hidden="true">
          {paso.emoji}
        </div>
      ) : null}
      <p className="vl-dato">{paso.pregunta}</p>
      <div className="vl-partes">
        {paso.ops.map((op) => (
          <button
            key={op}
            type="button"
            className={`vl-parte ${malas.includes(op) ? 'mal' : ''} ${ok && op === paso.correcta ? 'ok' : ''}`}
            disabled={malas.includes(op)}
            onClick={() => tocar(op)}
          >
            {op}
          </button>
        ))}
      </div>
      {malas.length && !ok ? <p className="vl-pista">Todavía no. Prueba otra.</p> : null}
      {ok ? (
        <button type="button" className="jugar" onClick={() => onListo(malas.length === 0)}>
          ¡Muy bien! Siguiente ›
        </button>
      ) : null}
    </div>
  )
}

// ── línea del tiempo: tocar los pasos en orden ──────────────────────────────
function Orden({ paso, chico, onListo }) {
  const [mezcla] = useState(() => {
    const ks = paso.pasos.map((_, k) => k)
    for (let a = ks.length - 1; a > 0; a--) {
      const b = Math.floor(Math.random() * (a + 1))
      ;[ks[a], ks[b]] = [ks[b], ks[a]]
    }
    return ks
  })
  const [puestas, setPuestas] = useState(0)
  const [mal, setMal] = useState(null)
  const [errores, setErrores] = useState(0)
  useEffect(() => {
    if (chico) decir(`${paso.titulo}. ¿Qué va primero?`)
  }, [chico, paso])
  const tocar = (k) => {
    if (k !== puestas) {
      setMal(k)
      setErrores((e) => e + 1)
      return
    }
    setMal(null)
    setPuestas(puestas + 1)
  }
  const listo = puestas >= paso.pasos.length
  return (
    <div className="vl-ordenar">
      <h3 className="vl-titulo">{paso.titulo}</h3>
      <ol className="vl-hoja">
        {paso.pasos.map((t, k) => (
          <li key={k} className={k < puestas ? 'puesta' : ''}>
            <small>{k + 1}.°</small>
            <span>{k < puestas ? t : '…'}</span>
          </li>
        ))}
      </ol>
      {!listo ? (
        <>
          <p className="vl-ayuda">
            {puestas === 0 ? '¿Qué va primero?' : '¿Qué va después?'} Toca el que sigue.
          </p>
          <div className="vl-partes">
            {mezcla
              .filter((k) => k >= puestas)
              .map((k) => (
                <button
                  key={k}
                  type="button"
                  className={`vl-parte ${mal === k ? 'mal' : ''}`}
                  onClick={() => tocar(k)}
                >
                  {paso.pasos[k]}
                </button>
              ))}
          </div>
          {mal !== null ? <p className="vl-pista">Todavía no. Piensa qué pasa antes.</p> : null}
        </>
      ) : (
        <button type="button" className="jugar" onClick={() => onListo(errores === 0)}>
          ¡Quedó en orden! Siguiente ›
        </button>
      )}
    </div>
  )
}
