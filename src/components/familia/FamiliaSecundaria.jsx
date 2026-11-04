import { Fragment, useCallback, useEffect, useRef, useState } from 'react'
import { cursoDelHijo } from '../../lib/familiaHijos.js'
import GuiaFamilia, { TarjetaGuia } from './GuiaFamilia.jsx'
import {
  CAPACIDADES_FAMILIA,
  LUGARES,
  armarRonda,
  PASOS_POR_CAP,
  capacidadFamilia,
  caminoGeneral,
  informeSecundaria,
  juegosCap,
  pasosDe,
  siguientePaso,
} from '../../lib/familiaSecundaria/capacidades.js'
import {
  ESCALON,
  MINUTOS_CON_MONEDAS,
  MONEDAS,
  ORDEN,
  POR_FIGURITA,
  albumDe,
  cambiarNivel,
  cerrarCasa,
  cerrarRonda,
  comparacionRonda,
  diasDeLaSemana,
  estrellasDe,
  fechaCorta,
  fechaLocal,
  icono,
  monedasCasa,
  monedasRonda,
  progresoVacio,
  resumenSemana,
  sumarMonedas,
  superados,
  tocaRepaso,
  totalMonedas,
  umbral,
} from '../../lib/juegosFamilia/escalera.js'
import {
  cargarProgreso,
  guardarProgreso,
  minutosHoy,
  sumarSegundos,
} from '../../lib/juegosFamilia/progreso.js'
import { traducirError } from '../../lib/traducirError.js'
import { Comparacion, MetaEnVivo, Subida } from './JuegosFamilia.jsx'
import { gratisPorMateria, juegoConCandado } from '../../lib/paseFamilia.js'
import PaseFamilia, { TarjetaPase } from './PaseFamilia.jsx'
import './juegosFamilia.css'
import './familiaSecundaria.css'

/**
 * El Espacio familia de Secundaria (dueño, 20-10-2026): las cinco capacidades
 * de la Estrategia Nacional para Secundaria con la misma lógica de recompensa
 * que Primaria (lib/familiaSecundaria/capacidades.js). Lectura y Lógico se
 * juegan en el celular de la mamá o el papá; Escritura, Oral e Indagación se
 * hacen en casa y lo que cuentan mueve la escalera. Colección: Lugares de
 * Bolivia. Sin IA, sin cuenta del estudiante y sin ranking.
 *
 * `Marco` es la pantalla verde del Espacio familia y `verActividad` dibuja la
 * actividad en casa de siempre; vienen de la página para no duplicarlas.
 */
