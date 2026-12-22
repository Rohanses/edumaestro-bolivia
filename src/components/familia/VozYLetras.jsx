import { useEffect, useRef, useState } from 'react'
import { RESPUESTAS, armarVoz } from '../../lib/juegosFamilia/vozYLetras.js'

/**
 * Los juegos de hablar, leer en voz alta y escribir (lib/juegosFamilia/vozYLetras.js).
 * El niño juega; al final la mamá o el papá escucha o mira y dice cómo le fue
 * (Art. 52: estos aprendizajes no los califica el celular).
 */
export default function VozYLetras({ juego, hijo, onSalir, onTerminar, volverTexto }) {
  // «Otra vez» arma otro material (otra historia, otras palabras).
  const [{ vez, material }, setRonda] = useState(() => ({ vez: 0, material: armarVoz(juego) }))
  const [fase, setFase] = useState('jugar')
  const [cierre, setCierre] = useState(null)
  const grab = useGrabadora()

  const otraVez = () => {
    grab.borrar()
    setCierre(null)
    setFase('jugar')
    setRonda((r) => ({ vez: r.vez + 1, material: armarVoz(juego) }))
  }
  const listoJugar = () => setFase(juego.escribir ? 'escribir' : 'papa')

  return (
    <section className="voz-letras" aria-label={juego.nombre}>
      <div className="vl-barra">
        <button type="button" className="salir" onClick={onSalir}>
          ← {volverTexto}
        </button>
        <span className="vl-nombre">
          <span aria-hidden="true">{juego.emoji}</span> {juego.nombre}
        </span>
      </div>

      {fase === 'jugar' ? (
        <>
          <p className="vl-consigna">{juego.consigna}</p>
          {juego.molde === 'grabar' ? (
            <Grabar material={material} grab={grab} onListo={listoJugar} />
          ) : juego.molde === 'leerVoz' ? (
            <LeerVoz key={vez} material={material} onListo={listoJugar} />
          ) : juego.molde === 'ordenar' ? (
            <Ordenar key={vez} material={material} onListo={listoJugar} />
          ) : (
            <Completar key={vez} material={material} onListo={listoJugar} />
          )}
        </>
      ) : null}

      {fase === 'escribir' ? (
        <div className="vl-escribir">
          <TextoArmado juego={juego} material={material} />
          <p className="vl-tarea">
            <span aria-hidden="true">✏️</span> {juego.escribir}
          </p>
          <button type="button" className="jugar" onClick={() => setFase('papa')}>
            Ya lo escribí ›
          </button>
        </div>
      ) : null}

      {fase === 'papa' ? (
        <div className="vl-papa">
          <div className="papa-titulo">Para la mamá o el papá</div>
          {juego.molde === 'grabar' ? (
            grab.url ? (
              <>
                <p>Escuchen juntos la grabación de {hijo.apodo}:</p>
                <MiVoz url={grab.url} />
              </>
            ) : (
              <p>Pídanle que lo cuente otra vez en voz alta, mientras usted escucha.</p>
            )
          ) : juego.molde === 'leerVoz' ? (
            <p>¿Cómo leyó {hijo.apodo} en voz alta?</p>
          ) : (
            <p>Miren juntos lo que escribió en el cuaderno.</p>
          )}
          <p className="vl-fijarse">Fíjense si:</p>
          <ul className="vl-criterios">
            {juego.escuchar.map((c) => (
              <li key={c}>{c}</li>
            ))}
          </ul>
          <div className="vl-respuestas">
            {RESPUESTAS.map(([k, txt]) => (
              <button
                key={k}
                type="button"
                className={`vl-resp vl-${k}`}
                onClick={() => {
                  setCierre(onTerminar(k))
                  setFase('fin')
                }}
              >
                {txt}
              </button>
            ))}
          </div>
          <p className="vl-nota">
            Esto no es una nota: sirve para saber si repetir el juego otro día.
          </p>
        </div>
      ) : null}

      {fase === 'fin' ? (
        <div className="vl-fin">
          <div className="vl-fin-emoji" aria-hidden="true">
            🎉
          </div>
          <h2>¡Gracias por jugar juntos!</h2>
          {cierre?.msg ? <p>{cierre.msg}</p> : null}
          {cierre?.monedas?.ganadas ? (
            <p className="vl-chispas">+{cierre.monedas.ganadas} chispas ✨</p>
          ) : null}
          <div className="botones">
            <button type="button" className="jugar" onClick={otraVez}>
              Jugar otra vez
            </button>
            <button type="button" className="sec" onClick={onSalir}>
              {volverTexto}
            </button>
          </div>
        </div>
      ) : null}
    </section>
  )
}

