import { Suspense, lazy, useEffect, useState } from 'react'
import {
  SIN_FORMA,
  TODOS,
  VIAJES,
  anotar,
  armarRonda,
  banderaDe,
  esChico,
  guardarSellos,
  leerSellos,
  modosPara,
  paisPorIso,
  pistaExplorador,
  sellosDelViaje,
  tocoElPais,
  totalSellos,
} from '../../lib/juegosFamilia/explorador.js'
import {
  CONTINENTES,
  completo,
  continenteActual,
  continenteDe,
  leerPintados,
  pintadosDe,
} from '../../lib/juegosFamilia/pintaContinente.js'
import { datosMedalla, leerMedallas, listaMedallas } from '../../lib/juegosFamilia/medallas.js'
import PintaContinente from './PintaContinente.jsx'
import './explorador.css'

// d3 y el mapa del mundo se bajan recién cuando hace falta el globo.
const Globo = lazy(() => import('./Globo.jsx'))
const GloboPerezoso = (props) => (
  <Suspense fallback={<div className="terraqueo terraqueo-espera">Cargando el globo…</div>}>
    <Globo {...props} />
  </Suspense>
)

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

const VIAJE_DE = { sud: 'Sudamérica', ame: 'América', eur: 'Europa', mun: '' }
// Las islitas y los países chiquitos que el mapa no dibuja: el globo los pone como un punto.
const PUNTOS = TODOS.filter((p) => SIN_FORMA.includes(p.cod))

/**
 * La puerta a «Pinta tu continente» (25-11-2026): el primero del rincón, con
 * cuánto lleva pintado del continente que le toca y sus insignias.
 */
function TarjetaPinta({ hijo, onAbrir }) {
  const pintados = leerPintados(hijo)
  const c = continenteDe(continenteActual(pintados))
  const insignias = CONTINENTES.filter((x) => completo(x.k, pintados))
  const medallas = listaMedallas(leerMedallas(hijo), CONTINENTES)
  const unidad = c.mapa === 'bolivia' ? 'departamentos pintados' : 'países pintados'
  return (
    <button type="button" className="pinta-tarjeta" onClick={onAbrir}>
      <span className="pinta-tarjeta-ic" aria-hidden="true">
        🎨
      </span>
      <span>
        <b>Pinta tu continente</b>
        <small>
          {insignias.length === CONTINENTES.length
            ? '¡Bolivia, América y Europa pintadas! ✅ Ahora a ganar medallas'
            : `${c.nombre}: ${pintadosDe(c.k, pintados)} de ${c.paises.length} ${unidad}`}
          {medallas.length
            ? ` · ${medallas
                .slice(0, 6)
                .map((m) => datosMedalla(m.medalla).ic)
                .join('')}${medallas.length > 6 ? '…' : ''}`
            : ''}
        </small>
      </span>
      <i aria-hidden="true">▶</i>
    </button>
  )
}

/** Lo que dice cuando toca otro lugar del globo. */
function pistaGlobo(q, tocado, intentos) {
  const otro = tocado && tocado !== 'mar' ? paisPorIso(tocado) : null
  const dicho =
    tocado === 'mar'
      ? 'Ahí es el mar.'
      : otro
        ? `Ese es ${otro.nombre}.`
        : `Ese país no es ${q.pais.nombre}.`
  if (intentos >= 3)
    return `${dicho} Mira: el globo te muestra dónde está ${q.pais.nombre}. Tócalo.`
  const zona = VIAJE_DE[q.pais.viaje]
  return intentos >= 2 && zona
    ? `${dicho} Ayuda: está en ${zona}. Gira el globo y busca otra vez.`
    : `${dicho} Gira el globo y busca otra vez.`
}

/**
 * Tarjeta del patio. Va aparte de los juegos con monedas: banderas y capitales
 * no son de la Estrategia Nacional, así que su premio es el pasaporte.
 */
export function TarjetaExplorador({ hijo, onAbrir }) {
  const n = totalSellos(leerSellos(hijo))
  return (
    <button type="button" className="expl-tarjeta" onClick={onAbrir}>
      <span className="expl-tarjeta-banderas" aria-hidden="true">
        {['bo', 'pe', 'jp', 'br'].map((c) => (
          <img key={c} src={banderaDe(c)} alt="" loading="lazy" />
        ))}
      </span>
      <span>
        <b>🧭 El rincón del explorador</b>
        <small>
          Banderas y capitales · {n} de {TODOS.length} sellos en tu pasaporte
        </small>
      </span>
      <i aria-hidden="true">›</i>
    </button>
  )
}

function Bandera({ cod, grande = false }) {
  return (
    <img
      className={`expl-bandera ${grande ? 'grande' : ''}`}
      src={banderaDe(cod)}
      alt="Bandera"
      draggable="false"
    />
  )
}