export default function FamiliaSecundaria({ hijo, Marco, verActividad, onVolver, pase, onPagado }) {
  const [prog, setProg] = useState(null)
  const [error, setError] = useState('')
  const [pantalla, setPantalla] = useState({ tipo: 'inicio' })
  const [fiestas, setFiestas] = useState([])
  // Lo de la última ronda de cada capacidad, para no repetir textos seguidos.
  const usados = useRef({})
  const fiesta = fiestas[0] ?? null
  const hoy = fechaLocal()
  const lista = CAPACIDADES_FAMILIA

  useEffect(() => {
    let vivo = true
    cargarProgreso(hijo.id)
      .then((p) => vivo && setProg(p))
      .catch((err) => {
        if (!vivo) return
        setError(traducirError(err))
        setProg({})
      })
    return () => {
      vivo = false
    }
  }, [hijo.id])

  const prDe = useCallback((id) => prog?.[id] ?? progresoVacio(), [prog])
  const progRef = useRef(prog)
  useEffect(() => {
    progRef.current = prog
  }, [prog])
  const prActual = (id) => progRef.current?.[id] ?? progresoVacio()

  const guardar = useCallback(
    (id, pr) => {
      const antes = totalMonedas(progRef.current)
      const despues = antes - (progRef.current?.[id]?.monedas ?? 0) + (pr.monedas ?? 0)
      progRef.current = { ...progRef.current, [id]: pr }
      setProg((p) => ({ ...p, [id]: pr }))
      guardarProgreso(hijo.id, id, pr).catch((err) => setError(traducirError(err)))
      const nueva = albumDe(despues, LUGARES).ganadas
      if (nueva > albumDe(antes, LUGARES).ganadas)
        setFiestas((f) => [...f, { tipo: 'lugar', lugar: LUGARES[nueva - 1] }])
    },
    [hijo.id],
  )
  const celebrar = (tipo, c, pr, msg) => {
    if (!msg || tipo === 'falta' || tipo === 'practica') return
    setFiestas((f) => [{ tipo, c, pr, msg }, ...f])
  }

  if (!prog) {
    return (
      <Marco titulo={`Espacio de ${hijo.apodo}`} subtitulo={cursoDelHijo(hijo)}>
        <p className="py-10 text-center text-slate-500">Cargando…</p>
      </Marco>
    )
  }

  const total = totalMonedas(prog)
  const aviso = error ? (
    <p className="rounded-xl bg-danger/10 p-3 text-sm text-danger">{error}</p>
  ) : null
  const capa = fiesta ? (
    <FiestaSec {...fiesta} onCerrar={() => setFiestas((f) => f.slice(1))} />
  ) : null
  const inicio = () => setPantalla({ tipo: 'inicio' })

  // Pase familia: Lectura juega gratis siempre; con el pase vencido, el resto
  // de juegos abre la pantalla del pase (las actividades en casa nunca).
  const gratis = gratisPorMateria(lista)
  const conCandado = (c) => juegoConCandado(pase?.estado, c, gratis)
  const abrirPase = () => setPantalla({ tipo: 'pase' })
  // Sin elegir, rota: cada vez toca el juego siguiente de la capacidad.
  const jugar = (c, elegido) => {
    if (conCandado(c)) return abrirPase()
    const nivel = prDe(c.id).nivel
    const clave = elegido !== undefined ? elegido : siguienteJuego(hijo.id, c.id)
    const ronda = armarRonda(c.id, nivel, {
      evitar: usados.current[c.id] ?? [],
      variante: clave,
      grado: hijo.grado,
    })
    usados.current[c.id] = [...new Set(ronda.map((e) => e.origen))]
    recordarJuego(hijo.id, c.id, clave)
    const nombre = juegosCap(c.id).find((x) => x.clave === clave)?.nombre ?? c.juego
    setPantalla({ tipo: 'juego', id: c.id, ronda, nombre, vez: Date.now() })
  }
  const registrarCasa = (c, r) => {
    // En Escritura, Oral e Indagación lo que cuenta la familia mueve la
    // escalera; después de un juego, la actividad sólo da sus monedas.
    if (c.modo === 'casa') {
      const cierre = monedasCasa(cerrarCasa(prActual(c.id), r.resultado, fechaLocal()), r.resultado)
      guardar(c.id, cierre.pr)
      celebrar(cierre.tipo, c, cierre.pr, cierre.msg)
      setPantalla((p) => ({ ...p, monedas: cierre.monedas, msg: cierre.msg }))
      return
    }
    const n = MONEDAS.casa[r.resultado] ?? 0
    guardar(c.id, sumarMonedas(prActual(c.id), n))
    setPantalla((p) => ({ ...p, monedas: { ganadas: n, detalle: [['Actividad en casa', n]] } }))
  }
  const abrirCasa = (c, nivel) =>
    setPantalla({
      tipo: 'actividad',
      id: c.id,
      nivel: nivel ?? (prDe(c.id).nivel === 'OK' ? 'L' : prDe(c.id).nivel),
      vez: Date.now(),
      alRegistrar: (r) => registrarCasa(c, r),
    })

  if (pantalla.tipo === 'actividad') {
    const c = capacidadFamilia(pantalla.id)
    return (
      <div className="juegos-familia familia-sec">
        <Fragment key={pantalla.vez}>
          {verActividad({
            id: c.id,
            nivel: pantalla.nivel,
            onVolver: inicio,
            onRegistrado: pantalla.alRegistrar,
            pie: (
              <div className="que-sigue">
                <MonedasSec m={pantalla.monedas} total={total} />
                {pantalla.msg ? <p className="ficha">{pantalla.msg}</p> : null}
                <Camino c={c} pr={prDe(c.id)} hoy={hoy} />
                <button type="button" className="jugar" onClick={inicio}>
                  Volver a las capacidades
                </button>
              </div>
            ),
          })}
        </Fragment>
        {capa}
      </div>
    )
  }

  if (pantalla.tipo === 'juego') {
    const c = capacidadFamilia(pantalla.id)
    const pr = prDe(c.id)
    return (
      <div className="juegos-familia familia-sec pantalla-juego min-h-screen bg-surface">
        <div className="mx-auto max-w-md px-4 pb-10">
          <Juego
            key={pantalla.vez}
            c={c}
            pr={pr}
            ronda={pantalla.ronda}
            nombre={pantalla.nombre}
            hijo={hijo}
            onSalir={inicio}
            onTerminar={(fin) => {
              const cierre = monedasRonda(cerrarRonda(pr, fin.res, fechaLocal()), {
                sinMonedas: minutosHoy(hijo.id) > MINUTOS_CON_MONEDAS,
              })
              guardar(c.id, cierre.pr)
              setPantalla({
                tipo: 'resultado',
                id: c.id,
                fin,
                cierre,
                nivelJugado: pr.nivel === 'OK' ? 'L' : pr.nivel,
                pasosAntes: pasosDe(pr),
              })
              celebrar(cierre.tipo, c, cierre.pr, cierre.msg)
            }}
          />
        </div>
        {capa}
      </div>
    )
  }

  if (pantalla.tipo === 'resultado') {
    const c = capacidadFamilia(pantalla.id)
    return (
      <div className="juegos-familia familia-sec min-h-screen bg-surface">
        <div className="mx-auto max-w-md px-4 pb-10 pt-4">
          {aviso}
          <Resultado
            c={c}
            hijo={hijo}
            {...pantalla}
            pr={prDe(c.id)}
            hoy={hoy}
            total={total}
            onInicio={inicio}
            onOtra={() => jugar(c)}
            onCasa={() => abrirCasa(c, pantalla.nivelJugado)}
            onBajar={() => {
              guardar(
                c.id,
                cambiarNivel(
                  prDe(c.id),
                  ORDEN[Math.max(0, ORDEN.indexOf(pantalla.nivelJugado) - 1)],
                ),
              )
              inicio()
            }}
          />
        </div>
        {capa}
      </div>
    )
  }

  if (pantalla.tipo === 'pase') {
    return (
      <div className="juegos-familia min-h-screen bg-surface">
        <div className="mx-auto max-w-md px-4 pb-10">
          <PaseFamilia
            hijo={hijo}
            pase={pase}
            onVolver={() => setPantalla({ tipo: 'inicio' })}
            onPagado={onPagado}
          />
        </div>
      </div>
    )
  }

  if (pantalla.tipo === 'guia') {
    return (
      <div className="juegos-familia familia-sec min-h-screen bg-surface">
        <div className="mx-auto max-w-md px-4 pb-10 pt-4">
          <GuiaFamilia
            hijo={hijo}
            nivel="Secundaria"
            onVolver={inicio}
            onActividad={(id) => {
              const c = lista.find((x) => x.id === id)
              if (c) abrirCasa(c, 'N')
            }}
          />
        </div>
      </div>
    )
  }

  if (pantalla.tipo === 'album') {
    return (
      <div className="juegos-familia familia-sec min-h-screen bg-surface">
        <div className="mx-auto max-w-md px-4 pb-10 pt-4">
          <Coleccion hijo={hijo} total={total} onVolver={inicio} />
        </div>
        {capa}
      </div>
    )
  }

  return (
    <Marco titulo={`¿Qué trabajamos hoy con ${hijo.apodo}?`} subtitulo={cursoDelHijo(hijo)}>
      <div className="juegos-familia familia-sec flex flex-col gap-3">
        <button
          type="button"
          onClick={onVolver}
          className="self-start rounded-full bg-card px-3 py-1.5 text-sm font-semibold text-primary shadow-sm"
        >
          ← Volver
        </button>
        {aviso}
        <TarjetaPase hijo={hijo} pase={pase} onAbrir={abrirPase} />
        <Inicio
          lista={lista}
          prog={prog}
          hoy={hoy}
          hijo={hijo}
          total={total}
          onAlbum={() => setPantalla({ tipo: 'album' })}
          onGuia={() => setPantalla({ tipo: 'guia' })}
          onJugar={jugar}
          candado={conCandado}
          onCasa={(c) => abrirCasa(c)}
          onNivel={(c, nivel) => guardar(c.id, cambiarNivel(prDe(c.id), nivel))}
        />
      </div>
      {capa}
    </Marco>
  )
}