// ── grabar: guía + grabadora ────────────────────────────────────────────────
function Grabar({ material, grab, onListo }) {
  return (
    <div className="vl-grabar">
      {material.titulo ? <h3 className="vl-titulo">{material.titulo}</h3> : null}
      <ol className="vl-guia">
        {material.guia.map(([e, t]) => (
          <li key={t}>
            <span className="vl-e" aria-hidden="true">
              {e}
            </span>
            <span>{t}</span>
          </li>
        ))}
      </ol>
      {material.ideas.length ? (
        <p className="vl-ideas">
          <b>Ideas:</b> {material.ideas.join(' · ')}
        </p>
      ) : null}
      <div className="vl-grabadora">
        {grab.estado === 'grabando' ? (
          <button type="button" className="vl-rec grabando" onClick={grab.parar}>
            <span className="vl-punto" aria-hidden="true" /> Grabando… {grab.segundos} s · Parar
          </button>
        ) : grab.estado === 'sin-micro' ? (
          <p className="vl-sin-micro">
            Este celular no deja grabar. No pasa nada: cuéntalo en voz alta a tu mamá o tu papá.
          </p>
        ) : (
          <button type="button" className="vl-rec" onClick={grab.empezar}>
            🎙️ {grab.url ? 'Grabar otra vez' : 'Grabar mi voz'}
          </button>
        )}
        {grab.url && grab.estado !== 'grabando' ? <MiVoz url={grab.url} /> : null}
      </div>
      <button
        type="button"
        className="jugar"
        disabled={grab.estado === 'grabando'}
        onClick={onListo}
      >
        {grab.url || grab.estado === 'sin-micro' ? '¡Listo! ›' : 'Lo conté sin grabar ›'}
      </button>
    </div>
  )
}

/** La voz del propio niño, recién grabada: no hay subtítulos que ponerle. */
function MiVoz({ url }) {
  // eslint-disable-next-line jsx-a11y/media-has-caption
  return <audio controls src={url} className="vl-audio" />
}

/**
 * La grabadora del celular. La voz queda en memoria (un blob de esta
 * pantalla): no se sube y se borra al salir.
 */
function useGrabadora() {
  const [estado, setEstado] = useState('listo')
  const [url, setUrl] = useState(null)
  const [segundos, setSegundos] = useState(0)
  const rec = useRef(null)
  const reloj = useRef(null)
  const urlRef = useRef(null)

  const soltar = () => {
    clearInterval(reloj.current)
    rec.current?.stream?.getTracks().forEach((t) => t.stop())
  }
  useEffect(
    () => () => {
      soltar()
      if (urlRef.current) URL.revokeObjectURL(urlRef.current)
    },
    [],
  )

  const borrar = () => {
    if (urlRef.current) URL.revokeObjectURL(urlRef.current)
    urlRef.current = null
    setUrl(null)
  }
  const empezar = async () => {
    try {
      if (!navigator.mediaDevices?.getUserMedia || typeof MediaRecorder === 'undefined')
        throw new Error('sin micrófono')
      const stream = await navigator.mediaDevices.getUserMedia({ audio: true })
      const r = new MediaRecorder(stream)
      const trozos = []
      r.ondataavailable = (e) => e.data.size && trozos.push(e.data)
      r.onstop = () => {
        soltar()
        borrar()
        const u = URL.createObjectURL(new Blob(trozos, { type: r.mimeType || 'audio/webm' }))
        urlRef.current = u
        setUrl(u)
        setEstado('grabado')
      }
      rec.current = r
      r.start()
      setSegundos(0)
      setEstado('grabando')
      reloj.current = setInterval(
        () =>
          setSegundos((s) => {
            // Dos minutos alcanzan: así no se llena la memoria del celular.
            if (s + 1 >= 120) r.state === 'recording' && r.stop()
            return s + 1
          }),
        1000,
      )
    } catch {
      setEstado('sin-micro')
    }
  }
  const parar = () => rec.current?.state === 'recording' && rec.current.stop()
  return { estado, url, segundos, empezar, parar, borrar }
}

