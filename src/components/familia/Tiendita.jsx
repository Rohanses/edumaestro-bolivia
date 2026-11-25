import { useEffect, useRef, useState } from 'react'
import {
  NIVELES_TIENDA,
  asegurar,
  bs,
  cambioDeRosa,
  cuantos,
  desglose,
  fotoTienda,
  nivelTienda,
  nuevaCompra,
  nuevaVenta,
  nuevoPresu,
  num,
  opcionesTienda,
  r2,
  saltos,
  sumaTexto,
  totalDe,
} from '../../lib/juegosFamilia/tiendita.js'
import { img3d, ICONO } from '../../lib/juegosFamilia/imagenes3d.js'
import { sumarSegundos } from '../../lib/juegosFamilia/progreso.js'
import Columna from './Columna.jsx'
import { vaEnColumna } from '../../lib/juegosFamilia/columna.js'
import './tiendita.css'
import { useKusiDice } from './chiquitoVoz.js'

/*
 * «La tiendita de doña Rosa» (dueño, 07-11-2026: «que sea un juego y que todo
 * se mantenga como juego… tenga la apariencia de tienda»). La escena no cambia:
 * arriba doña Rosa (o la clienta), al medio el mostrador con la caja
 * registradora, abajo la vitrina. Lo que se abre sobre la vitrina es el
 * monedero, el cajón o las teclas de la caja.
 *
 * Una ronda son 2 visitas a la tienda. Cada pregunta cuenta como en los otros
 * juegos: «solo», «ayuda» (abrió la ayuda o se equivocó una vez) o «no» (se
 * equivocó dos veces y vio la explicación). Así entra a la escalera, a las
 * monedas y al informe para papás sin nada nuevo en la base.
 */
const VISITAS = 2
const MODOS = {
  comprar: {
    ic: '🛍️',
    nom: 'Ir a comprar',
    d: 'Te mandan con una lista. Elige, suma, paga y revisa tu cambio.',
  },
  vender: {
    ic: '🧑‍🍳',
    nom: 'Atender la tienda',
    d: 'Hoy tú eres el vendedor: cobra y da el cambio con la caja.',
  },
  presu: {
    ic: '💰',
    nom: 'Con mi plata',
    d: 'Tienes un monto. Elige sin pasarte y di cuánto te sobra.',
  },
}

// Sonidos cortos hechos en el momento, sin archivos: «tin» de caja, «bup» de error.
let ctxAudio = null
function tono(notas) {
  try {
    if (localStorage.getItem('familia-tiendita-sonido') === 'no') return
  } catch {
    /* sin almacenamiento: con sonido */
  }
  try {
    ctxAudio ||= new (window.AudioContext || window.webkitAudioContext)()
    let t = ctxAudio.currentTime
    for (const [f, d] of notas) {
      const o = ctxAudio.createOscillator()
      const g = ctxAudio.createGain()
      o.type = 'triangle'
      o.frequency.value = f
      g.gain.setValueAtTime(0.12, t)
      g.gain.exponentialRampToValueAtTime(0.001, t + d)
      o.connect(g).connect(ctxAudio.destination)
      o.start(t)
      o.stop(t + d)
      t += d * 0.8
    }
  } catch {
    /* sin audio */
  }
}
const SON = {
  toc: () => tono([[660, 0.07]]),
  bien: () =>
    tono([
      [880, 0.1],
      [1320, 0.18],
    ]),
  mal: () => tono([[220, 0.18]]),
  caja: () =>
    tono([
      [1046, 0.08],
      [1568, 0.08],
      [2093, 0.25],
    ]),
  plata: () =>
    tono([
      [1200, 0.05],
      [1500, 0.06],
    ]),
}
const vibrar = (ms) => {
  try {
    navigator.vibrate?.(ms)
  } catch {
    /* sin vibración */
  }
}

function Plata({ v, className = '' }) {
  if (v >= 10)
    return (
      <img className={`b ${className}`} alt={`Billete de ${bs(v)}`} src={fotoTienda(`b${v}`)} />
    )
  if (v >= 1)
    return <img className={`m ${className}`} alt={`Moneda de ${bs(v)}`} src={fotoTienda(`m${v}`)} />
  return (
    <svg
      className={`m ${className}`}
      viewBox="0 0 46 46"
      role="img"
      aria-label="Moneda de 50 centavos"
    >
      <circle cx="23" cy="23" r="21" fill="#e7b53b" stroke="#a87810" strokeWidth="2.5" />
      <circle cx="23" cy="23" r="15" fill="none" stroke="#a87810" strokeDasharray="2 2" />
      <text x="23" y="27" fontWeight="900" fontSize="11" textAnchor="middle" fill="#3b2a05">
        50 ctv
      </text>
    </svg>
  )
}
const Foto = ({ x, className = '' }) => (
  <img className={className} alt={x.s} src={fotoTienda(x.id)} />
)
/**
 * Dueño, 14-11-2026: al sumar, el niño tiene que ver los precios. Cada cosa
 * del mostrador lleva su precio grande debajo; así no depende de la vitrina.
 */
const FotoPrecio = ({ x, v, className = '' }) => (
  <span className={`conprecio ${className}`}>
    <Foto x={x} className="p" />
    <b>{bs(v)}</b>
  </span>
)
const lineasCaja = (el) =>
  el.map((e) => ({
    t: e.n > 1 ? `${e.n} ${e.x.p}` : e.x.s,
    v: Array.from({ length: e.n }, () => num(e.v)).join('+'),
  }))

