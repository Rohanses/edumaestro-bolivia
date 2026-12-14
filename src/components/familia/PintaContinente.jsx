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
import { DEPARTAMENTOS_JUEGO, departamentoPorClave } from '../../lib/juegosFamilia/departamentos.js'
import {
  PREGUNTAS_PRUEBA,
  armarPractica,
  armarPrueba,
  capitalesAbiertas,
  conMedalla,
  conPractica,
  datosMedalla,
  guardarMedallas,
  hayCapitales,
  leerMedallas,
  listaMedallas,
  medallaPor,
  mejorMedalla,
  pruebaAbierta,
  repetir,
} from '../../lib/juegosFamilia/medallas.js'
import MapaBoliviaJuego from './MapaBoliviaJuego.jsx'
import { img3d } from '../../lib/juegosFamilia/imagenes3d.js'
import { useMascota } from '../../lib/juegosFamilia/mascota.js'

const Globo = lazy(() => import('./Globo.jsx'))
const GloboPerezoso = (props) => (
  <Suspense fallback={<div className="terraqueo terraqueo-espera">Cargando el globo…</div>}>
    <Globo {...props} />
  </Suspense>
)

const PUNTOS = TODOS.filter((p) => SIN_FORMA.includes(p.cod))
// Países y departamentos de Bolivia: todo lo que se puede pintar.
const LUGARES = [...TODOS, ...DEPARTAMENTOS_JUEGO]
const lugarPorIso = (iso) => paisPorIso(iso) ?? departamentoPorClave(iso)
const esDepartamento = (p) => DEPARTAMENTOS_JUEGO.includes(p)

// El borde de lo pintado con el color de la mejor medalla de su región.
const COLOR_MEDALLA = { oro: '#d4a017', plata: '#8f9aa3', bronce: '#b87333' }
function bordesDe(medallas) {
  const b = {}
  for (const c of CONTINENTES) {
    const m = mejorMedalla(medallas[c.k]?.banderas, medallas[c.k]?.capitales)
    if (m) for (const p of c.paises) b[p.cod] = COLOR_MEDALLA[m]
  }
  return b
}

/** Unas notas de festejo (sin archivos de sonido: el propio celular las toca). */
function sonar(bien = true) {
  try {
    const Ctx = window.AudioContext || window.webkitAudioContext
    if (!Ctx) return
    const ctx = new Ctx()
    const notas = bien ? [523, 659, 784, 1047] : [392, 330]
    notas.forEach((f, i) => {
      const o = ctx.createOscillator()
      const g = ctx.createGain()
      o.type = 'triangle'
      o.frequency.value = f
      const t = ctx.currentTime + i * 0.13
      g.gain.setValueAtTime(0.0001, t)
      g.gain.exponentialRampToValueAtTime(0.25, t + 0.02)
      g.gain.exponentialRampToValueAtTime(0.0001, t + 0.3)
      o.connect(g).connect(ctx.destination)
      o.start(t)
      o.stop(t + 0.32)
    })
    setTimeout(() => ctx.close?.(), 1500)
  } catch {
    // sin sonido
  }
}

const COLORES_PAPELITOS = ['#e63946', '#f4a261', '#2a9d8f', '#ffd166', '#457b9d', '#8ac926']
/** Papelitos que caen cuando gana una medalla. */
function Papelitos() {
  return (
    <div className="pinta-papelitos" aria-hidden="true">
      {Array.from({ length: 36 }, (_, i) => (
        <i
          key={i}
          style={{
            left: `${(i * 37) % 100}%`,
            background: COLORES_PAPELITOS[i % COLORES_PAPELITOS.length],
            animationDelay: `${(i % 9) * 0.12}s`,
            animationDuration: `${1.8 + (i % 5) * 0.3}s`,
          }}
        />
      ))}
    </div>
  )
}