// Qué juego de cada capacidad tocó la última vez, para rotar. Sólo en el
// celular: si se pierde, vuelve a empezar por el primero y no pasa nada.
const claveRotacion = (hijoId, id) => `familia-sec-juego-${hijoId}-${id}`
function siguienteJuego(hijoId, id) {
  const lista = juegosCap(id)
  if (lista.length < 2) return null
  let ultimo
  try {
    ultimo = localStorage.getItem(claveRotacion(hijoId, id))
  } catch {
    ultimo = null
  }
  if (ultimo == null) return lista[0].clave
  const k = lista.findIndex((x) => String(x.clave) === ultimo)
  return lista[(k + 1) % lista.length].clave
}
function recordarJuego(hijoId, id, clave) {
  try {
    localStorage.setItem(claveRotacion(hijoId, id), String(clave))
  } catch {
    // sin almacenamiento, sin rotación
  }
}

/** Todos los juegos de una capacidad, plegados para no llenar la tarjeta. */
function ListaJuegosSec({ c, candado, onElegir }) {
  const lista = juegosCap(c.id)
  if (lista.length < 2) return null
  return (
    <details className="cambiar">
      <summary>🎮 Elegir otro juego ({lista.length})</summary>
      <div className="sec-juegos">
        {lista.map((x) => (
          <button
            key={String(x.clave)}
            type="button"
            className="sec-chip"
            onClick={() => onElegir(c, x.clave)}
          >
            {candado ? '🔒 ' : ''}
            {x.nombre}
          </button>
        ))}
      </div>
    </details>
  )
}

const RESULTADO_CASA = { si: 'Lo hicimos', costo: 'Le costó', no: 'No pudimos' }