/** El pasaporte: un sello por país que ya reconoce por su bandera y su capital. */
function Pasaporte({ viaje, sellos, chico }) {
  return (
    <div className="expl-pasaporte">
      {viaje.paises.map((p) => {
        const s = sellos[p.cod] ?? {}
        return (
          <div key={p.cod} className={`expl-sello ${s.sello ? 'ok' : ''}`}>
            <img src={banderaDe(p.cod)} alt="" loading="lazy" />
            <span>{p.nombre}</span>
            <small>
              {s.sello
                ? '✔ Sellado'
                : chico
                  ? '·'
                  : `${s.bandera ? '🚩' : '·'} ${s.capital ? '🏛️' : '·'}`}
            </small>
          </div>
        )
      })}
    </div>
  )
}

export default function Explorador({ hijo, onVolver }) {
  const [sellos, setSellosS] = useState(() => leerSellos(hijo))
  const [viajeK, setViajeK] = useState(VIAJES[0].k)
  const [juego, setJuego] = useState(null)
  const [pintando, setPintando] = useState(false)
  const setSellos = (s) => {
    setSellosS(s)
    guardarSellos(hijo, s)
  }
  const viaje = VIAJES.find((v) => v.k === viajeK)
  const chico = esChico(hijo.grado)
  const q0 = juego?.ronda[juego.i]
  // En 1.° y 2.° cada pregunta se dice en voz alta.
  useEffect(() => {
    if (chico && q0) decir(q0.pregunta)
  }, [chico, q0])

  const empezar = (modo) =>
    setJuego({
      modo,
      ronda: armarRonda(viajeK, modo, sellos),
      i: 0,
      malas: [],
      bien: false,
      aLaPrimera: 0,
      antes: sellosDelViaje(viajeK, sellos),
    })

  if (pintando)
    return (
      <PintaContinente
        hijo={hijo}
        onVolver={() => {
          // Pintar también sella el pasaporte: se vuelve a leer.
          setSellosS(leerSellos(hijo))
          setPintando(false)
        }}
      />
    )

  if (juego) {
    const q = juego.ronda[juego.i]
    const fin = !q
    if (fin) {
      const nuevos = sellosDelViaje(viajeK, sellos) - juego.antes
      return (
        <section className="expl">
          <div className="expl-fin">
            <div className="expl-fin-ic" aria-hidden="true">
              {nuevos > 0 ? '🛂' : '🧭'}
            </div>
            <h2>¡Viaje terminado!</h2>
            <p>
              Acertaste <b>{juego.aLaPrimera}</b> de {juego.ronda.length} a la primera.
            </p>
            <p>
              {nuevos > 0
                ? `Ganaste ${nuevos} ${nuevos === 1 ? 'sello nuevo' : 'sellos nuevos'} en tu pasaporte.`
                : chico
                  ? 'Un país se sella cuando encuentras su bandera a la primera.'
                  : 'Un país se sella cuando aciertas su bandera y su capital a la primera. ¡Juega las dos!'}
            </p>
            <div className="expl-fin-botones">
              <button type="button" className="expl-btn" onClick={() => empezar(juego.modo)}>
                Otra ronda
              </button>
              <button type="button" className="expl-btn claro" onClick={() => setJuego(null)}>
                Ver mi pasaporte
              </button>
            </div>
          </div>
        </section>
      )
    }

    const tocar = (op, k) => {
      if (juego.bien || juego.malas.includes(k)) return
      if (op !== q.ok) {
        if (chico) decir(pistaExplorador(q, k))
        return setJuego({ ...juego, malas: [...juego.malas, k] })
      }
      const primera = juego.malas.length === 0
      if (chico) decir(`¡Muy bien! Esa es la bandera de ${q.pais.nombre}.`)
      setSellos(anotar(sellos, q, primera, { soloBandera: chico }))
      setJuego({ ...juego, bien: true, aLaPrimera: juego.aLaPrimera + (primera ? 1 : 0) })
    }
    const tocarGlobo = (iso, grados) => {
      if (juego.bien) return
      if (!tocoElPais(q.pais, iso, grados)) {
        const malas = [...juego.malas, iso ?? 'mar']
        if (chico) decir(pistaGlobo(q, iso ?? 'mar', malas.length))
        return setJuego({ ...juego, malas })
      }
      const primera = juego.malas.length === 0
      if (chico) decir(`¡Muy bien! Ahí está ${q.pais.nombre}.`)
      setJuego({ ...juego, bien: true, aLaPrimera: juego.aLaPrimera + (primera ? 1 : 0) })
    }
    const ultimaMala = juego.malas.at(-1)
    const enGlobo = q.modo === 'globo'
    return (
      <section className="expl">
        <div className="expl-barra">
          <button type="button" className="salir" onClick={() => setJuego(null)}>
            ‹ Salir
          </button>
          <span>
            {viaje.ic} {juego.i + 1} de {juego.ronda.length}
          </span>
        </div>
        <div className="expl-pregunta">
          {q.modo === 'bandera' ? <Bandera cod={q.pais.cod} grande /> : null}
          {q.modo === 'capital' ? (
            <div className="expl-pais">
              <Bandera cod={q.pais.cod} />
              <b>{q.pais.nombre}</b>
            </div>
          ) : null}
          <h2>
            {q.pregunta}
            {chico ? (
              <button
                type="button"
                className="expl-oir"
                aria-label="Escuchar otra vez"
                onClick={() => decir(q.pregunta)}
              >
                🔊
              </button>
            ) : null}
          </h2>
          {enGlobo ? (
            <GloboPerezoso
              foco={q.pais}
              mostrarFoco={juego.bien || juego.malas.length >= 3}
              marcado={juego.bien ? null : ultimaMala}
              onTocar={tocarGlobo}
              puntos={PUNTOS}
            />
          ) : null}
        </div>
        <div className={`expl-ops ${q.modo === 'elige' ? 'banderas' : ''}`}>
          {q.ops.map((op, k) => {
            const mala = juego.malas.includes(k)
            const esOk = juego.bien && op === q.ok
            return (
              <button
                key={op}
                type="button"
                className={`expl-op ${mala ? 'mala' : ''} ${esOk ? 'ok' : ''}`}
                disabled={mala || (juego.bien && !esOk)}
                onClick={() => tocar(op, k)}
              >
                {q.modo === 'elige' ? <Bandera cod={op} /> : op}
              </button>
            )
          })}
        </div>
        {juego.bien ? (
          <div className="expl-bien" role="status">
            <p>
              {juego.malas.length === 0 ? '¡Muy bien! ' : '¡Eso es! '}
              {enGlobo
                ? `Ahí está ${q.pais.nombre}. Su capital es ${q.pais.capital} (★).`
                : q.modo === 'capital'
                  ? `${q.pais.capital} es la capital de ${q.pais.nombre}.`
                  : `Esa es la bandera de ${q.pais.nombre}.`}
            </p>
            {q.pais.nota ? <p className="expl-nota">📌 {q.pais.nota}</p> : null}
            {/* Después de cada acierto, el país y su capital en el globo. */}
            {enGlobo ? null : <GloboPerezoso foco={q.pais} puntos={PUNTOS} />}
            <button
              type="button"
              className="expl-btn"
              onClick={() => setJuego({ ...juego, i: juego.i + 1, malas: [], bien: false })}
            >
              {juego.i + 1 < juego.ronda.length ? 'Siguiente ›' : 'Terminar'}
            </button>
          </div>
        ) : ultimaMala !== undefined ? (
          <div className="expl-mal" role="status">
            {q.modo === 'bandera' ? <Bandera cod={q.de[ultimaMala].cod} /> : null}
            <p>
              {enGlobo
                ? pistaGlobo(q, ultimaMala, juego.malas.length)
                : pistaExplorador(q, ultimaMala)}
            </p>
          </div>
        ) : null}
      </section>
    )
  }

  return (
    <section className="expl">
      <button type="button" className="salir" onClick={onVolver}>
        ‹ Volver
      </button>
      <header className="expl-cab">
        <h2>🧭 El rincón del explorador</h2>
        <p>
          {chico
            ? `Viaja por el mundo con ${hijo.apodo}. Te digo un país y tú buscas su bandera o lo encuentras en el globo. Cada bandera que encuentras a la primera gana un sello.`
            : `Viaja por el mundo con ${hijo.apodo}. Cada país que reconoces por su bandera y por su capital (a la primera) gana un sello en tu pasaporte.`}
        </p>
      </header>
      <TarjetaPinta hijo={hijo} onAbrir={() => setPintando(true)} />
      <p className="expl-sub">O juega por partes:</p>
      <div className="expl-viajes" role="tablist" aria-label="Viajes">
        {VIAJES.map((v) => (
          <button
            key={v.k}
            type="button"
            role="tab"
            aria-selected={v.k === viajeK}
            className={`expl-viaje ${v.k === viajeK ? 'activo' : ''}`}
            onClick={() => setViajeK(v.k)}
          >
            <span aria-hidden="true">{v.ic}</span>
            <b>{v.nombre}</b>
            <small>
              {sellosDelViaje(v.k, sellos)} / {v.paises.length} 🛂
            </small>
          </button>
        ))}
      </div>
      <p className="expl-sub">{viaje.d}. ¿Cómo quieres jugar?</p>
      <div className="expl-modos">
        {modosPara(hijo.grado).map((m) => (
          <button key={m.k} type="button" className="expl-modo" onClick={() => empezar(m.k)}>
            <span aria-hidden="true">{m.ic}</span>
            <span>
              <b>{m.nombre}</b>
              <small>{m.d}</small>
            </span>
            <i aria-hidden="true">▶</i>
          </button>
        ))}
      </div>
      <h3 className="expl-h3">Mi pasaporte · {viaje.nombre}</h3>
      <Pasaporte viaje={viaje} sellos={sellos} chico={chico} />
      {chico ? null : (
        <p className="expl-leyenda">🚩 ya reconoce la bandera · 🏛️ ya sabe la capital</p>
      )}
    </section>
  )
}