function Saltos({ desde, hasta }) {
  return (
    <div className="saltos">
      <span className="n">{num(desde)}</span>
      {saltos(desde, hasta).map(([d, n]) => (
        <span key={n} style={{ display: 'contents' }}>
          <span className="s">+{num(d)}</span>
          <span className="n">{num(n)}</span>
        </span>
      ))}
    </div>
  )
}
function AyudaDinero({ el }) {
  const valores = el.flatMap((e) => Array.from({ length: e.n }, () => e.v))
  return (
    <>
      Pon la plata de cada cosa y júntala. Empieza por los billetes.
      <div className="din">
        {valores.map((v, i) => (
          <span key={i} style={{ display: 'contents' }}>
            {i ? <b style={{ padding: '0 3px' }}>+</b> : null}
            {desglose(v).map((d, k) => (
              <Plata key={k} v={d} />
            ))}
          </span>
        ))}
      </div>
    </>
  )
}

/** Teclas de la caja: 1.er error abre la pizarrita; el 2.º explica y espera. */
function Teclas({ pregunta, ok, extra, nv, ayuda, porque, cuenta, onDecir, onFin }) {
  const [ops] = useState(() => opcionesTienda(ok, extra, nv))
  // En columna (dueño, 15-11-2026): si la cuenta lleva o presta, el niño la
  // escribe como en el cuaderno, con los precios a la vista en el mostrador.
  const conColumna = Boolean(
    cuenta && cuenta.nums.length <= 5 && vaEnColumna(cuenta.nums, cuenta.op),
  )
  const [enColumna, setEnColumna] = useState(conColumna)
  const [vio, setVio] = useState(false)
  const [malas, setMalas] = useState([])
  const [bien, setBien] = useState(false)
  const [ayudo, setAyudo] = useState(false)
  const explica = malas.length >= 2
  // Modo chiquito (1.° y 2.°): la pregunta de la tienda se dice al aparecer.
  useKusiDice(typeof pregunta === 'string' ? pregunta : '')
  if (enColumna)
    return (
      <div className="panel teclas">
        <div className="pregunta">{pregunta}</div>
        <Columna
          cuenta={cuenta}
          porColumna={nv !== 'L' && nv !== 'C'}
          onFin={({ fallos, vio: v }) => {
            if (v) {
              SON.mal()
              return setVio(true)
            }
            SON.bien()
            vibrar(30)
            onFin(fallos ? 'ayuda' : 'solo')
          }}
        />
        {vio ? (
          <div className="fila">
            <button type="button" className="btn" onClick={() => onFin('no')}>
              Entendí, sigamos ›
            </button>
          </div>
        ) : (
          <button type="button" className="columna-otra" onClick={() => setEnColumna(false)}>
            Prefiero elegir el precio
          </button>
        )}
      </div>
    )
  const tocar = (v) => {
    if (bien || explica) return
    if (Math.abs(v - ok) < 1e-6) {
      setBien(true)
      SON.bien()
      vibrar(30)
      setTimeout(() => onFin(ayudo || malas.length ? 'ayuda' : 'solo'), 500)
      return
    }
    SON.mal()
    vibrar([40, 40, 40])
    const m = [...malas, v]
    setMalas(m)
    if (m.length === 1) {
      setAyudo(true)
      onDecir(
        <>
          Mmm, no es eso. Mira la <b>pizarrita</b> y prueba otra vez.
        </>,
        true,
      )
    } else
      onDecir(
        <>
          Equivocarse también enseña. <b>Mira por qué</b> y seguimos.
        </>,
      )
  }
  return (
    <div className="panel teclas">
      {!ayudo && !explica ? (
        <button type="button" className="foco" onClick={() => setAyudo(true)}>
          <img alt="" src={img3d(ICONO.pista)} />
          ¿No te sale?
        </button>
      ) : null}
      <div className="pregunta">{pregunta}</div>
      <div className="keys">
        {ops.map((v) => (
          <button
            key={v}
            type="button"
            className={`key ${malas.includes(v) ? 'malo' : ''} ${bien && Math.abs(v - ok) < 1e-6 ? 'bien' : ''}`}
            disabled={malas.includes(v) || bien || explica}
            onClick={() => tocar(v)}
          >
            {bs(v)}
          </button>
        ))}
      </div>
      {explica ? (
        <>
          <div className="pizarra">
            <div className="f mal">✗ Elegiste: {bs(malas[1])}</div>
            <div className="f bien">✓ Lo correcto es: {bs(ok)}</div>
            <b>¿Por qué?</b> {porque}
          </div>
          <div className="fila">
            <button type="button" className="btn" onClick={() => onFin('no')}>
              Entendí, sigamos ›
            </button>
          </div>
        </>
      ) : ayudo ? (
        <div className="pizarra">{ayuda}</div>
      ) : null}
    </div>
  )
}