// ── Inicio: las cinco capacidades y, abajo, lo de la mamá o el papá ──────────
function Inicio({
  lista,
  prog,
  hoy,
  hijo,
  total,
  onAlbum,
  onGuia = () => {},
  onJugar,
  candado = () => false,
  onCasa,
  onNivel,
}) {
  const min = minutosHoy(hijo.id)
  const semana = resumenSemana(lista, prog, hoy)
  const dias = diasDeLaSemana(lista, prog, hoy)
  const hechos = superados(lista, prog)
  return (
    <>
      <Bolsa hijo={hijo} total={total} onAlbum={onAlbum} />
      <p className="rounded-2xl bg-card p-4 text-sm leading-relaxed text-slate-700 shadow-sm">
        Son las cinco capacidades que la Estrategia Nacional trabaja en todas las materias de
        Secundaria. <strong>Lectura</strong> y <strong>Lógico-matemático</strong> se juegan aquí;
        las otras tres se hacen en casa, conversando, escribiendo o experimentando. Con 10 minutos
        al día alcanza.
      </p>
      <div className="tiempo">
        <span>Hoy</span>
        <div className="barra">
          <i style={{ width: `${Math.min(10, min) * 10}%` }} />
        </div>
        <span>{min >= 10 ? '¡10 min! Ahora, algo en casa' : `${Math.floor(min)} de 10 min`}</span>
      </div>
      <CaminoGeneral lista={lista} prog={prog} hijo={hijo} hechos={hechos} />
      <div className="caps">
        {lista.map((c) => {
          const pr = prog[c.id] ?? progresoVacio()
          const sup = pr.nivel === 'OK'
          const repaso = tocaRepaso(pr, hoy)
          const ultimo = pr.historial?.at(-1)
          return (
            <article key={c.id} className={`p-tarjeta cap ${sup ? 'superada' : ''}`}>
              <div className="cap-cab">
                <span className="cap-ic" aria-hidden="true">
                  {sup ? c.insignia : c.icono}
                </span>
                <div className="min-w-0">
                  <h3>{c.nombre}</h3>
                  <span className="dom">
                    {c.modo === 'juego' ? `🎮 ${c.juego}` : '🏠 En casa'}
                    {pr.monedas ? <span className="p-mon"> · 🪙 {pr.monedas}</span> : null}
                  </span>
                </div>
              </div>
              <Camino c={c} pr={pr} hoy={hoy} />
              {ultimo ? (
                <div className="tipo">
                  Última vez ({fechaCorta(ultimo.fecha)}):{' '}
                  {ultimo.casa
                    ? `en casa, «${RESULTADO_CASA[ultimo.resultado] ?? ''}»`
                    : `✅ ${ultimo.solo} solo · 🤝 ${ultimo.ayuda} con ayuda · ❌ ${ultimo.no}`}
                </div>
              ) : null}
              {c.modo === 'juego' ? (
                <div className="cap-botones">
                  <button
                    type="button"
                    className={`jugar ${candado(c) ? 'candado' : sup && !repaso ? 'suave' : ''}`}
                    onClick={() => onJugar(c)}
                  >
                    {candado(c)
                      ? '🔒 Jugar con el Pase familia'
                      : repaso
                        ? '🔁 Hacer el repaso'
                        : sup
                          ? 'Jugar otra vez'
                          : '▶ Jugar'}
                  </button>
                  <button type="button" className="sec" onClick={() => onCasa(c)}>
                    🏠 Actividad en casa
                  </button>
                </div>
              ) : (
                <button
                  type="button"
                  className={`jugar casa-btn ${sup && !repaso ? 'suave' : ''}`}
                  onClick={() => onCasa(c)}
                >
                  {repaso ? '🔁 Repasar en casa' : '🏠 Hacer en casa'}
                </button>
              )}
              <ListaJuegosSec c={c} candado={candado(c)} onElegir={onJugar} />
              <details className="cambiar">
                <summary>Qué mira su maestro en esta capacidad</summary>
                <ul className="cap-crit">
                  {c.criterios.map((t) => (
                    <li key={t}>{t}</li>
                  ))}
                </ul>
              </details>
              <details className="cambiar">
                <summary>¿Su maestro lo marcó distinto? Cambiar el nivel</summary>
                <div className="niveles">
                  {ORDEN.slice(0, 3).map((k) => (
                    <button
                      key={k}
                      type="button"
                      aria-pressed={k === pr.nivel}
                      onClick={() => onNivel(c, k)}
                    >
                      {ESCALON[k]}
                    </button>
                  ))}
                </div>
              </details>
            </article>
          )
        })}
      </div>
      <div className="papa-titulo">Para la mamá o el papá</div>
      <TarjetaGuia hijo={hijo} onAbrir={onGuia} />
      <div className="semana">
        <div className="eti-s">
          Esta semana · {fechaCorta(semana.desde)} a {fechaCorta(hoy)}
        </div>
        <div
          className="dias"
          role="img"
          aria-label={`Practicó ${semana.dias} de los últimos 7 días`}
        >
          {dias.map((d) => (
            <span key={d.fecha} className={`${d.jugo ? 'si' : ''} ${d.hoy ? 'hoy' : ''}`}>
              {d.letra}
              <b />
            </span>
          ))}
        </div>
        {semana.dias ? (
          <>
            <p>
              <strong>{hijo.apodo}</strong> practicó {semana.dias}{' '}
              {semana.dias === 1 ? 'día' : 'días'}
              {semana.subio
                ? ` y subió ${semana.subio} ${semana.subio === 1 ? 'nivel' : 'niveles'}`
                : ''}
              .
              {semana.superados.length
                ? ` Superó en casa: ${semana.superados.map((c) => `${c.insignia} ${c.nombre}`).join('; ')}.`
                : ''}
            </p>
            {semana.solo + semana.ayuda ? (
              <p className="mini">
                En los juegos resolvió {semana.solo} solo y {semana.ayuda} con ayuda.
              </p>
            ) : null}
          </>
        ) : (
          <p>Todavía no practicaron esta semana. Con 10 minutos al día alcanza.</p>
        )}
      </div>
      <div className="insignias">
        <div className="eti-s">
          Insignias de {hijo.apodo} · {hechos} de {lista.length}
        </div>
        <div className="ins-grid">
          {lista.map((c) => {
            const ok = prog[c.id]?.nivel === 'OK'
            return (
              <span key={c.id} className={`ins ${ok ? 'ganada' : ''}`} title={c.nombre}>
                {ok ? c.insignia : '·'}
              </span>
            )
          })}
        </div>
      </div>
      <p className="pb-4 text-center text-xs text-slate-500">
        «Superada en casa» no es la nota del colegio: esa la pone su maestro. Las capacidades son
        las de la Estrategia Nacional para Secundaria; los juegos y actividades son propuestas de
        pdcfaster, no del Ministerio.
      </p>
    </>
  )
}

// ── El juego: Lectura o Lógico-matemático, 6 preguntas ───────────────────────
const MARCA = { solo: 'ok', ayuda: 'ayu', no: 'mal' }
const BIEN = ['¡Muy bien!', '¡Eso es!', '¡Bien hecho!', '¡Exacto!']