/** Las medallas ganadas, en fila. */
function Vitrina({ medallas }) {
  const lista = listaMedallas(medallas, CONTINENTES)
  const exploradorBolivia = medallas.bol?.banderas === 'oro'
  return (
    <div className="pinta-vitrina" aria-label="Mis medallas">
      <b>🏆 Mis medallas</b>
      {lista.length ? (
        <div>
          {exploradorBolivia ? (
            <span className="especial" title="Oro en los 9 departamentos">
              🇧🇴 Explorador de Bolivia
            </span>
          ) : null}
          {lista.map((m) => (
            <span key={`${m.region.k}-${m.tipo}`} className={m.medalla}>
              {datosMedalla(m.medalla).ic} {m.region.nombre}
              {m.tipo === 'capitales' ? ' · capitales' : ''}
            </span>
          ))}
        </div>
      ) : (
        <small>Practica una región y da su prueba para ganar tu primera medalla.</small>
      )}
    </div>
  )
}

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
  const [medallas, setMedallasS] = useState(() => leerMedallas(hijo))
  const [juego, setJuego] = useState(null)
  const cont = continenteDe(contK)
  const setPintados = (p) => {
    setPintadosS(p)
    guardarPintados(hijo, p)
  }
  const setMedallas = (m) => {
    setMedallasS(m)
    guardarMedallas(hijo, m)
  }
  const listaPintados = LUGARES.filter((p) => pintados[p.cod])
  const bolivia = cont.mapa === 'bolivia'
  // Bolivia se juega en su mapa plano; los continentes, en el globo.
  const Mapa = bolivia ? MapaBoliviaJuego : GloboPerezoso
  const enMapa = bolivia ? 'en el mapa' : 'en el globo'
  const uno = bolivia ? 'departamento' : 'país'
  const varios = bolivia ? 'departamentos' : 'países'
  const vistaCont = {
    centro: cont.centro,
    zoomBase: cont.zoom,
    puntos: PUNTOS,
    bordes: bordesDe(medallas),
  }

  const medallaDe = (k) => mejorMedalla(medallas[k]?.banderas, medallas[k]?.capitales)

  const it = juego?.tramo[juego.i]
  // Repaso, práctica y prueba son una sola pregunta por país.
  const repaso = it?.tipo === 'repaso' || it?.tipo === 'practica' || it?.tipo === 'prueba'
  const unaVez = it?.tipo === 'practica' || it?.tipo === 'prueba'
  const prefijo =
    it?.tipo === 'prueba'
      ? `Prueba, pregunta ${juego.i + 1} de ${juego.tramo.length}.`
      : it?.tipo === 'practica'
        ? 'Práctica.'
        : 'Repaso.'
  // El primer paso de cada país. El repaso es una sola pregunta, que va
  // cambiando: bandera, globo o capital.
  const paso = juego?.paso ?? (it ? (repaso ? it.modo : 'bandera') : null)
  // En 1.° y 2.° cada consigna se dice en voz alta.
  const consigna = !it
    ? ''
    : repaso && paso !== 'listo'
      ? paso === 'globo'
        ? `${prefijo} ¿Dónde está ${it.pais.nombre}? Tócalo ${enMapa}.`
        : paso === 'capital'
          ? `${prefijo} ¿Cuál es la capital de ${it.pais.nombre}?`
          : chico
            ? `${prefijo} ¿Cuál es la bandera de ${it.pais.nombre}?`
            : `${prefijo} ¿De qué ${uno} es esta bandera?`
      : paso === 'bandera'
        ? chico
          ? `Busca la bandera de ${it.pais.nombre}.`
          : `¿De qué ${uno} es esta bandera?`
        : paso === 'globo'
          ? `Eso es, ${it.pais.nombre}. Ahora búscalo ${enMapa} y tócalo.`
          : paso === 'capital'
            ? chico
              ? `La capital de ${it.pais.nombre} es ${it.pais.capital}. Dilo en voz alta con tu papá o tu mamá.`
              : `¿Cuál es la capital de ${it.pais.nombre}?`
            : ''
  useEffect(() => {
    if (chico && consigna) decir(consigna)
  }, [chico, consigna])

  const empezar = (k = contK, clase = 'pintar', tipoPrueba = 'banderas') =>
    setJuego({
      clase,
      tipoPrueba,
      tramo:
        clase === 'practica'
          ? armarPractica(continenteDe(k), hijo.grado)
          : clase === 'prueba'
            ? armarPrueba(continenteDe(k), tipoPrueba, hijo.grado)
            : armarTramo(k, pintados, hijo.grado),
      i: 0,
      paso: null,
      malas: [],
      fallos: 0,
      primera: {},
      nuevos: 0,
      aciertos: 0,
      fin: null,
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
            Por cada {uno}: reconoce su bandera, búscalo {enMapa} y {chico ? 'escucha' : 'elige'} su
            capital. Entonces se pinta con su bandera. Practica y da la prueba para ganar medallas.
          </p>
        </header>
        <Vitrina medallas={medallas} />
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
                <span aria-hidden="true">{grupoCompleto(g.k, pintados) ? '✅' : g.ic}</span>{' '}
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
              <span aria-hidden="true">
                {medallaDe(c.k)
                  ? datosMedalla(medallaDe(c.k)).ic
                  : completo(c.k, pintados)
                    ? '✅'
                    : c.ic}
              </span>
              <b>{c.corto ?? c.nombre}</b>
              <small>
                {pintadosDe(c.k, pintados)} / {c.paises.length}
              </small>
            </button>
          ))}
        </div>
        <Mapa key={contK} pintados={listaPintados} {...vistaCont} />
        <Tira cont={cont} pintados={pintados} />
        <Dice
          voz={
            lleno
              ? `¡Completaste ${cont.nombre}! Puedes repasarlo cuando quieras.`
              : `Te faltan ${faltan} ${faltan === 1 ? uno : varios} para completar ${cont.nombre}.`
          }
        >
          {lleno ? (
            <>
              ¡Completaste <b>{cont.nombre}</b>! ✅ Ahora practica y gana su medalla.
            </>
          ) : n === 0 ? (
            <>
              Vamos a pintar <b>{cont.nombre}</b>: {total} {varios}.
            </>
          ) : (
            <>
              Te faltan <b>{faltan}</b> {faltan === 1 ? uno : varios} para completar{' '}
              <b>{cont.nombre}</b>.
            </>
          )}
        </Dice>
        <button type="button" className="expl-btn" onClick={() => empezar()}>
          {lleno
            ? `🔁 Repasar ${cont.nombre}`
            : `🎨 Pintar ${Math.min(4, faltan)} ${Math.min(4, faltan) === 1 ? uno : varios}`}
        </button>
        <div className="pinta-medallas-bot">
          <button
            type="button"
            className="expl-btn claro"
            onClick={() => empezar(contK, 'practica')}
          >
            🏋️ Practicar {cont.nombre}
            <small>Sin apuro: si fallas, te muestra la respuesta y vuelve a salir.</small>
          </button>
          <button
            type="button"
            className="expl-btn claro"
            disabled={!pruebaAbierta(medallas, contK)}
            onClick={() => empezar(contK, 'prueba', 'banderas')}
          >
            {pruebaAbierta(medallas, contK) ? '🏅' : '🔒'} Prueba de banderas
            {medallas[contK]?.banderas ? ` ${datosMedalla(medallas[contK].banderas).ic}` : ''}
            <small>
              {pruebaAbierta(medallas, contK)
                ? `${PREGUNTAS_PRUEBA} preguntas sin pistas: 🥉 con 6, 🥈 con 8, 🥇 con 10.`
                : 'Se abre cuando termines una práctica.'}
            </small>
          </button>
          {hayCapitales(hijo.grado) ? (
            <button
              type="button"
              className="expl-btn claro"
              disabled={!capitalesAbiertas(medallas, contK, hijo.grado)}
              onClick={() => empezar(contK, 'prueba', 'capitales')}
            >
              {capitalesAbiertas(medallas, contK, hijo.grado) ? '🏛️' : '🔒'} Prueba de capitales
              {medallas[contK]?.capitales ? ` ${datosMedalla(medallas[contK].capitales).ic}` : ''}
              <small>
                {capitalesAbiertas(medallas, contK, hijo.grado)
                  ? `${PREGUNTAS_PRUEBA} capitales sin pistas.`
                  : 'Se abre con 🥇 en la prueba de banderas.'}
              </small>
            </button>
          ) : null}
        </div>
      </section>
    )
  }

  // ---------- fin de la práctica o de la prueba ----------
  if (!it && juego.fin) {
    const f = juego.fin
    const md = datosMedalla(f.medalla)
    const mejoro = f.medalla && f.medalla !== f.antes
    const datoBolivia = f.dato
    return (
      <section className="expl pinta">
        {f.medalla ? <Papelitos /> : null}
        <div className="expl-fin">
          <div className="expl-fin-ic" aria-hidden="true">
            {f.clase === 'practica' ? '🏋️' : md ? md.ic : '💪'}
          </div>
          {f.clase === 'practica' ? (
            <>
              <h2>¡Práctica terminada!</h2>
              <p>
                Acertaste {f.aciertos} de {cont.paises.length} a la primera.{' '}
                {f.abrio
                  ? 'Ya puedes dar la prueba de banderas y ganar tu medalla.'
                  : 'Puedes practicar otra vez o dar la prueba.'}
              </p>
            </>
          ) : md ? (
            <>
              <h2>{mejoro ? `¡Ganaste la medalla de ${md.nombre}!` : `¡Otra vez ${md.nombre}!`}</h2>
              <p>
                Acertaste <b>{f.aciertos}</b> de {PREGUNTAS_PRUEBA} en la prueba de{' '}
                {f.tipo === 'capitales' ? 'capitales' : 'banderas'} de {cont.nombre}.{' '}
                {f.medalla === 'oro'
                  ? f.tipo === 'banderas' && hayCapitales(hijo.grado)
                    ? 'Se abrió la prueba de capitales.'
                    : ''
                  : `Con ${f.medalla === 'plata' ? 10 : 8} aciertos subes de medalla.`}
              </p>
              {bolivia && f.medalla === 'oro' && f.tipo === 'banderas' ? (
                <p className="pinta-insignia">
                  🇧🇴 ¡Eres <b>Explorador de Bolivia</b>!
                </p>
              ) : null}
            </>
          ) : (
            <>
              <h2>¡Buen intento!</h2>
              <p>
                Acertaste <b>{f.aciertos}</b> de {PREGUNTAS_PRUEBA}. Con 6 ganas la de bronce.
                Practica un poco más y vuelve a intentarlo: puedes dar la prueba las veces que
                quieras.
              </p>
            </>
          )}
          {datoBolivia ? (
            <p className="expl-nota">
              💡 Dato curioso de {datoBolivia.nombre}: {datoBolivia.dato}
            </p>
          ) : null}
        </div>
        <Mapa pintados={listaPintados} {...vistaCont} girando={Boolean(f.medalla)} />
        <div className="expl-fin-botones">
          {f.clase === 'practica' ? (
            <button
              type="button"
              className="expl-btn"
              onClick={() => empezar(contK, 'prueba', 'banderas')}
            >
              🏅 Dar la prueba
            </button>
          ) : f.tipo === 'banderas' && f.medalla === 'oro' && hayCapitales(hijo.grado) ? (
            <button
              type="button"
              className="expl-btn"
              onClick={() => empezar(contK, 'prueba', 'capitales')}
            >
              🏛️ Prueba de capitales
            </button>
          ) : (
            <button
              type="button"
              className="expl-btn"
              onClick={() => empezar(contK, f.medalla === 'oro' ? 'prueba' : 'practica', f.tipo)}
            >
              {f.medalla === 'oro' ? '🔁 Dar la prueba otra vez' : '🏋️ Practicar'}
            </button>
          )}
          {f.clase === 'prueba' && f.medalla !== 'oro' ? (
            <button
              type="button"
              className="expl-btn claro"
              onClick={() => empezar(contK, 'prueba', f.tipo)}
            >
              Intentar la prueba otra vez
            </button>
          ) : null}
          <button type="button" className="expl-btn claro" onClick={() => setJuego(null)}>
            Ver mis medallas
          </button>
        </div>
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
              Todos sus {varios} están pintados con su bandera. Ganaste la insignia{' '}
              <b>Explorador de {cont.nombre}</b>.
            </p>
          ) : (
            <p>
              {juego.nuevos > 0
                ? `Pintaste ${juego.nuevos} ${juego.nuevos === 1 ? `${uno} nuevo` : `${varios} nuevos`}. `
                : ''}
              Llevas {n} de {cont.paises.length} en {cont.nombre}.
            </p>
          )}
        </div>
        <Mapa pintados={listaPintados} {...vistaCont} girando={recien} />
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
              Pintar más {varios}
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
    // También cuenta para el pasaporte (sólo los países: los departamentos no
    // tienen viaje): bandera y capital a la primera.
    if (!esDepartamento(p)) {
      let s = leerSellos(hijo)
      s = anotar(s, { modo: 'bandera', pais: p }, primera.bandera, { soloBandera: chico })
      if (!chico) s = anotar(s, { modo: 'capital', pais: p }, primera.capital)
      guardarSellos(hijo, s)
    }
    // 1 + los errores que tuvo con este país: el repaso empieza por los que más costaron.
    setPintados({ ...pintados, [p.cod]: 1 + juego.fallos })
    setJuego({ ...juego, paso: 'listo', malas: [], primera, nuevos: juego.nuevos + 1 })
  }

  // Práctica y prueba: una sola respuesta. Si falla, ve la correcta; en la
  // práctica ese país vuelve a salir al final, hasta que lo acierte.
  const vuelve = it.tipo === 'practica' && (it.vez ?? 1) < 3
  const responder = (bien, tocado = null) => {
    const extra = { paso: 'listo', malas: [], resultado: bien ? 'bien' : 'mal', tocado }
    if (bien && !it.otraVez) extra.aciertos = juego.aciertos + 1
    // Hasta 3 veces el mismo país: que no se vuelva una práctica sin fin.
    if (!bien && vuelve)
      extra.tramo = [...juego.tramo, { ...repetir(it, cont, hijo.grado), vez: (it.vez ?? 1) + 1 }]
    if (chico)
      decir(
        bien
          ? '¡Muy bien!'
          : paso === 'globo'
            ? `Mira, ${p.nombre} está aquí.`
            : `No era. Es ${p.nombre}.`,
      )
    setJuego({ ...juego, ...extra })
  }

  const elegir = (op) => {
    if (paso === 'listo' || malas.includes(op.cod)) return
    if (unaVez) return responder(op.cod === p.cod, op.cod)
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
    if (unaVez) return responder(tocoElPais(p, iso, grados), iso)
    if (!tocoElPais(p, iso, grados)) {
      if (chico) decir(textoGlobo(iso ?? 'mar', malas.length + 1))
      return mal(iso ?? 'mar')
    }
    if (chico) decir(`¡Muy bien! Ahí está ${p.nombre}.`)
    if (repaso) return terminarRepaso()
    avanzar('capital')
  }
  function textoGlobo(tocado, n) {
    const otro = tocado !== 'mar' ? lugarPorIso(tocado) : null
    const dicho =
      tocado === 'mar'
        ? bolivia
          ? 'Ahí ya no es Bolivia.'
          : 'Ahí es el mar.'
        : otro
          ? `Ese es ${otro.nombre}.`
          : 'Ese no es.'
    if (n >= 3) return `${dicho} Mira el país que brilla: ahí está ${p.nombre}. Tócalo.`
    return `${dicho} Pista: ${pistaPinta(p, pintados)}`
  }

  const siguiente = () => {
    const prox = { ...juego, i: juego.i + 1, paso: null, malas: [], fallos: 0, primera: {} }
    if (prox.i >= juego.tramo.length && juego.clase !== 'pintar') {
      let m = medallas
      const fin = { clase: juego.clase, tipo: juego.tipoPrueba, aciertos: juego.aciertos }
      if (juego.clase === 'practica') {
        fin.abrio = !pruebaAbierta(m, contK)
        m = conPractica(m, contK)
      } else {
        fin.medalla = medallaPor(juego.aciertos)
        fin.antes = m[contK]?.[juego.tipoPrueba] ?? null
        if (fin.medalla) m = conMedalla(m, contK, juego.tipoPrueba, fin.medalla)
        sonar(Boolean(fin.medalla))
        // Con medalla en Bolivia, un dato curioso de algún departamento.
        if (bolivia && fin.medalla)
          fin.dato = DEPARTAMENTOS_JUEGO[Math.floor(Math.random() * DEPARTAMENTOS_JUEGO.length)]
      }
      setMedallas(m)
      prox.fin = fin
    }
    setJuego(prox)
  }
  const opsBanderas = paso === 'bandera' && chico
  const opsCapital = paso === 'capital'
  let error = null
  // La bandera del país que eligió por error, para que compare: antes decía
  // «Esa es la bandera de Argentina» con la de Bolivia en la pantalla.
  let banderaMala = null
  if (ultima !== undefined) {
    const o = LUGARES.find((x) => x.cod === ultima)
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
          {juego.clase === 'prueba'
            ? `🏅 Prueba · ${juego.aciertos} ✓`
            : juego.clase === 'practica'
              ? `🏋️ Práctica · ${juego.i + 1} de ${juego.tramo.length}`
              : `${cont.ic} ${pintadosDe(contK, pintados)} de ${cont.paises.length} pintados`}
        </span>
      </div>
      <Tira cont={cont} pintados={pintados} />
      {/* Chico mientras elige (para que las opciones entren en la pantalla del
          celular); grande cuando hay que tocarlo o cuando se pinta. */}
      <div className={`pinta-globo ${paso === 'globo' || paso === 'listo' ? '' : 'mini'}`}>
        <Mapa
          foco={p}
          mostrarFoco={paso === 'listo'}
          onTocar={paso === 'globo' ? tocarGlobo : undefined}
          marcado={
            paso === 'globo'
              ? ultima
              : paso === 'listo' && juego.resultado === 'mal'
                ? juego.tocado
                : null
          }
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
      {it.tipo === 'pintar' ? (
        <Pasos paso={paso} />
      ) : (
        <p className="pinta-repaso">
          {it.tipo === 'prueba'
            ? `🏅 Prueba · ${juego.i + 1} de ${juego.tramo.length}`
            : it.tipo === 'practica'
              ? `🏋️ Práctica${it.otraVez ? ' · otra vez' : ''}`
              : '🔁 Repaso'}
        </p>
      )}

      {paso === 'bandera' && !chico ? <Bandera cod={p.cod} grande /> : null}

      {paso === 'listo' && unaVez ? (
        <Dice
          voz={
            juego.resultado === 'bien'
              ? `¡Correcto! Es ${p.nombre} y su capital es ${p.capital}.`
              : `No era. Es ${p.nombre} y su capital es ${p.capital}.`
          }
        >
          {juego.resultado === 'bien' ? (
            <>
              ✅ ¡Correcto! Es <b>{p.nombre}</b> y su capital es <b>{p.capital}</b>.
            </>
          ) : (
            <>
              ❌ No era. {it.modo === 'globo' ? `Mira dónde está ${p.nombre}: ` : 'La respuesta: '}
              <b>{p.nombre}</b>, capital <b>{p.capital}</b>.
              {vuelve ? ' Va a salir otra vez al final.' : ''}
            </>
          )}
        </Dice>
      ) : paso === 'listo' ? (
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
      {paso === 'listo' && unaVez && juego.resultado === 'mal' && it.modo !== 'globo' ? (
        <Bandera cod={p.cod} />
      ) : null}
      {paso === 'listo' && p.nota ? <p className="expl-nota">📌 {p.nota}</p> : null}
      {paso === 'listo' && it.tipo === 'pintar' && p.dato ? (
        <p className="expl-nota">💡 Dato curioso: {p.dato}</p>
      ) : null}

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

      {paso === 'globo' && !malas.length && !bolivia ? (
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
