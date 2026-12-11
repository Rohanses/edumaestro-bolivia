import { Suspense, lazy, useEffect, useState } from 'react'
import {
  SIN_FORMA,
  TODOS,
  anotar,
  banderaDe,
  esChico,
  guardarSellos,
  leerSellos,
  paisPorIso,
  tocoElPais,
} from '../../lib/juegosFamilia/explorador.js'
import {
  CONTINENTES,
  DIFERENCIA,
  GRUPOS,
  armarTramo,
  completo,
  conRepaso,
  continenteActual,
  continenteDe,
  grupoCompleto,
  grupoDe,
  guardarPintados,
  leerPintados,
  pintadosDe,
  pistaPinta,
} from '../../lib/juegosFamilia/pintaContinente.js'
import { img3d } from '../../lib/juegosFamilia/imagenes3d.js'
import { useMascota } from '../../lib/juegosFamilia/mascota.js'

const Globo = lazy(() => import('./Globo.jsx'))
const GloboPerezoso = (props) => (
  <Suspense fallback={<div className="terraqueo terraqueo-espera">Cargando el globo…</div>}>
    <Globo {...props} />
  </Suspense>
)

const PUNTOS = TODOS.filter((p) => SIN_FORMA.includes(p.cod))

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

/** Kusi (o la mascota elegida) dice lo que hay que hacer; con 🔊 se escucha. */
function Dice({ children, voz }) {
  const m = useMascota()
  return (
    <div className="pinta-dice">
      <img src={img3d(m.img)} alt={m.nombre} />
      <p aria-live="polite">
        {children}
        <button type="button" className="expl-oir" aria-label="Escuchar" onClick={() => decir(voz)}>
          🔊
        </button>
      </p>
    </div>
  )
}

const Bandera = ({ cod, grande }) => (
  <img
    className={`expl-bandera ${grande ? 'grande' : ''}`}
    src={banderaDe(cod)}
    alt="Bandera"
    draggable="false"
  />
)

/** La tira de arriba: una casilla por país del continente, con su bandera si ya está pintado. */
function Tira({ cont, pintados }) {
  return (
    <div className="pinta-tira" aria-hidden="true">
      {cont.paises.map((p) => (
        <span
          key={p.cod}
          style={pintados[p.cod] ? { backgroundImage: `url(${banderaDe(p.cod)})` } : undefined}
        />
      ))}
    </div>
  )
}

const PASOS = ['Bandera', 'Globo', 'Capital']
function Pasos({ paso }) {
  const k = { bandera: 0, globo: 1, capital: 2, listo: 3 }[paso]
  return (
    <div className="pinta-pasos">
      {PASOS.map((l, i) => (
        <span key={l} className={i < k ? 'ok' : i === k ? 'on' : ''}>
          {i < k ? '✔ ' : ''}
          {l}
        </span>
      ))}
    </div>
  )
}

/**
 * «Pinta tu continente»: bandera → ubicarlo en el globo → capital, y el país
 * queda pintado con su bandera hasta completar el continente.
 */