// ── leerVoz: lee en voz alta y toca el dibujo ───────────────────────────────
function LeerVoz({ material, onListo }) {
  const [i, setI] = useState(0)
  const [mal, setMal] = useState(null)
  const [bien, setBien] = useState(false)
  const it = material.items[i]
  const tocar = (op) => {
    if (bien) return
    if (op !== it.dibujo) return setMal(op)
    setMal(null)
    setBien(true)
  }
  const seguir = () => {
    setBien(false)
    if (i + 1 >= material.items.length) return onListo()
    setI(i + 1)
  }
  return (
    <div className="vl-leer">
      <div className="vl-cuenta">
        {i + 1} de {material.items.length}
      </div>
      <p className={`vl-palabra ${it.leer.includes(' ') ? 'oracion' : ''}`}>{it.leer}</p>
      <p className="vl-ayuda">Léela en voz alta. Después toca su dibujo.</p>
      <div className="vl-dibujos">
        {it.ops.map((op) => (
          <button
            key={op}
            type="button"
            className={`vl-dibujo ${bien && op === it.dibujo ? 'ok' : ''} ${mal === op ? 'mal' : ''}`}
            onClick={() => tocar(op)}
            aria-label={`Dibujo ${op}`}
          >
            {op}
          </button>
        ))}
      </div>
      {mal ? <p className="vl-pista">Ese no es. Léela otra vez, despacito.</p> : null}
      {bien ? (
        <>
          {it.dato ? <p className="vl-dato">{it.dato}</p> : null}
          <button type="button" className="jugar" onClick={seguir}>
            {i + 1 >= material.items.length ? '¡Terminé! ›' : 'Siguiente ›'}
          </button>
        </>
      ) : null}
    </div>
  )
}

// ── ordenar: las partes de un texto, en orden ───────────────────────────────
function Ordenar({ material, onListo }) {
  const [hechas, setHechas] = useState(0)
  const [mal, setMal] = useState(null)
  const total = material.partes.length
  const tocar = (k) => {
    if (k !== hechas) return setMal(k)
    setMal(null)
    setHechas(hechas + 1)
  }
  return (
    <div className="vl-ordenar">
      <h3 className="vl-titulo">{material.titulo}</h3>
      <ol className="vl-hoja">
        {material.partes.map(([eti, txt], k) => (
          <li key={eti + k} className={k < hechas ? 'puesta' : ''}>
            <small>{eti}</small>
            <span>{k < hechas ? txt : '…'}</span>
          </li>
        ))}
      </ol>
      {hechas < total ? (
        <>
          <p className="vl-ayuda">¿Qué va ahora? Toca la parte que sigue.</p>
          <div className="vl-partes">
            {material.mezcla
              .filter((k) => k >= hechas)
              .map((k) => (
                <button
                  key={k}
                  type="button"
                  className={`vl-parte ${mal === k ? 'mal' : ''}`}
                  onClick={() => tocar(k)}
                >
                  {material.partes[k][1]}
                </button>
              ))}
          </div>
          {mal !== null ? (
            <p className="vl-pista">
              Todavía no. Ahora va: <b>{material.partes[hechas][0]}</b>.
            </p>
          ) : null}
        </>
      ) : (
        <button type="button" className="jugar" onClick={onListo}>
          ¡Quedó armada! ›
        </button>
      )}
    </div>
  )
}

// ── completar: la palabra de cada hueco ──────────────────────────────────────
function Completar({ material, onListo }) {
  const [hechas, setHechas] = useState(0)
  const [mal, setMal] = useState(null)
  const total = material.lineas.length
  const actual = material.lineas[hechas]
  const tocar = (op) => {
    if (op !== actual.ok) return setMal(op)
    setMal(null)
    setHechas(hechas + 1)
  }
  return (
    <div className="vl-completar">
      <h3 className="vl-titulo">{material.titulo}</h3>
      <ol className="vl-hoja">
        {material.lineas.map((l, k) => (
          <li key={l.texto} className={k < hechas ? 'puesta' : k === hechas ? 'aqui' : ''}>
            <span>
              {l.texto}
              <b className="vl-hueco">{k < hechas ? l.ok : '_____'}</b>
              {l.fin}
            </span>
          </li>
        ))}
      </ol>
      {actual ? (
        <>
          <p className="vl-ayuda">Toca la palabra que va en la línea {hechas + 1}.</p>
          <div className="vl-partes fila">
            {actual.ops.map((op) => (
              <button
                key={op}
                type="button"
                className={`vl-parte ${mal === op ? 'mal' : ''}`}
                onClick={() => tocar(op)}
              >
                {op}
              </button>
            ))}
          </div>
          {mal ? <p className="vl-pista">Esa no va. Lee la línea entera otra vez.</p> : null}
        </>
      ) : (
        <button type="button" className="jugar" onClick={onListo}>
          ¡Quedó completa! ›
        </button>
      )}
      <span className="sr-only">
        {hechas} de {total}
      </span>
    </div>
  )
}

/** El texto ya armado, para copiarlo en el cuaderno. */
function TextoArmado({ juego, material }) {
  const lineas =
    juego.molde === 'ordenar'
      ? material.partes.map(([, t]) => t)
      : (material.lineas ?? []).map((l) => `${l.texto}${l.ok}${l.fin}`)
  return (
    <div className="vl-armado">
      <h3 className="vl-titulo">{material.titulo}</h3>
      {lineas.map((t) => (
        <p key={t}>{t}</p>
      ))}
    </div>
  )
}