function hablar(texto) {
  try {
    if (!('speechSynthesis' in window) || !texto) return
    window.speechSynthesis.cancel()
    const u = new SpeechSynthesisUtterance(String(texto))
    u.lang = 'es-ES'
    u.rate = 0.95
    window.speechSynthesis.speak(u)
  } catch {
    // Sin voz en este celular: el texto sigue en pantalla.
  }
}

function Juego({ c, pr, ronda, nombre, hijo, onSalir, onTerminar }) {
  const repaso = pr.nivel === 'OK'
  const nivel = repaso ? 'L' : pr.nivel
  const [j, setJ] = useState({
    i: 0,
    intentos: 0,
    conPista: false,
    descartadas: [],
    res: [],
    fallos: [],
    marca: null,
  })
  const terminado = useRef(false)
  const e = ronda[j.i]

  const terminar = useCallback(
    (estado) => {
      if (terminado.current) return
      terminado.current = true
      onTerminar({ res: ronda.map((_, k) => estado.res[k] ?? 'no'), fallos: estado.fallos })
    },
    [ronda, onTerminar],
  )

  useEffect(() => {
    const t = setInterval(() => sumarSegundos(hijo.id, 1), 1000)
    return () => clearInterval(t)
  }, [hijo.id])

  // Tras responder pasa a la siguiente sola; si falló, le da tiempo de leer.
  useEffect(() => {
    if (!j.marca) return
    const t = setTimeout(
      () => {
        setJ((x) => {
          const sig = {
            ...x,
            i: x.i + 1,
            intentos: 0,
            conPista: false,
            descartadas: [],
            marca: null,
          }
          if (sig.i >= ronda.length) {
            Promise.resolve().then(() => terminar(sig))
            return { ...sig, i: x.i }
          }
          return sig
        })
      },
      j.marca.ok ? 1100 : 3800,
    )
    return () => clearTimeout(t)
  }, [j.marca, ronda.length, terminar])

  if (!e) return null
  const responder = (o) => {
    if (j.marca) return
    if (o === e.correcta) {
      const r = j.intentos === 0 && !j.conPista ? 'solo' : 'ayuda'
      setJ((x) => ({
        ...x,
        res: Object.assign([...x.res], { [x.i]: r }),
        marca: {
          ok: true,
          elegida: o,
          texto: r === 'solo' ? BIEN[x.i % BIEN.length] : '¡Bien! Lo resolviste con ayuda.',
        },
      }))
      return
    }
    if (j.intentos >= 1) {
      setJ((x) => ({
        ...x,
        intentos: x.intentos + 1,
        res: Object.assign([...x.res], { [x.i]: 'no' }),
        marca: { ok: false, elegida: o, texto: e.como },
      }))
      return
    }
    // Primer error: la pista se abre sola y puede intentar otra vez.
    setJ((x) => ({
      ...x,
      intentos: x.intentos + 1,
      conPista: true,
      descartadas: [...x.descartadas, o],
      fallos: [...x.fallos, e],
    }))
  }

  const nuevoTexto = e.tipo === 'lectura' && (j.i === 0 || ronda[j.i - 1].origen !== e.origen)
  return (
    <section className="juego">
      <div className="barra-juego">
        <button
          type="button"
          className="salir"
          onClick={() => {
            terminado.current = true
            onSalir()
          }}
        >
          ✕ Salir
        </button>
        <div className="puntos">
          {ronda.map((_, k) => (
            <i key={k} className={`${MARCA[j.res[k]] ?? ''} ${k === j.i ? 'ahora' : ''}`} />
          ))}
        </div>
        <div className="reloj" />
      </div>
      <FranjaCap c={c} />
      <MetaEnVivo res={j.res} total={ronda.length} nivel={nivel} repaso={repaso} />
      <div className="escena">
        <div className="tipo-juego">
          <span>
            {repaso ? 'Repaso · ' : ''}
            {nombre ?? c.juego} · {icono(nivel)}
          </span>
          {e.tipo === 'lectura' ? (
            <button type="button" className="oir" onClick={() => hablar(`${e.titulo}. ${e.texto}`)}>
              🔊 Escuchar
            </button>
          ) : null}
        </div>
        {e.tipo === 'lectura' ? (
          <div className={`texto texto-sec ${nuevoTexto ? 'nuevo' : ''}`}>
            <strong className="t-tit">{e.titulo}</strong>
            {e.texto}
          </div>
        ) : null}
        <div className="pregunta">{e.pregunta}</div>
        {j.conPista && !j.marca ? (
          <div className="pista">
            💡 <span>{j.intentos ? `${e.pista} Intenta otra vez.` : e.pista}</span>
          </div>
        ) : null}
        <div className="opciones largas">
          {e.ops.map((o) => {
            const marcada =
              j.marca && o === e.correcta
                ? 'ok'
                : (j.marca && o === j.marca.elegida) || j.descartadas.includes(o)
                  ? 'mal'
                  : ''
            return (
              <button
                key={o}
                type="button"
                className={`op ${marcada}`}
                disabled={Boolean(j.marca) || j.descartadas.includes(o)}
                onClick={() => responder(o)}
              >
                {o}
              </button>
            )
          })}
        </div>
        {!j.conPista && !j.marca ? (
          <>
            <div className="o-ayuda">¿No te sale?</div>
            <button
              type="button"
              className="ayuda grande-ayuda"
              onClick={() => setJ((x) => ({ ...x, conPista: true }))}
            >
              💡 Ver una pista (cuenta como ayuda)
            </button>
          </>
        ) : null}
        {j.marca?.ok ? <div className="bien">{j.marca.texto}</div> : null}
        {j.marca && !j.marca.ok ? (
          <div className="pista">
            💡 <span>{j.marca.texto}</span>
          </div>
        ) : null}
      </div>
    </section>
  )
}