/** Monedero (comprar) o cajón (atender): la plata tocada va al mostrador. */
function ContarPlata({
  clase,
  titulo,
  fuente,
  meta,
  verMeta = true,
  boton,
  cajon,
  pizarra,
  onMesa,
  onListo,
}) {
  const [puesto, setPuesto] = useState([])
  const suma = r2(puesto.reduce((s, i) => s + fuente[i], 0))
  const justo = Math.abs(suma - meta) < 1e-6
  const pasa = suma > meta + 1e-9
  useEffect(() => {
    onMesa(
      puesto.map((i, k) => (
        <button
          key={k}
          type="button"
          className="devolver"
          aria-label={`Devolver ${bs(fuente[i])}`}
          onClick={() => {
            SON.toc()
            setPuesto((p) => p.filter((_, j) => j !== k))
          }}
        >
          <Plata v={fuente[i]} className={`din ${fuente[i] >= 10 ? '' : 'm'}`} />
        </button>
      )),
    )
  }, [puesto, fuente, onMesa])
  const estado = !verMeta
    ? 'Cuando creas que está bien, entrégalo.'
    : suma === 0
      ? 'Toca la plata para ponerla en el mostrador.'
      : justo
        ? '¡Justo!'
        : pasa
          ? cajon
            ? 'Te pasaste: toca en el mostrador para devolver.'
            : 'Ya alcanza ✓'
          : `Faltan ${bs(r2(meta - suma))}`
  const cls = !verMeta ? '' : justo || (pasa && !cajon) ? 'listo' : pasa ? 'pasado' : ''
  const tomar = (i) => {
    SON.plata()
    vibrar(10)
    setPuesto((p) => (cajon || !p.includes(i) ? [...p, i] : p))
  }
  return (
    <div className={`panel ${clase}`}>
      <h3>
        {titulo}
        <span className="s">{verMeta ? `${bs(suma)} de ${bs(meta)}` : `Pusiste ${bs(suma)}`}</span>
      </h3>
      {cajon ? (
        <div className="compart">
          {fuente.map((v, i) => (
            <button key={i} type="button" aria-label={`Tomar ${bs(v)}`} onClick={() => tomar(i)}>
              <Plata v={v} />
            </button>
          ))}
        </div>
      ) : (
        <div className="plata">
          {fuente.map((v, i) =>
            puesto.includes(i) ? null : (
              <button key={i} type="button" onClick={() => tomar(i)}>
                <Plata v={v} />
              </button>
            ),
          )}
        </div>
      )}
      <div className={`medidor ${cls}`}>
        <div className="e">{estado}</div>
        {verMeta ? (
          <div className="barra">
            <div style={{ width: `${Math.min(100, (suma / meta) * 100)}%` }} />
          </div>
        ) : null}
      </div>
      {pizarra ? <div className="pizarra">{pizarra}</div> : null}
      <div className="fila">
        <button
          type="button"
          className="btn"
          disabled={!suma}
          onClick={() =>
            onListo(
              suma,
              puesto.map((i) => fuente[i]),
            )
          }
        >
          {boton}
        </button>
      </div>
    </div>
  )
}