export default function PintaContinente({ hijo, onVolver }) {
  const chico = esChico(hijo.grado)
  const [pintados, setPintadosS] = useState(() => leerPintados(hijo))
  const [contK, setContK] = useState(() => continenteActual(leerPintados(hijo)))
  const [juego, setJuego] = useState(null)
  const cont = continenteDe(contK)
  const setPintados = (p) => {
    setPintadosS(p)
    guardarPintados(hijo, p)
  }
  const listaPintados = TODOS.filter((p) => pintados[p.cod])
  const vistaCont = { centro: cont.centro, zoomBase: cont.zoom, puntos: PUNTOS }

  const it = juego?.tramo[juego.i]
  const repaso = it?.tipo === 'repaso'
  // El primer paso de cada país. El repaso es una sola pregunta, que va
  // cambiando: bandera, globo o capital.
  const paso = juego?.paso ?? (it ? (repaso ? it.modo : 'bandera') : null)
  // En 1.° y 2.° cada consigna se dice en voz alta.
  const consigna = !it
    ? ''
    : repaso && paso !== 'listo'
      ? paso === 'globo'
        ? `Repaso. ¿Dónde está ${it.pais.nombre}? Tócalo en el globo.`
        : paso === 'capital'
          ? `Repaso. ¿Cuál es la capital de ${it.pais.nombre}?`
          : chico
            ? `Repaso. ¿Cuál es la bandera de ${it.pais.nombre}?`
            : 'Repaso. ¿De qué país es esta bandera?'
      : paso === 'bandera'
        ? chico
          ? `Busca la bandera de ${it.pais.nombre}.`
          : '¿De qué país es esta bandera?'
        : paso === 'globo'
          ? `Eso es, ${it.pais.nombre}. Ahora búscalo en el globo y tócalo.`
          : paso === 'capital'
            ? chico
              ? `La capital de ${it.pais.nombre} es ${it.pais.capital}. Dilo en voz alta con tu papá o tu mamá.`
              : `¿Cuál es la capital de ${it.pais.nombre}?`
            : ''
  useEffect(() => {
    if (chico && consigna) decir(consigna)
  }, [chico, consigna])

  const empezar = (k = contK) =>
    setJuego({
      tramo: armarTramo(k, pintados, hijo.grado),
      i: 0,
      paso: null,
      malas: [],
      fallos: 0,
      primera: {},
      nuevos: 0,
      completoAntes: completo(k, pintados),
    })
  // ---------- fuera del juego: el continente y su globo ----------
  if (!juego) {
    const n = pintadosDe(contK, pintados)
    const total = cont.paises.length
    const lleno = n === total
    const faltan = total - n
    return (
      <section className="expl pinta">
        <button type="button" className="salir" onClick={onVolver}>
          ‹ Volver
        </button>
        <header className="pinta-cab">
          <h2>🎨 Pinta tu continente</h2>
          <p>
            Por cada país: reconoce su bandera, búscalo en el globo y {chico ? 'escucha' : 'elige'}{' '}
            su capital. Entonces se pinta con su bandera.
          </p>
        </header>
        <div className="pinta-grupos" role="group" aria-label="Continente">
          {GRUPOS.map((g) => {
            const n = g.regiones.reduce((a, c) => a + pintadosDe(c.k, pintados), 0)
            const total = g.regiones.reduce((a, c) => a + c.paises.length, 0)
            return (
              <button
                key={g.k}
                type="button"
                aria-pressed={g.k === cont.grupo}
                className={g.k === cont.grupo ? 'activo' : ''}
                onClick={() =>
                  g.k !== cont.grupo &&
                  setContK((g.regiones.find((c) => !completo(c.k, pintados)) ?? g.regiones[0]).k)
                }
              >
                <span aria-hidden="true">{grupoCompleto(g.k, pintados) ? '🏅' : g.ic}</span>{' '}
                {g.nombre}{' '}
                <small>
                  {n} / {total}
                </small>
              </button>
            )
          })}
        </div>
        <div className="pinta-conts" role="tablist" aria-label="Regiones">
          {grupoDe(cont.grupo).regiones.map((c) => (
            <button
              key={c.k}
              type="button"
              role="tab"
              aria-selected={c.k === contK}
              className={`expl-viaje ${c.k === contK ? 'activo' : ''}`}
              onClick={() => setContK(c.k)}
            >
              <span aria-hidden="true">{completo(c.k, pintados) ? '🏅' : c.ic}</span>
              <b>{c.nombre}</b>
              <small>
                {pintadosDe(c.k, pintados)} / {c.paises.length}
              </small>
            </button>
          ))}
        </div>
        <GloboPerezoso key={contK} pintados={listaPintados} {...vistaCont} />
        <Tira cont={cont} pintados={pintados} />
        <Dice
          voz={
            lleno
              ? `¡Completaste ${cont.nombre}! Puedes repasarlo cuando quieras.`
              : `Te faltan ${faltan} países para completar ${cont.nombre}.`
          }
        >
          {lleno ? (
            <>
              ¡Completaste <b>{cont.nombre}</b>! 🏅 Puedes repasarlo cuando quieras.
            </>
          ) : n === 0 ? (
            <>
              Vamos a pintar <b>{cont.nombre}</b>: {total} países.
            </>
          ) : (
            <>
              Te faltan <b>{faltan}</b> {faltan === 1 ? 'país' : 'países'} para completar{' '}
              <b>{cont.nombre}</b>.
            </>
          )}
        </Dice>
        <button type="button" className="expl-btn" onClick={() => empezar()}>
          {lleno
            ? `Repasar ${cont.nombre}`
            : `▶ Pintar ${Math.min(4, faltan)} ${Math.min(4, faltan) === 1 ? 'país' : 'países'}`}
        </button>
      </section>
    )
  }

  // ---------- fin del tramo ----------
  if (!it) {
    const recien = !juego.completoAntes && completo(contK, pintados)
    // Con la última región, el continente entero (toda América, toda Europa).
    const grupoRecien = recien && grupoCompleto(cont.grupo, pintados)
    const g = grupoDe(cont.grupo)
    const sig = CONTINENTES.find((c) => !completo(c.k, pintados))
    const n = pintadosDe(contK, pintados)
    return (
      <section className="expl pinta">
        <div className="expl-fin">
          <div className="expl-fin-ic" aria-hidden="true">
            {recien ? '🏅' : '🎨'}
          </div>
          <h2>
            {grupoRecien
              ? `¡Pintaste toda ${g.nombre}!`
              : recien
                ? `¡Completaste ${cont.nombre}!`
                : '¡Tramo terminado!'}
          </h2>
          {grupoRecien ? (
            <p>
              Todos los países de {g.nombre} están pintados con su bandera. Ganaste la insignia{' '}
              <b>Explorador de {g.nombre}</b>.
            </p>
          ) : recien ? (
            <p>
              Todos sus países están pintados con su bandera. Ganaste la insignia{' '}
              <b>Explorador de {cont.nombre}</b>.
            </p>
          ) : (
            <p>
              {juego.nuevos > 0
                ? `Pintaste ${juego.nuevos} ${juego.nuevos === 1 ? 'país nuevo' : 'países nuevos'}. `
                : ''}
              Llevas {n} de {cont.paises.length} en {cont.nombre}.
            </p>
          )}
        </div>
        <GloboPerezoso pintados={listaPintados} {...vistaCont} girando={recien} />
        <div className="expl-fin-botones">
          {recien && sig ? (
            <button
              type="button"
              className="expl-btn"
              onClick={() => {
                setContK(sig.k)
                setJuego(null)
              }}
            >
              Seguir con {sig.nombre} ›
            </button>
          ) : completo(contK, pintados) ? null : (
            <button type="button" className="expl-btn" onClick={() => empezar()}>
              Pintar más países
            </button>
          )}
          <button type="button" className="expl-btn claro" onClick={() => setJuego(null)}>
            Ver mi continente
          </button>
        </div>
      </section>
    )
  }
  const p = it.pais
  const malas = juego.malas
  const ultima = malas.at(-1)
  const mal = (x) => setJuego({ ...juego, malas: [...malas, x], fallos: juego.fallos + 1 })
  // El repaso termina con una sola respuesta; lo que le costó ordena los
  // próximos repasos (primero lo que más le cuesta).
  const terminarRepaso = () => {
    setPintados({ ...pintados, [p.cod]: conRepaso(pintados[p.cod], malas.length === 0) })
    avanzar('listo')
  }
  const avanzar = (paso2, extra = {}) => setJuego({ ...juego, paso: paso2, malas: [], ...extra })
  const marcarPrimera = (que) => ({ primera: { ...juego.primera, [que]: malas.length === 0 } })

  const pintar = (primera) => {
    // También cuenta para el pasaporte: bandera y capital a la primera.
    let s = leerSellos(hijo)
    s = anotar(s, { modo: 'bandera', pais: p }, primera.bandera, { soloBandera: chico })
    if (!chico) s = anotar(s, { modo: 'capital', pais: p }, primera.capital)
    guardarSellos(hijo, s)
    // 1 + los errores que tuvo con este país: el repaso empieza por los que más costaron.
    setPintados({ ...pintados, [p.cod]: 1 + juego.fallos })
    setJuego({ ...juego, paso: 'listo', malas: [], primera, nuevos: juego.nuevos + 1 })
  }

  const elegir = (op) => {
    if (paso === 'listo' || malas.includes(op.cod)) return
    if (op.cod !== p.cod) {
      // En 1.° y 2.° sólo hay banderas para elegir (la capital se escucha).
      if (chico) decir(`Esa es la bandera de ${op.nombre}. Busca otra.`)
      return mal(op.cod)
    }
    if (repaso) return terminarRepaso()
    if (paso === 'bandera') {
      if (chico) decir(`¡Muy bien! Ahora busca ${p.nombre} en el globo.`)
      return avanzar('globo', marcarPrimera('bandera'))
    }
    if (paso === 'capital') pintar({ ...juego.primera, capital: malas.length === 0 })
  }

  const tocarGlobo = (iso, grados) => {
    if (paso !== 'globo') return
    if (!tocoElPais(p, iso, grados)) {
      if (chico) decir(textoGlobo(iso ?? 'mar', malas.length + 1))
      return mal(iso ?? 'mar')
    }
    if (chico) decir(`¡Muy bien! Ahí está ${p.nombre}.`)
    if (repaso) return terminarRepaso()
    avanzar('capital')
  }
  function textoGlobo(tocado, n) {
    const otro = tocado !== 'mar' ? paisPorIso(tocado) : null
    const dicho =
      tocado === 'mar' ? 'Ahí es el mar.' : otro ? `Ese es ${otro.nombre}.` : 'Ese no es.'
    if (n >= 3) return `${dicho} Mira el país que brilla: ahí está ${p.nombre}. Tócalo.`
    return `${dicho} Pista: ${pistaPinta(p, pintados)}`
  }

  const siguiente = () =>
    setJuego({ ...juego, i: juego.i + 1, paso: null, malas: [], fallos: 0, primera: {} })
  const opsBanderas = paso === 'bandera' && chico
  const opsCapital = paso === 'capital'
  let error = null
  // La bandera del país que eligió por error, para que compare: antes decía
  // «Esa es la bandera de Argentina» con la de Bolivia en la pantalla.
  let banderaMala = null
  if (ultima !== undefined) {
    const o = TODOS.find((x) => x.cod === ultima)
    if (paso === 'globo') error = textoGlobo(ultima, malas.length)
    else if (opsCapital && o) error = `${o.capital} es la capital de ${o.nombre}. Prueba otra vez.`
    else if (o && chico) error = `Esa es la bandera de ${o.nombre}. Busca otra.`
    else if (o) {
      banderaMala = o.cod
      error =
        `No es ${o.nombre}: la bandera de ${o.nombre} es esta. ` +
        (Number(hijo.grado) >= 5 && DIFERENCIA[p.cod]
          ? DIFERENCIA[p.cod]
          : 'Compárala con la de arriba y prueba otra vez.')
    }
  }

  return (
    <section className="expl pinta">
      <div className="expl-barra">
        <button type="button" className="salir" onClick={() => setJuego(null)}>
          ‹ Salir
        </button>
        <span>
          {cont.ic} {pintadosDe(contK, pintados)} de {cont.paises.length} pintados
        </span>
      </div>
      <Tira cont={cont} pintados={pintados} />
      {/* Chico mientras elige (para que las opciones entren en la pantalla del
          celular); grande cuando hay que tocarlo o cuando se pinta. */}
      <div className={`pinta-globo ${paso === 'globo' || paso === 'listo' ? '' : 'mini'}`}>
        <GloboPerezoso
          foco={p}
          mostrarFoco={paso === 'listo'}
          onTocar={paso === 'globo' ? tocarGlobo : undefined}
          marcado={paso === 'globo' ? ultima : null}
          brilla={paso === 'globo' && malas.length >= 3 ? p.iso : null}
          // En el repaso del globo, el país que busca no muestra su bandera:
          // si no, bastaría con reconocer la bandera pintada.
          pintados={
            repaso && paso === 'globo'
              ? listaPintados.filter((x) => x.cod !== p.cod)
              : listaPintados
          }
          {...vistaCont}
        />
      </div>
      {it.tipo === 'pintar' ? <Pasos paso={paso} /> : <p className="pinta-repaso">🔁 Repaso</p>}

      {paso === 'bandera' && !chico ? <Bandera cod={p.cod} grande /> : null}

      {paso === 'listo' ? (
        <Dice
          voz={
            it.tipo === 'repaso'
              ? `¡Muy bien! Es ${p.nombre} y su capital es ${p.capital}.`
              : `¡${p.nombre} ya está pintado! Su capital es ${p.capital}.`
          }
        >
          {it.tipo === 'repaso' ? (
            <>
              ¡Muy bien! Es <b>{p.nombre}</b> y su capital es <b>{p.capital}</b>.
            </>
          ) : (
            <>
              ¡<b>{p.nombre}</b> ya está pintado! Su capital es <b>{p.capital}</b> (★).
            </>
          )}
        </Dice>
      ) : (
        <Dice voz={consigna}>{consigna}</Dice>
      )}
      {paso === 'listo' && p.nota ? <p className="expl-nota">📌 {p.nota}</p> : null}

      {paso === 'capital' && chico && !repaso ? (
        <button
          type="button"
          className="expl-btn"
          onClick={() => pintar({ ...juego.primera, capital: true })}
        >
          ¡Ya lo dije!
        </button>
      ) : null}

      {(paso === 'bandera' || (paso === 'capital' && !(chico && !repaso))) && it.ops ? (
        <div className={`expl-ops ${opsBanderas ? 'banderas' : ''}`}>
          {it.ops.map((o) => {
            const esMala = malas.includes(o.cod)
            return (
              <button
                key={o.cod}
                type="button"
                className={`expl-op ${esMala ? 'mala' : ''}`}
                disabled={esMala}
                onClick={() => elegir(o)}
              >
                {opsBanderas ? <Bandera cod={o.cod} /> : opsCapital ? o.capital : o.nombre}
              </button>
            )
          })}
        </div>
      ) : null}

      {paso === 'globo' && !malas.length ? (
        <p className="expl-nota">Gira el globo con el dedo. Con ＋ lo acercas.</p>
      ) : null}
      {error && paso !== 'listo' ? (
        <div className="expl-mal" role="status">
          {banderaMala ? <Bandera cod={banderaMala} /> : null}
          <p>{error}</p>
        </div>
      ) : null}

      {paso === 'listo' ? (
        <button type="button" className="expl-btn" onClick={siguiente}>
          {juego.i + 1 < juego.tramo.length ? 'Siguiente ›' : 'Terminar'}
        </button>
      ) : null}
    </section>
  )
}