/** La capacidad que se trabaja, con su texto oficial al abrirla. */
function FranjaCap({ c }) {
  const [abierta, setAbierta] = useState(false)
  return (
    <button
      type="button"
      className="franja"
      aria-expanded={abierta}
      onClick={() => setAbierta((x) => !x)}
    >
      <span className="f-lin">
        <span className="f-eti">🎯 Capacidad</span>
        <span className="f-flecha" aria-hidden="true">
          ▾
        </span>
      </span>
      <span className="f-txt">
        {c.icono} {c.nombre}
      </span>
      {abierta ? (
        <span className="f-fuente">
          {c.descripcion} · Estrategia Nacional para Secundaria, punto 5.1. Es la misma que trabaja
          su maestro en clase.
        </span>
      ) : null}
    </button>
  )
}

// ── Al terminar: estrellas, monedas, escalera e informe para el papá ─────────
function Resultado({
  c,
  hijo,
  fin,
  cierre,
  nivelJugado,
  pasosAntes,
  pr,
  hoy,
  total: monedasTotal,
  onInicio,
  onOtra,
  onCasa,
  onBajar,
}) {
  const { solo, ayuda, no, total } = cierre.cuenta
  const estrellas = estrellasDe(cierre.cuenta)
  const inf = informeSecundaria(fin.fallos)
  const comparacion = comparacionRonda(cierre.pr, cierre.cuenta)
  const subio = pr.nivel !== 'OK' && ORDEN.indexOf(pr.nivel) > ORDEN.indexOf(nivelJugado)
  return (
    <section className="resultado">
      <div className="estrellas" aria-label={`${estrellas} de 3 estrellas`}>
        {'⭐'.repeat(estrellas)}
        <span style={{ opacity: 0.25 }}>{'⭐'.repeat(3 - estrellas)}</span>
      </div>
      <h2>
        {estrellas === 3 ? '¡Lo lograste!' : estrellas === 2 ? '¡Vas muy bien!' : '¡Buen intento!'}
      </h2>
      <div className="trabajo">
        <span className="eti">📌 Hoy trabajaste</span>
        <strong>
          {c.icono} {c.nombre}
        </strong>
        <small>
          Estrategia Nacional · {solo} solo{ayuda ? `, ${ayuda} con ayuda` : ''}
        </small>
      </div>
      <Comparacion c={comparacion} />
      <MonedasSec m={cierre.monedas} total={monedasTotal} />
      <div className={`progreso ${cierre.tipo}`}>
        <AvanceHoy antes={pasosAntes} despues={pasosDe(pr)} />
        <Camino c={c} pr={pr} hoy={hoy} />
        <div>{cierre.msg}</div>
        {cierre.bajar ? (
          <button type="button" className="sec" onClick={onBajar}>
            Mejor practicar unos días en {ESCALON[ORDEN[ORDEN.indexOf(nivelJugado) - 1]]}
          </button>
        ) : null}
      </div>
      <div className="papa">
        <div className="eti">Informe para la mamá o el papá · {fechaCorta(fechaLocal())}</div>
        <div className="conteo">
          <span className="c-ok">
            <b>{solo}</b>solo
          </span>
          <span className="c-ayu">
            <b>{ayuda}</b>con ayuda
          </span>
          <span className="c-mal">
            <b>{no}</b>no le salió
          </span>
        </div>
        <p className="mini">Para subir de nivel necesita {umbral(total)} resueltas solo.</p>
        {solo === total ? <p>{hijo.apodo} resolvió todo solo. 👏</p> : null}
        {fin.fallos.length ? (
          <>
            <div className="sub-eti">Dónde se trabó</div>
            <ul>
              {fin.fallos.slice(0, 3).map((e) => (
                <li key={e.id}>
                  {e.pregunta} → <strong>{e.correcta}</strong>
                </li>
              ))}
            </ul>
          </>
        ) : null}
        {inf.que.length ? (
          <>
            <div className="sub-eti">Qué le pasa</div>
            <ul>
              {inf.que.map((t) => (
                <li key={t}>{t}</li>
              ))}
            </ul>
            <div className="sub-eti">Cómo ayudarle esta semana</div>
            <ul>
              {inf.consejos.map((t) => (
                <li key={t}>{t}</li>
              ))}
            </ul>
          </>
        ) : null}
      </div>
      <div className="casa">
        <div className="eti">Ahora, sin pantalla</div>
        <h3>La actividad en casa de este nivel</h3>
        <div className="ficha">
          El juego calienta; lo que hacen juntos en la casa es lo que consolida. Les da monedas
          también.
        </div>
        <button type="button" className="jugar" onClick={onCasa}>
          Ir a la actividad en casa
        </button>
      </div>
      <div className="que-sigue">
        <div className="eti">¿Qué sigue?</div>
        {pr.nivel !== 'OK' ? (
          <button type="button" className={subio ? 'jugar' : 'sec'} onClick={onOtra}>
            {subio ? `Jugar el siguiente nivel ${icono(pr.nivel)} ›` : 'Jugar otra vez'}
          </button>
        ) : null}
        <button type="button" className="sec" onClick={onInicio}>
          Volver a las capacidades
        </button>
      </div>
      <p className="ficha mt-3.5 text-center">
        «Superada en casa» no reemplaza la evaluación del colegio: esa la pone su maestro.
      </p>
    </section>
  )
}