export default function Tiendita({ a, pr, hijo, onSalir, onTerminar }) {
  const nv = nivelTienda(a.id, pr.nivel)
  const cfg = NIVELES_TIENDA[nv]
  const [modo, setModo] = useState(null)
  const [r, setR] = useState(null)
  const [paso, setPaso] = useState('')
  const [globo, setGlobo] = useState({ t: null, mal: false, n: 0 })
  const [lcd, setLcd] = useState({ lineas: [], total: 0, etiqueta: 'TOTAL', op: '' })
  const [mesa, setMesa] = useState([])
  const [pizarra, setPizarra] = useState(null)
  const [visita, setVisita] = useState(0)
  const [sonido, setSonido] = useState(() => {
    try {
      return localStorage.getItem('familia-tiendita-sonido') !== 'no'
    } catch {
      return true
    }
  })
  const [res, setRes] = useState([])
  const [desde, setDesde] = useState(0) // dónde empieza esta visita en `res`
  // Si se equivocó al pagar o al dar el cambio: esa parte cuenta «con ayuda».
  const err = useRef({ pago: false, cambio: false })
  const [confeti, setConfeti] = useState(0)

  useEffect(() => {
    const t = setInterval(() => sumarSegundos(hijo.id, 1), 1000)
    return () => clearInterval(t)
  }, [hijo.id])

  // El panel de respuestas va debajo de la vitrina (ya no la tapa): al abrirse,
  // se baja lo justo para verlo, y el mostrador con los precios queda arriba.
  useEffect(() => {
    const el = document.querySelector('.tiendita .panel')
    el?.scrollIntoView?.({ block: 'end', behavior: 'smooth' })
  }, [paso])

  const decir = (t, mal = false) => setGlobo((g) => ({ t, mal, n: g.n + 1 }))
  const anotar = (x) => setRes((rs) => [...rs, x])
  const ponerLcd = (lineas, o = {}) =>
    setLcd({ lineas, total: o.total ?? null, etiqueta: o.etiqueta ?? 'TOTAL', op: o.op ?? '' })

  const empezar = (m) => {
    SON.toc()
    err.current = { pago: false, cambio: false }
    setDesde(res.length)
    setModo(m)
    setPizarra(null)
    if (m === 'comprar') {
      const x = { ...nuevaCompra(nv), puestos: {} }
      setR(x)
      setPaso('elegir')
      decir(
        <>
          ¡Buenos días! {x.quien[0]} te mandó con una lista. <b>Toca en la vitrina</b> lo que
          necesitas.
        </>,
      )
    } else if (m === 'vender') {
      const x = { ...nuevaVenta(nv), puestos: {} }
      setR(x)
      setPaso('elegir')
      decir(
        <>
          ¡Hola! Quiero {x.elegidos.map((e) => cuantos(e.x, e.n)).join(' y ')}.{' '}
          <b>¿Me los pasas?</b>
        </>,
      )
    } else {
      const x = { ...nuevoPresu(nv), canasta: [] }
      setR(x)
      setPaso('canasta')
      decir(
        <>
          Tienes <b>{bs(x.presu)}</b>. Elige lo que quieras, ¡pero sin pasarte! Toca el mostrador
          para devolver algo.
        </>,
      )
    }
    ponerLcd([], { total: 0 })
    setMesa([])
  }

  // ── la vitrina: elegir lo de la lista (comprar y atender) ──
  const tocarProducto = (id, el) => {
    if (paso === 'canasta') {
      if (r.canasta.length >= 6) return decir('Ya no entra más en el mostrador 🙂.')
      SON.toc()
      return setR((x) => ({ ...x, canasta: [...x.canasta, id] }))
    }
    if (paso !== 'elegir') return
    const e = r.elegidos.find((q) => q.x.id === id)
    if (!e) {
      el.classList.remove('no')
      void el.offsetWidth
      el.classList.add('no')
      SON.mal()
      return decir(
        modo === 'vender'
          ? 'Eso no te pedí 🙂. Mira mi pedido arriba.'
          : 'Eso no está en tu lista 🙂. Mírala arriba.',
        true,
      )
    }
    if ((r.puestos[id] || 0) >= e.n)
      return decir(`Ya tienes ${cuantos(e.x, e.n)}. ¡Justo lo de la lista!`)
    SON.toc()
    vibrar(15)
    const puestos = { ...r.puestos, [id]: (r.puestos[id] || 0) + 1 }
    const x = { ...r, puestos }
    setR(x)
    const enMesa = r.elegidos.flatMap((q) => Array.from({ length: puestos[q.x.id] || 0 }, () => q))
    setMesa(
      enMesa.map((q, i) => (
        <FotoPrecio key={i} x={q.x} v={q.v} className={i === enMesa.length - 1 ? 'cae' : ''} />
      )),
    )
    ponerLcd(
      r.elegidos
        .filter((q) => puestos[q.x.id])
        .map((q) => ({
          t: puestos[q.x.id] > 1 ? `${puestos[q.x.id]} ${q.x.p}` : q.x.s,
          v: Array.from({ length: puestos[q.x.id] }, () => num(q.v)).join('+'),
        })),
      { total: null },
    )
    if (r.elegidos.every((q) => (puestos[q.x.id] || 0) >= q.n)) {
      decir(
        modo === 'vender' ? (
          <>
            ¡Eso es todo! <b>¿Cuánto te debo?</b>
          </>
        ) : (
          <>
            ¡Ya tienes todo! Vamos a la caja: <b>¿cuánto es en total?</b>
          </>
        ),
      )
      setPaso('esperar')
      setTimeout(() => {
        ponerLcd(lineasCaja(r.elegidos), { op: `${sumaTexto(r.elegidos)} =` })
        setPaso('sumar')
      }, 900)
    } else if (modo !== 'vender')
      decir(`${e.x.s[0].toUpperCase() + e.x.s.slice(1)}, ${bs(e.v)}. ¿Qué más llevas?`)
  }

  const final = () => {
    SON.caja()
    vibrar(60)
    setPaso('boleta')
    setConfeti((c) => c + 1)
    setVisita((v) => v + 1)
  }

  // ── pasos de cada modo ──
  let panel = null
  const n0 = r?.elegidos?.[0]
  if (paso === 'sumar' && r) {
    panel = (
      <Teclas
        key={`sumar-${visita}`}
        cuenta={{ nums: r.elegidos.map((x) => x.v), op: '+' }}
        nv={nv}
        pregunta={
          modo === 'vender' ? 'Marca en la caja: ¿cuánto le cobras?' : '¿Cuánto es en total?'
        }
        ok={r.total}
        extra={[r.total + 1, r.total - 1, r.total + (nv === 'L' ? 100 : 10), n0.v, r.total - n0.v]}
        ayuda={<AyudaDinero el={r.elegidos} />}
        porque={`Se suma el precio de cada cosa, también las que se repiten: ${sumaTexto(r.elegidos)} = ${num(r.total)}.`}
        onDecir={decir}
        onFin={(x) => {
          anotar(x)
          SON.caja()
          ponerLcd(lineasCaja(r.elegidos), { total: r.total })
          if (modo === 'vender') {
            decir(
              <>
                Tome, le pago con <b>{bs(r.paga)}</b>.
              </>,
            )
            setMesa([<Plata key="p" v={r.paga} className={`din ${r.paga >= 10 ? '' : 'm'}`} />])
            ponerLcd(
              [
                { t: 'Te paga', v: num(r.paga) },
                { t: 'Cobras', v: num(r.total) },
              ],
              { etiqueta: 'CAMBIO', op: `${num(r.paga)} − ${num(r.total)} =` },
            )
            setPaso(nv === 'L' ? 'darCambio' : 'cuantoCambio')
          } else {
            decir(
              <>
                Son <b>{bs(r.total)}</b>. Abre tu monedero y págame.
              </>,
            )
            setPaso('pagar')
          }
        }}
      />
    )
  } else if (paso === 'pagar') {
    panel = (
      <ContarPlata
        key={`pagar-${visita}`}
        clase="monedero"
        titulo="👛 Tu monedero"
        fuente={asegurar(cfg.cartera, r.total)}
        meta={r.total}
        boton="Pagar"
        onMesa={setMesa}
        onListo={(suma, puestos) => {
          if (suma < r.total - 1e-9) {
            SON.mal()
            err.current.pago = true
            return decir(`Te falta: pusiste ${bs(suma)} y son ${bs(r.total)}.`, true)
          }
          if (puestos.some((v) => suma - v >= r.total - 1e-9)) {
            SON.mal()
            err.current.pago = true
            return decir(
              <>
                Me das de más: hay plata que <b>no hace falta</b>. Tócala en el mostrador para
                guardarla.
              </>,
              true,
            )
          }
          anotar(err.current.pago ? 'ayuda' : 'solo')
          SON.caja()
          const cambio = r2(suma - r.total)
          setMesa(
            r.elegidos.flatMap((e) =>
              Array.from({ length: e.n }, (_, k) => (
                <FotoPrecio key={e.x.id + k} x={e.x} v={e.v} />
              )),
            ),
          )
          ponerLcd(
            [
              { t: 'Pagaste', v: num(suma) },
              { t: 'Cuesta', v: num(r.total) },
            ],
            { etiqueta: 'CAMBIO', op: `${num(suma)} − ${num(r.total)} =` },
          )
          if (cambio < 1e-9) {
            setR({ ...r, pagado: suma, cambio: 0 })
            decir('¡Pagaste justo! No hay cambio. ¡Gracias!')
            return final()
          }
          if (nv === 'N') {
            setR({ ...r, pagado: suma, cambio })
            decir(
              <>
                Ahora tu cambio. <b>¿Cuánto te tengo que devolver?</b>
              </>,
            )
            return setPaso('cambioN')
          }
          const dado = cambioDeRosa(cambio, nv, Math.random() < 0.45)
          setR({ ...r, pagado: suma, cambio, dado, rosaFallo: dado !== cambio })
          setMesa(
            desglose(dado).map((v, k) => (
              <Plata key={k} v={v} className={`din ${v >= 10 ? '' : 'm'}`} />
            )),
          )
          decir(
            <>
              Aquí tienes tu cambio, en el mostrador. <b>Cuéntalo</b>: ¿está completo?
            </>,
          )
          setPaso('revisar')
        }}
      />
    )
  } else if (paso === 'cambioN') {
    panel = (
      <Teclas
        key={`cn-${visita}`}
        cuenta={{ nums: [r.pagado, r.total], op: '-' }}
        nv={nv}
        pregunta="¿Cuánto cambio te da doña Rosa?"
        ok={r.cambio}
        extra={[r.cambio + 1, r.cambio - 1, r.total, r.pagado]}
        ayuda={
          <>
            Cuenta hacia arriba, desde lo que cuesta hasta lo que pagaste:
            <Saltos desde={r.total} hasta={r.pagado} />
            Los saltos suman <b>{bs(r.cambio)}</b>.
          </>
        }
        porque={`Al dinero que diste se le quita lo que cuesta: ${num(r.pagado)} − ${num(r.total)} = ${num(r.cambio)}.`}
        onDecir={decir}
        onFin={(x) => {
          anotar(x)
          ponerLcd(
            [
              { t: 'Pagaste', v: num(r.pagado) },
              { t: 'Cuesta', v: num(r.total) },
            ],
            { etiqueta: 'CAMBIO', total: r.cambio },
          )
          final()
        }}
      />
    )
  } else if (paso === 'revisar') {
    panel = (
      <Revisar
        key={`rev-${visita}`}
        r={r}
        onDecir={decir}
        onFin={(x) => {
          anotar(x)
          if (r.rosaFallo)
            setMesa(
              desglose(r.cambio).map((v, k) => (
                <Plata key={k} v={v} className={`din ${v >= 10 ? '' : 'm'}`} />
              )),
            )
          setTimeout(final, 1100)
        }}
      />
    )
  } else if (paso === 'cuantoCambio') {
    panel = (
      <Teclas
        key={`cc-${visita}`}
        cuenta={{ nums: [r.paga, r.total], op: '-' }}
        nv={nv}
        pregunta="¿Cuánto cambio le das?"
        ok={r.cambio}
        extra={[r.cambio + 1, r.cambio - 1, r.total, r.paga]}
        ayuda={
          <>
            Cuenta hacia arriba desde {num(r.total)} hasta {num(r.paga)}:
            <Saltos desde={r.total} hasta={r.paga} />
          </>
        }
        porque={`A lo que te pagó se le quita lo que cuesta: ${num(r.paga)} − ${num(r.total)} = ${num(r.cambio)}.`}
        onDecir={decir}
        onFin={(x) => {
          anotar(x)
          ponerLcd(
            [
              { t: 'Te paga', v: num(r.paga) },
              { t: 'Cobras', v: num(r.total) },
            ],
            { etiqueta: 'CAMBIO', total: r.cambio },
          )
          decir(
            <>
              Mi cambio de <b>{bs(r.cambio)}</b>, por favor.
            </>,
          )
          setPaso('darCambio')
        }}
      />
    )
  } else if (paso === 'darCambio') {
    const sinCifra = nv === 'L'
    panel = (
      <ContarPlata
        key={`dc-${visita}`}
        clase="cajon"
        cajon
        titulo="🗄️ El cajón de la caja"
        fuente={cfg.caja}
        meta={r.cambio}
        verMeta={!sinCifra}
        boton="Dar el cambio"
        pizarra={pizarra}
        onMesa={setMesa}
        onListo={(suma, puestos) => {
          if (Math.abs(suma - r.cambio) > 1e-6) {
            SON.mal()
            vibrar([40, 40, 40])
            err.current.cambio = true
            decir(
              suma > r.cambio ? (
                <>
                  Uy, me estás dando <b>de más</b>.
                </>
              ) : (
                <>
                  Creo que <b>me falta</b> cambio…
                </>
              ),
              true,
            )
            return setPizarra(
              <>
                Cuenta hacia arriba desde {num(r.total)} hasta {num(r.paga)}:
                <Saltos desde={r.total} hasta={r.paga} />
                {sinCifra ? (
                  <>
                    El cambio es <b>{bs(r.cambio)}</b>.{' '}
                  </>
                ) : null}
                Toma primero el billete más grande que entre.
              </>,
            )
          }
          const minimo = desglose(r.cambio).length
          if (sinCifra && puestos.length > minimo)
            return decir(
              <>
                ¡Está bien! Pero se puede con <b>{minimo}</b> en vez de {puestos.length}. Cambia
                monedas por un billete.
              </>,
            )
          anotar(err.current.cambio ? 'ayuda' : 'solo')
          setPizarra(null)
          SON.bien()
          decir(`¡Gracias! Mi cambio está completo: ${bs(r.cambio)}. ¡Volveré!`)
          setPaso('esperar')
          setTimeout(final, 900)
        }}
      />
    )
  } else if (paso === 'canasta') {
    panel = null
  } else if (paso === 'sumaPresu') {
    panel = (
      <Teclas
        key={`sp-${visita}-${r.intento}`}
        cuenta={{ nums: r.elegidos.map((x) => x.v), op: '+' }}
        nv={nv}
        pregunta="¿Cuánto suma lo que elegiste?"
        ok={r.total}
        extra={[r.total + 1, r.total - 1, r.total + 10, r.elegidos[0].v]}
        ayuda={<AyudaDinero el={r.elegidos} />}
        porque={`Se suma cada cosa: ${sumaTexto(r.elegidos)} = ${num(r.total)}.`}
        onDecir={decir}
        onFin={(x) => {
          anotar(x)
          SON.caja()
          ponerLcd(lineasCaja(r.elegidos), { total: r.total })
          if (r.total > r.presu + 1e-9) {
            decir(
              <>
                Son {bs(r.total)} y tienes {bs(r.presu)}: <b>te pasaste</b> por{' '}
                {bs(r2(r.total - r.presu))}. Devuelve algo.
              </>,
              true,
            )
            setPaso('esperar')
            return setTimeout(() => setPaso('canasta'), 1800)
          }
          const sobra = r2(r.presu - r.total)
          setR({ ...r, sobra })
          ponerLcd(
            [
              { t: 'Tienes', v: num(r.presu) },
              { t: 'Gastas', v: num(r.total) },
            ],
            { etiqueta: 'SOBRA', op: `${num(r.presu)} − ${num(r.total)} =` },
          )
          decir(
            <>
              ¡No te pasaste! Ahora dime: <b>¿cuánto te sobra?</b>
            </>,
          )
          setPaso('sobra')
        }}
      />
    )
  } else if (paso === 'sobra') {
    panel = (
      <Teclas
        key={`so-${visita}`}
        cuenta={{ nums: [r.presu, r.total], op: '-' }}
        nv={nv}
        pregunta={`Tienes ${bs(r.presu)}. ¿Cuánto te sobra?`}
        ok={r.sobra}
        extra={[r.sobra + 1, r.sobra - 1, r.total, r.sobra + 10]}
        ayuda={
          <>
            Cuenta hacia arriba desde lo que gastas hasta lo que tienes:
            <Saltos desde={r.total} hasta={r.presu} />
          </>
        }
        porque={`A lo que tienes se le quita lo que gastas: ${num(r.presu)} − ${num(r.total)} = ${num(r.sobra)}.`}
        onDecir={decir}
        onFin={(x) => {
          anotar(x)
          ponerLcd(
            [
              { t: 'Tienes', v: num(r.presu) },
              { t: 'Gastas', v: num(r.total) },
            ],
            { etiqueta: 'SOBRA', total: r.sobra },
          )
          decir(
            r.sobra === 0 ? (
              '¡Gastaste justo todo! Eso es planificar.'
            ) : (
              <>
                ¡Muy bien planificado! Te sobran <b>{bs(r.sobra)}</b>.
              </>
            ),
          )
          final()
        }}
      />
    )
  } else if (paso === 'boleta') {
    const ultima = visita >= VISITAS
    const ay = res.slice(desde).some((x) => x !== 'solo')
    panel = (
      <div className="panel teclas">
        <Boleta r={r} modo={modo} ay={ay} />
        <div className="fila">
          <button type="button" className="btn sec" onClick={onSalir}>
            Salir
          </button>
          {ultima ? (
            <button
              type="button"
              className="btn"
              onClick={() => onTerminar({ res, errores: [], fallos: [], miniReto: false })}
            >
              Ver cómo me fue ›
            </button>
          ) : (
            <button type="button" className="btn" onClick={() => empezar(modo)}>
              {modo === 'vender' ? 'Otro cliente ›' : 'Otra compra ›'}
            </button>
          )}
        </div>
      </div>
    )
  }

  if (!modo) return <Portada hijo={hijo} nv={nv} onSalir={onSalir} onElegir={empezar} />

  // La canasta de «Con mi plata»: lo elegido cae en el mostrador y se
  // devuelve tocándolo.
  const enMesa =
    paso === 'canasta'
      ? r.canasta.map((id, i) => {
          const p = r.productos.find((q) => q.id === id)
          return (
            <button
              key={i}
              type="button"
              className="devolver"
              aria-label={`Devolver ${p.s}`}
              onClick={() => {
                SON.toc()
                setR((x) => ({ ...x, canasta: x.canasta.filter((_, j) => j !== i) }))
              }}
            >
              <FotoPrecio
                x={p}
                v={r.precios[id]}
                className={i === r.canasta.length - 1 ? 'cae' : ''}
              />
            </button>
          )
        })
      : mesa
  const contar = (id) =>
    paso === 'canasta' ? r.canasta.filter((c) => c === id).length : (r.puestos?.[id] ?? 0)
  const mision =
    modo === 'presu'
      ? {
          t: `Tienes ${bs(r.presu)}`,
          its: [
            {
              ok: r.canasta.length > 0,
              t: `${r.canasta.length} elegida${r.canasta.length === 1 ? '' : 's'}`,
            },
          ],
        }
      : {
          t: modo === 'vender' ? 'Pedido de Sofía' : `Lista de ${r.quien[1]}`,
          its: r.elegidos.map((e) => ({
            ok: (r.puestos[e.x.id] || 0) >= e.n,
            x: e.x,
            t: e.n > 1 ? `${e.n} ${e.x.p}` : e.x.s,
          })),
        }

  return (
    <section className="tiendita" aria-label="La tiendita de doña Rosa">
      <div className="mision">
        <div className="t">{mision.t}</div>
        <div className="its">
          {mision.its.map((i, k) => (
            <span key={k} className={`it ${i.ok ? 'ok' : ''}`}>
              <span className="ck">{i.ok ? '✓' : ''}</span>
              {i.x ? <Foto x={i.x} /> : null}
              {i.t}
            </span>
          ))}
        </div>
      </div>
      <div className="hud">
        <button type="button" className="redondo" aria-label="Salir de la tienda" onClick={onSalir}>
          ‹
        </button>
        <span className="vuelta">
          {Math.min(visita + (paso === 'boleta' ? 0 : 1), VISITAS)} de {VISITAS}
        </span>
        <button
          type="button"
          className="redondo chico"
          aria-label={sonido ? 'Apagar el sonido' : 'Prender el sonido'}
          onClick={() => {
            const s = !sonido
            setSonido(s)
            try {
              localStorage.setItem('familia-tiendita-sonido', s ? 'si' : 'no')
            } catch {
              /* sin almacenamiento */
            }
          }}
        >
          {sonido ? '🔊' : '🔇'}
        </button>
      </div>
      <div className="fondo">
        {modo === 'vender' ? (
          <div className="calle">
            <div className="toldo" />
            <div className="montes" />
            <img className="cliente llega" alt="Sofía, la clienta" src={fotoTienda('clienta')} />
          </div>
        ) : (
          <img className="rosa" alt="Doña Rosa detrás del mostrador" src={fotoTienda('rosa')} />
        )}
        <div key={globo.n} className={`globo entra ${globo.mal ? 'mal' : ''}`} aria-live="polite">
          <small>{modo === 'vender' ? 'Sofía, la clienta' : 'Doña Rosa'}</small>
          {globo.t}
        </div>
      </div>
      <div className="mostrador">
        <div className="mesa">
          {enMesa.length ? (
            enMesa
          ) : (
            <span className="vacio">
              {paso === 'canasta'
                ? 'Lo que elijas cae aquí'
                : modo === 'vender'
                  ? 'Lo que te pide cae aquí'
                  : 'Lo que compres cae aquí'}
            </span>
          )}
        </div>
        <div className="caja">
          <div className="cuerpo">
            <div className="lcd" aria-label="Pantalla de la caja">
              {lcd.lineas.slice(-3).map((l, k) => (
                <div key={k} className="ln">
                  <span>{l.t}</span>
                  <span>{l.v}</span>
                </div>
              ))}
              {lcd.op ? <div className="op">{lcd.op}</div> : null}
              <div className="tot">
                <span>{lcd.etiqueta}</span>
                <span>{lcd.total == null ? <span className="q">?</span> : num(lcd.total)}</span>
              </div>
            </div>
            <div className="ranura" />
          </div>
        </div>
      </div>
      <div className="abajo">
        <div className="vitrina">
          {[r.productos.slice(0, 4), r.productos.slice(4, 8)].map((fila, k) => (
            <div key={k} className="repisa">
              {fila.map((p) => {
                const c = contar(p.id)
                return (
                  <button
                    key={p.id}
                    type="button"
                    className="prod"
                    aria-label={`${p.s}, ${bs(r.precios[p.id])}`}
                    onClick={(ev) => tocarProducto(p.id, ev.currentTarget)}
                  >
                    <Foto x={p} />
                    <span className="eti">{bs(r.precios[p.id])}</span>
                    {c ? <span className="ya">{c}</span> : null}
                  </button>
                )
              })}
            </div>
          ))}
        </div>
        {paso === 'canasta' ? (
          <div className="fila">
            <button
              type="button"
              className="btn"
              disabled={!r.canasta.length}
              onClick={() => {
                const m = new Map()
                for (const id of r.canasta) m.set(id, (m.get(id) || 0) + 1)
                const elegidos = [...m].map(([id, n]) => ({
                  x: r.productos.find((p) => p.id === id),
                  n,
                  v: r.precios[id],
                }))
                const total = totalDe(elegidos)
                setR({ ...r, elegidos, total, intento: (r.intento ?? 0) + 1 })
                setMesa(
                  r.canasta.map((id, i) => (
                    <FotoPrecio
                      key={i}
                      x={r.productos.find((p) => p.id === id)}
                      v={r.precios[id]}
                    />
                  )),
                )
                ponerLcd(lineasCaja(elegidos), { op: `${sumaTexto(elegidos)} =` })
                decir('¿Cuánto suma lo que elegiste?')
                setPaso('sumaPresu')
              }}
            >
              Ya elegí ›
            </button>
          </div>
        ) : null}
        {panel}
      </div>
      {confeti ? <Confeti key={confeti} /> : null}
    </section>
  )
}

/** Doña Rosa a veces da el cambio incompleto: el niño dice si está completo. */
function Revisar({ r, onDecir, onFin }) {
  const [malo, setMalo] = useState(null)
  const [ayudo, setAyudo] = useState(false)
  const [bien, setBien] = useState(null)
  const resp = (dijoCompleto) => {
    if (bien != null) return
    if (dijoCompleto === !r.rosaFallo) {
      setBien(dijoCompleto)
      SON.bien()
      onDecir(
        r.rosaFallo ? (
          <>
            ¡Uy, tienes razón! Me faltó. Aquí está: <b>{bs(r.cambio)}</b>. ¡Qué buen control!
          </>
        ) : (
          '¡Así es, está completo! Gracias por revisar.'
        ),
      )
      return onFin(ayudo || malo != null ? 'ayuda' : 'solo')
    }
    SON.mal()
    vibrar([40, 40, 40])
    setMalo(dijoCompleto)
    setAyudo(true)
    onDecir(
      <>
        Cuéntalo otra vez con calma. Mira la <b>pizarrita</b>.
      </>,
      true,
    )
  }
  const cls = (v) => `key ${malo === v ? 'malo' : ''} ${bien === v ? 'bien' : ''}`
  return (
    <div className="panel teclas">
      {!ayudo ? (
        <button type="button" className="foco" onClick={() => setAyudo(true)}>
          <img alt="" src={img3d(ICONO.pista)} />
          ¿No te sale?
        </button>
      ) : null}
      <div className="pregunta">
        Mira el cambio en el mostrador.
        <br />
        ¿Está completo?
      </div>
      <div className="keys">
        <button
          type="button"
          className={cls(true)}
          disabled={malo === true || bien != null}
          onClick={() => resp(true)}
        >
          ✓ Completo
        </button>
        <button
          type="button"
          className={cls(false)}
          disabled={malo === false || bien != null}
          onClick={() => resp(false)}
        >
          ✗ Me falta
        </button>
      </div>
      {ayudo ? (
        <div className="pizarra">
          Cuenta hacia arriba, desde lo que cuesta hasta lo que pagaste:
          <Saltos desde={r.total} hasta={r.pagado} />
          Los saltos suman <b>{bs(r.cambio)}</b>. Después cuenta lo que hay en el mostrador.
        </div>
      ) : null}
    </div>
  )
}