// ── El camino: dónde está y qué falta (dueño, 20-10-2026: «que se note») ────
const NOMBRE_PASO = { N: 'Le cuesta', P: 'Va avanzando', L: 'Ya lo hace', OK: 'Superada' }

/** Los cuatro escalones con su nombre, dónde está hoy y la meta concreta que sigue. */
function Camino({ c, pr, hoy }) {
  const actual = ORDEN.indexOf(pr.nivel)
  const sig = siguientePaso(c, pr, hoy)
  const pasos = pasosDe(pr)
  return (
    <div className="cm-camino">
      <ol
        className="cm-ruta"
        aria-label={`Camino de ${c.nombre}: ${ESCALON[pr.nivel]}, paso ${pasos} de ${PASOS_POR_CAP}`}
      >
        {ORDEN.map((k, i) => (
          <li key={k} className={i < actual ? 'hecho' : i === actual ? 'aqui' : ''}>
            <span className="cm-nodo">{icono(k)}</span>
            <span className="cm-nom">{NOMBRE_PASO[k]}</span>
            {i === actual && k !== 'OK' ? <span className="cm-aqui">Aquí</span> : null}
          </li>
        ))}
      </ol>
      <div className={`cm-meta ${pr.nivel === 'OK' && !tocaRepaso(pr, hoy) ? 'listo' : ''}`}>
        <strong>{sig.meta}</strong>
        <span>{sig.detalle}</span>
        {sig.de ? (
          <span className="cm-dias" aria-label={`${sig.hecho} de ${sig.de} días`}>
            {Array.from({ length: sig.de }, (_, k) => (
              <i key={k} className={k < sig.hecho ? 'si' : ''} />
            ))}
            <em>
              {sig.hecho} de {sig.de} días logrados
            </em>
          </span>
        ) : null}
      </div>
    </div>
  )
}

/** Arriba de todo: los 20 pasos de las cinco capacidades, en tramos por capacidad. */
function CaminoGeneral({ lista, prog, hijo, hechos }) {
  const { pasos, total } = caminoGeneral(lista, prog)
  return (
    <div className="cm-general">
      <div className="cm-g-top">
        <span>🧭 El camino de {hijo.apodo}</span>
        <b>
          {pasos} de {total} pasos
        </b>
      </div>
      <div className="cm-g-caps">
        {lista.map((c) => {
          const n = pasosDe(prog[c.id])
          return (
            <div key={c.id} className={`cm-g-cap ${n === PASOS_POR_CAP ? 'llena' : ''}`}>
              <span className="cm-g-ic" title={c.nombre}>
                {n === PASOS_POR_CAP ? c.insignia : c.icono}
              </span>
              <span className="cm-g-seg" aria-label={`${c.nombre}: ${n} de ${PASOS_POR_CAP}`}>
                {Array.from({ length: PASOS_POR_CAP }, (_, k) => (
                  <i key={k} className={k < n ? 'si' : ''} />
                ))}
              </span>
            </div>
          )
        })}
      </div>
      <p className="cm-g-txt">
        {pasos === 0
          ? 'Cada logro llena un tramo. Empiecen por la capacidad que quieran.'
          : `${hechos} de ${lista.length} capacidades superadas en casa. Cada tramo lleno es un logro.`}
      </p>
    </div>
  )
}

/** Al terminar: si la ronda o la actividad movió el camino, que se vea. */
function AvanceHoy({ antes, despues }) {
  if (antes == null) return null
  const dif = despues - antes
  if (dif > 0)
    return (
      <div className="cm-hoy subio">
        🎉 ¡Avanzó {dif === 1 ? 'un paso' : `${dif} pasos`} en el camino!
      </div>
    )
  if (dif < 0) return <div className="cm-hoy">Vuelve un paso atrás para repasar. No pasa nada.</div>
  return <div className="cm-hoy">Hoy no avanzó de paso, pero cada intento cuenta.</div>
}

// ── Monedas y colección «Lugares de Bolivia» ────────────────────────────────
function Bolsa({ hijo, total, onAlbum }) {
  const al = albumDe(total, LUGARES)
  return (
    <div className="monedero">
      <div className="b-fila">
        <span className="b-eti">Monedas de {hijo.apodo}</span>
        {onAlbum ? (
          <button type="button" className="b-album" onClick={onAlbum}>
            🗺️ Lugares · {al.ganadas} de {LUGARES.length}
          </button>
        ) : null}
      </div>
      <div className="b-fila">
        <span className="b-total">🪙 {total}</span>
        <small>
          {al.completo
            ? '¡Colección completa! 🎉'
            : `${al.faltan === 1 ? 'Falta 1' : `Faltan ${al.faltan}`} para el próximo lugar`}
        </small>
      </div>
      <div className="b-barra" aria-hidden="true">
        <i style={{ width: `${al.avance * 100}%` }} />
      </div>
    </div>
  )
}