function Boleta({ r, modo, ay }) {
  return (
    <div className="boleta" role="status">
      <h4>Tiendita de doña Rosa</h4>
      <div className="sub">{modo === 'vender' ? 'Atendiste a Sofía' : 'Gracias por su compra'}</div>
      <div className="sep" />
      {(r.elegidos || []).map((e) => (
        <div key={e.x.id} className="ln">
          <span>{e.n > 1 ? `${e.n} ${e.x.p}` : e.x.s}</span>
          <span>{num(e.n * e.v)}</span>
        </div>
      ))}
      <div className="sep" />
      <div className="ln big">
        <span>TOTAL</span>
        <span>Bs {num(r.total)}</span>
      </div>
      {modo === 'presu' ? (
        <>
          <div className="ln">
            <span>Tenías</span>
            <span>{num(r.presu)}</span>
          </div>
          <div className="ln big">
            <span>Te sobra</span>
            <span>{num(r.sobra)}</span>
          </div>
        </>
      ) : (
        <>
          <div className="ln">
            <span>{modo === 'vender' ? 'Te pagó' : 'Pagaste'}</span>
            <span>{num(modo === 'vender' ? r.paga : r.pagado)}</span>
          </div>
          <div className="ln big">
            <span>Cambio</span>
            <span>{num(r.cambio ?? 0)}</span>
          </div>
        </>
      )}
      <div className="sello">
        <span className={ay ? 'ay' : ''}>{ay ? '👏 Con ayuda' : '🎉 ¡Solo!'}</span>
      </div>
      {r.rosaFallo ? <div className="sub">¡Pillaste a doña Rosa!</div> : null}
    </div>
  )
}

const COLORES = ['#d23c3c', '#f2b53a', '#2f9e5f', '#2f6fbf', '#7b3fa0']
function Confeti() {
  const [piezas] = useState(() =>
    Array.from({ length: 36 }, (_, i) => ({
      left: `${(i * 37) % 100}%`,
      background: COLORES[i % COLORES.length],
      animationDelay: `${(i % 7) * 0.08}s`,
    })),
  )
  return (
    <div className="confeti" aria-hidden="true">
      {piezas.map((s, i) => (
        <i key={i} style={s} />
      ))}
    </div>
  )
}

function Portada({ hijo, nv, onSalir, onElegir }) {
  return (
    <section className="tiendita fachada" aria-label="La tiendita de doña Rosa">
      <div className="hud">
        <button type="button" className="redondo" aria-label="Volver" onClick={onSalir}>
          ‹
        </button>
      </div>
      <div className="letrero">🏪 Tiendita de doña Rosa</div>
      <div className="toldo" />
      <div className="ventana">
        <img alt="Doña Rosa saluda desde su tiendita" src={fotoTienda('rosa')} />
        <div className="globo">
          <small>Doña Rosa</small>¡Hola, {hijo.apodo}! <b>¿Qué quieres hacer hoy?</b>
        </div>
      </div>
      <div className="carteles">
        {Object.entries(MODOS).map(([k, m]) => (
          <button key={k} type="button" className="cartel" onClick={() => onElegir(k)}>
            <span className="ic" aria-hidden="true">
              {m.ic}
            </span>
            <span>
              <b>{k === 'presu' ? `Con ${bs(NIVELES_TIENDA[nv].presu)}` : m.nom}</b>
              <span className="d">{m.d}</span>
            </span>
            <span className="fl" aria-hidden="true">
              ›
            </span>
          </button>
        ))}
      </div>
      <p className="nota-ronda">Dos visitas a la tienda y ves cómo te fue.</p>
    </section>
  )
}