function MonedasSec({ m, total }) {
  if (!m) return null
  if (m.sinMonedas)
    return (
      <div className="ganadas-mon">
        <p className="mini">
          Hoy ya jugó sus {MINUTOS_CON_MONEDAS} minutos con monedas. La ronda cuenta igual para su
          escalera; mañana gana más. 🌙
        </p>
      </div>
    )
  if (!m.ganadas) return null
  const al = albumDe(total, LUGARES)
  return (
    <div className="ganadas-mon">
      <div className="gm-num">+{m.ganadas} 🪙</div>
      <div className="gm-det">
        {m.detalle.map(([t, n]) => (
          <div key={t}>
            <span>{t}</span>
            <b>+{n}</b>
          </div>
        ))}
      </div>
      <div className="b-fila">
        <span className="b-total chico">🪙 {total}</span>
        <small>{al.completo ? '¡Colección completa!' : `Faltan ${al.faltan} para el lugar`}</small>
      </div>
      <div className="b-barra" aria-hidden="true">
        <i style={{ width: `${al.avance * 100}%` }} />
      </div>
    </div>
  )
}

function Coleccion({ hijo, total, onVolver }) {
  const al = albumDe(total, LUGARES)
  const [abierta, setAbierta] = useState(null)
  return (
    <section className="album">
      <button type="button" className="salir" onClick={onVolver}>
        ‹ Volver
      </button>
      <h2>🗺️ Lugares de Bolivia de {hijo.apodo}</h2>
      <p className="mini">
        {al.ganadas} de {LUGARES.length}. Un lugar nuevo cada {POR_FIGURITA} monedas. Toquen uno
        para leer su dato juntos: ¿alguien de la familia lo conoce?
      </p>
      <Bolsa hijo={hijo} total={total} />
      <div className="a-grid">
        {LUGARES.map((f, i) => {
          const tiene = i < al.ganadas
          return (
            <button
              key={f.n}
              type="button"
              className={`a-fig ${tiene ? '' : 'falta'} ${i === al.ganadas ? 'prox' : ''}`}
              disabled={!tiene}
              aria-label={tiene ? f.n : `Lugar ${i + 1}: todavía no`}
              onClick={() => setAbierta(f)}
            >
              <span aria-hidden="true">{f.e}</span>
              <small>{tiene ? f.n : i === al.ganadas ? `🪙 ${(i + 1) * POR_FIGURITA}` : '?'}</small>
            </button>
          )
        })}
      </div>
      {abierta ? (
        <div className="a-dato">
          <strong>
            {abierta.e} {abierta.n}
          </strong>
          <p>{abierta.d}</p>
          <button
            type="button"
            className="oir"
            onClick={() => hablar(`${abierta.n}. ${abierta.d}`)}
          >
            🔊 Escuchar
          </button>
        </div>
      ) : null}
      <p className="ficha">
        Las monedas nunca se pierden y no se comparan con otros estudiantes. Son para motivar: no
        cambian la escalera ni la nota del colegio.
      </p>
    </section>
  )
}

// ── Festejos ───────────────────────────────────────────────────────────────
const COLORES_CONFETI = ['#f2b53a', '#2f7d55', '#48a174', '#e0892b', '#7cc4f2']
const Confeti = () => (
  <div className="confeti" aria-hidden="true">
    {Array.from({ length: 28 }, (_, i) => (
      <i
        key={i}
        style={{
          left: `${(i * 37) % 100}%`,
          animationDelay: `${(i % 7) * 0.12}s`,
          background: COLORES_CONFETI[i % 5],
        }}
      />
    ))}
  </div>
)

function FiestaSec({ tipo, c, pr, msg, lugar, onCerrar }) {
  if (tipo === 'lugar')
    return (
      <div className="fiesta" role="dialog" aria-modal="true" aria-label="¡Lugar nuevo!">
        <Confeti />
        <div className="f-caja super">
          <div className="f-emoji">{lugar.e}</div>
          <h2>¡Lugar nuevo en tu colección!</h2>
          <p className="f-ins">{lugar.n}</p>
          <p>{lugar.d}</p>
          <button type="button" className="jugar" onClick={onCerrar}>
            ¡A mi colección!
          </button>
        </div>
      </div>
    )
  const grande =
    tipo === 'super'
      ? c.insignia
      : tipo === 'sube'
        ? icono(pr.nivel)
        : tipo === 'dia1'
          ? '⭐'
          : tipo === 'repaso'
            ? '🔁'
            : '💪'
  const titulo =
    tipo === 'super'
      ? '¡Capacidad superada!'
      : tipo === 'sube'
        ? '¡Subiste de nivel!'
        : tipo === 'dia1'
          ? '¡Muy bien hoy!'
          : tipo === 'repaso'
            ? '¡No se te olvidó!'
            : 'A reforzar un poquito'
  return (
    <div className="fiesta" role="dialog" aria-modal="true" aria-label={titulo}>
      {['sube', 'super', 'repaso', 'dia1'].includes(tipo) ? <Confeti /> : null}
      <div className={`f-caja ${tipo}`}>
        <div className="f-emoji">{grande}</div>
        <h2>{titulo}</h2>
        {tipo === 'super' ? <p className="f-ins">{c.nombre}</p> : null}
        {tipo === 'sube' || tipo === 'super' ? (
          <Subida nivel={pr.nivel} />
        ) : (
          <Camino c={c} pr={pr} hoy={fechaLocal()} />
        )}
        <p>{msg}</p>
        <button type="button" className="jugar" onClick={onCerrar}>
          ¡Seguir!
        </button>
      </div>
    </div>
  )
}
