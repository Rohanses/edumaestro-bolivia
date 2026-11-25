/**
 * La escena que se toca y la caja de herramientas (dueño, 24-11-2026: «cada
 * que toque una paraba tome color», «una pequeña luz que marque al que están
 * contando o restando», «usa tu estilo 3D», «la misma base en todos los
 * juegos»). Las reglas puras están en lib/juegosFamilia/escenas.js.
 *
 * El color tiene significado: gris = todavía no lo contó; color con número =
 * ya lo contó. La luz amarilla marca el que se está contando y la roja el que
 * se va. Kusi dice cada número en voz alta (si el sonido está prendido).
 */
import { useEffect, useRef, useState } from 'react'
import {
  ejemploParecido,
  imagenDe,
  numeroDicho,
  puntosMarco,
  resultado,
  saltosRecta,
  sirveRecta,
  tramoRecta,
} from '../../lib/juegosFamilia/escenas.js'
import './escenaContar.css'

function Cosa({ cosa, n, luz, fuera, gris, onToca, etiqueta }) {
  const src = imagenDe(cosa)
  return (
    <button
      type="button"
      className={`cosa ${n ? 'contada' : ''} ${gris ? 'gris' : ''} ${luz ? `luz-${luz}` : ''} ${fuera ? 'fuera' : ''}`}
      onClick={onToca}
      disabled={fuera}
      aria-label={n ? `${etiqueta}: ${n}` : etiqueta}
    >
      <span className="halo" aria-hidden="true" />
      {src ? (
        <img src={src} alt="" draggable={false} />
      ) : (
        <span className="emoji" aria-hidden="true">
          {cosa}
        </span>
      )}
      <b aria-hidden="true">{n || ''}</b>
    </button>
  )
}

/** Arma el estado inicial: una lista por grupo, cada cosa con su número (0 = sin contar). */
const inicial = (escena) =>
  escena.grupos.map((g) =>
    g.partes.map((p) => p.map((x) => ({ cosa: x.cosa, quitado: x.quitado, n: 0, fuera: false }))),
  )

/**
 * La escena del ejercicio. En la resta hay tres momentos: contar los que había,
 * tocar los que se van (luz roja, se van volando) y contar los que quedan.
 */
export default function EscenaContar({ escena, decir, resuelta = false }) {
  const [cosas, setCosas] = useState(() => inicial(escena))
  // contar → (resta) quitar → recontar → listo
  const [fase, setFase] = useState('contar')
  const [luz, setLuz] = useState(null) // { g, p, k, color }
  const timer = useRef(null)
  useEffect(() => () => clearTimeout(timer.current), [])

  const prender = (pos, color) => {
    clearTimeout(timer.current)
    setLuz({ ...pos, color })
    timer.current = setTimeout(() => setLuz(null), 900)
  }

  const todas = (lista, filtro = () => true) => lista.flat(2).filter(filtro)
  const resta = escena.tipo === 'resta'
  // Los grupos de la multiplicación se cuentan seguido, como la suma.
  const suma = escena.tipo === 'suma' || escena.tipo === 'grupos'

  const tocar = (g, p, k) => {
    if (resuelta) return
    const x = cosas[g][p][k]
    if (x.fuera) return
    if (fase === 'quitar') {
      if (!x.quitado) {
        decir?.(
          `Toca ${escena.b === 1 ? 'el que se va' : `los ${numeroDicho(escena.b)} que se van`}.`,
        )
        return
      }
      const nuevo = cosas.map((gr, gi) =>
        gr.map((pa, pi) =>
          pa.map((y, ki) => (gi === g && pi === p && ki === k ? { ...y, fuera: true } : y)),
        ),
      )
      prender({ g, p, k }, 'roja')
      const seVan = todas(nuevo, (y) => y.fuera).length
      decir?.(
        seVan === escena.b
          ? escena.b === 1
            ? '¡Se fue!'
            : '¡Se fueron!'
          : seVan === 1
            ? 'Se va uno'
            : `Se van ${numeroDicho(seVan)}`,
      )
      setCosas(nuevo)
      if (seVan === escena.b) {
        // Los que quedan vuelven a gris: ahora se cuentan otra vez.
        timer.current = setTimeout(() => {
          setCosas((c) =>
            c.map((gr) => gr.map((pa) => pa.map((y) => (y.fuera ? y : { ...y, n: 0 })))),
          )
          setFase('recontar')
          decir?.('Ahora cuenta los que quedan.')
        }, 1100)
      }
      return
    }
    if (x.n) {
      // Ya contado: se prende otra vez su luz y se dice su número.
      prender({ g, p, k }, 'amarilla')
      decir?.(numeroDicho(x.n))
      return
    }
    // En la suma se sigue contando del primer grupo al segundo (contar todo);
    // si hay varios grupos sueltos («¿dónde hay más?»), cada uno se cuenta aparte.
    const ya =
      suma || resta
        ? todas(cosas, (y) => y.n && !y.fuera).length
        : todas([cosas[g]], (y) => y.n).length
    const n = ya + 1
    const nuevo = cosas.map((gr, gi) =>
      gr.map((pa, pi) => pa.map((y, ki) => (gi === g && pi === p && ki === k ? { ...y, n } : y))),
    )
    setCosas(nuevo)
    prender({ g, p, k }, 'amarilla')
    decir?.(numeroDicho(n))
    const faltan = todas(nuevo, (y) => !y.n && !y.fuera).length
    if (faltan) return
    if (resta && fase === 'contar') {
      timer.current = setTimeout(() => {
        setFase('quitar')
        decir?.(
          escena.b === 1
            ? 'Ahora toca el que se va.'
            : `Ahora toca los ${numeroDicho(escena.b)} que se van.`,
        )
      }, 900)
      return
    }
    setFase('listo')
  }

  const deNuevo = () => {
    clearTimeout(timer.current)
    setCosas(inicial(escena))
    setFase('contar')
    setLuz(null)
  }

  const guia = resuelta
    ? null
    : fase === 'contar'
      ? resta
        ? 'Toca cada uno para contar cuántos había.'
        : escena.tipo === 'grupos'
          ? 'Toca cada uno: cuenta todos los grupos seguido.'
          : suma
            ? 'Toca cada uno: cuenta los dos grupos juntos.'
            : 'Toca cada uno para contarlo.'
      : fase === 'quitar'
        ? `Ahora toca ${escena.b === 1 ? 'el que se va' : `los ${escena.b} que se van`}.`
        : fase === 'recontar'
          ? 'Cuenta los que quedan.'
          : resta
            ? '¡Ya contaste los que quedan! Elige la respuesta.'
            : '¡Ya contaste todos! Elige la respuesta.'

  return (
    <div className={`esc3d esc-${escena.tipo} fase-${fase}`}>
      {escena.grupos.map((g, gi) => (
        <div key={gi} className="esc-grupo">
          {g.etiqueta ? <span className="esc-etq">{g.etiqueta}</span> : null}
          {cosas[gi].map((parte, pi) => (
            <span key={pi} className="esc-parte">
              {pi > 0 ? (
                <span className="esc-mas" aria-label="más">
                  +
                </span>
              ) : null}
              {parte.map((x, ki) => (
                <Cosa
                  key={ki}
                  cosa={x.cosa}
                  n={x.fuera ? 0 : x.n}
                  // Sin contar va en gris; en la resta, los que se van se marcan en rojo.
                  gris={!x.n && !x.fuera && !resuelta}
                  fuera={x.fuera}
                  luz={
                    luz && luz.g === gi && luz.p === pi && luz.k === ki
                      ? luz.color
                      : fase === 'quitar' && x.quitado && !x.fuera
                        ? 'pide'
                        : null
                  }
                  etiqueta={x.cosa}
                  onToca={() => tocar(gi, pi, ki)}
                />
              ))}
            </span>
          ))}
        </div>
      ))}
      {guia ? (
        <div className="esc-guia" role="status">
          <span>👆 {guia}</span>
          {fase !== 'contar' || todas(cosas, (y) => y.n).length ? (
            <button type="button" className="enlace" onClick={deNuevo}>
              ↺ Contar de nuevo
            </button>
          ) : null}
        </div>
      ) : null}
    </div>
  )
}

// ── Caja de herramientas ─────────────────────────────────────────────────────

/** Repite una secuencia de pasos con un tiempo entre cada uno. */
function usePasos(total, ms, deps) {
  const [paso, setPaso] = useState(0)
  const [vuelta, setVuelta] = useState(0)
  // La caja se arma de nuevo en cada pregunta, así que basta empezar en 0.
  useEffect(() => {
    let k = 0
    const t = setInterval(() => {
      k += 1
      setPaso(k)
      if (k >= total) clearInterval(t)
    }, ms)
    return () => clearInterval(t)
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [vuelta, total, ms, ...deps])
  const otraVez = () => {
    setPaso(0)
    setVuelta((v) => v + 1)
  }
  return [paso, otraVez]
}

/** El marco de 10: se llenan los puntos uno a uno con la luz, y se tachan los que se quitan. */
export function MarcoDiez({ o, decir }) {
  const puntos = puntosMarco(o)
  const orden = puntos.map((p, k) => [p, k]).filter(([p]) => p)
  const [paso, otraVez] = usePasos(orden.length + 1, 650, [o.a, o.b, o.op])
  const ultimo = orden[paso - 1]
  useEffect(() => {
    if (!ultimo) return
    const [tipo] = ultimo
    if (tipo === 'quita') decir?.('menos uno')
    else decir?.(numeroDicho(orden.filter(([p], i) => i < paso && p !== 'quita').length))
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [paso])
  return (
    <div className="herr-panel">
      <div className="marcos">
        {Array.from({ length: puntos.length / 10 }, (_, m) => (
          <div key={m} className="marco10">
            {puntos.slice(m * 10, m * 10 + 10).map((p, i) => {
              const k = m * 10 + i
              const pos = orden.findIndex(([, kk]) => kk === k)
              const visto = pos >= 0 && pos < paso
              const ahora = pos === paso - 1
              return (
                <i
                  key={k}
                  className={`${visto ? p : ''} ${ahora ? (p === 'quita' ? 'luz-roja' : 'luz-amarilla') : ''}`}
                />
              )
            })}
          </div>
        ))}
      </div>
      <p className="herr-txt">
        {o.op === '+'
          ? `Verdes: ${o.a}. Azules: ${o.b === 1 ? 'el que se agrega' : `los ${o.b} que se agregan`}. Cuenta todos los puntos.`
          : `Había ${o.a}. ${o.b === 1 ? 'El que tiene ✕ se quita' : `Los ${o.b} con ✕ se quitan`}. Cuenta los que quedan.`}
      </p>
      <button type="button" className="sec" onClick={otraVez}>
        ▶ Otra vez
      </button>
    </div>
  )
}

/** La recta: la luz salta desde el primer número, de 1 en 1 (o de 10 en 10 primero). */
export function RectaSaltos({ o, decir }) {
  const saltos = saltosRecta(o)
  const [desde, hasta] = tramoRecta(o)
  const [paso, otraVez] = usePasos(saltos.length, 800, [o.a, o.b, o.op])
  useEffect(() => {
    const s = saltos[paso - 1]
    decir?.(numeroDicho(s ? s.hasta : o.a))
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [paso])
  const w = 340
  const x = (v) => 14 + ((v - desde) / (hasta - desde)) * (w - 28)
  const marcas = []
  const cada = hasta - desde > 30 ? 10 : hasta - desde > 20 ? 5 : 1
  for (let v = desde; v <= hasta; v++) marcas.push(v)
  const actual = paso ? saltos[paso - 1].hasta : o.a
  const arcos = saltos.slice(0, paso).map((s, k) => {
    const de = k ? saltos[k - 1].hasta : o.a
    const x1 = x(de),
      x2 = x(s.hasta),
      alto = s.de === 10 ? 34 : 20
    return (
      <path
        key={k}
        d={`M${x1},58 Q${(x1 + x2) / 2},${58 - alto} ${x2},58`}
        className={`arco ${k === paso - 1 ? 'nuevo' : ''} ${o.op === '+' ? '' : 'atras'}`}
      />
    )
  })
  return (
    <div className="herr-panel">
      <svg className="recta-saltos" viewBox={`0 0 ${w} 92`} role="img" aria-label="Recta numérica">
        <line x1="8" y1="58" x2={w - 8} y2="58" className="eje" />
        {marcas.map((v) => (
          <g key={v}>
            <line x1={x(v)} y1="52" x2={x(v)} y2="64" className={v % cada ? 'menor' : 'marca'} />
            {v % cada === 0 || v === o.a ? (
              <text x={x(v)} y="82" textAnchor="middle" className={v === o.a ? 'inicio' : ''}>
                {v}
              </text>
            ) : null}
          </g>
        ))}
        {arcos}
        <circle cx={x(o.a)} cy="58" r="6" className="punto-inicio" />
        <circle cx={x(actual)} cy="58" r="11" className="luz-recta" />
      </svg>
      <p className="herr-txt">
        {o.op === '+'
          ? `Empieza en ${o.a} y avanza ${o.b} hacia adelante.`
          : `Empieza en ${o.a} y retrocede ${o.b}.`}
        {saltos.some((s) => s.de === 10) ? ' Los saltos grandes son de 10.' : ''}
      </p>
      <button type="button" className="sec" onClick={otraVez}>
        ▶ Otra vez
      </button>
    </div>
  )
}

/**
 * «¿Cómo se hace?»: Kusi resuelve un ejemplo PARECIDO, paso a paso y con la
 * luz, sin regalar la respuesta del ejercicio. Sin cuenta, lee la pista.
 */
export function ComoSeHace({ o, cosa, pista, decir }) {
  const [ej] = useState(() => ejemploParecido(o))
  if (!ej) {
    return (
      <div className="herr-panel como">
        <p className="herr-txt grande">
          {pista || 'Lee otra vez la pregunta con calma, palabra por palabra.'}
        </p>
        <button type="button" className="sec" onClick={() => decir?.(pista)}>
          🔊 Escuchar
        </button>
      </div>
    )
  }
  if (Math.max(ej.a, resultado(ej)) <= 20)
    return <EjemploAnimado ej={ej} cosa={cosa} decir={decir} />
  if (!sirveRecta(ej)) {
    return (
      <div className="herr-panel como">
        <p className="herr-txt grande">
          {pista || 'Escribe la cuenta en el cuaderno, columna por columna.'}
        </p>
        <button type="button" className="sec" onClick={() => decir?.(pista)}>
          🔊 Escuchar
        </button>
      </div>
    )
  }
  // Con números grandes, el ejemplo va en la recta: primero las decenas.
  return (
    <div className="herr-panel como">
      <p className="herr-txt">
        Un ejemplo parecido: <b>{ej.op === '+' ? `${ej.a} + ${ej.b}` : `${ej.a} − ${ej.b}`}</b>
      </p>
      <RectaSaltos o={ej} decir={decir} />
      <p className="herr-txt">
        {ej.op === '+' ? `${ej.a} + ${ej.b}` : `${ej.a} − ${ej.b}`} = <b>{resultado(ej)}</b>. Ahora
        tú haz el tuyo.
      </p>
    </div>
  )
}

function EjemploAnimado({ ej, cosa = '🍎', decir }) {
  // Los pasos: contar los que hay, (resta) quitar uno por uno, contar el resultado.
  const pasos = []
  if (ej.op === '+') {
    for (let k = 1; k <= ej.a + ej.b; k++) pasos.push({ tipo: 'cuenta', k, n: k })
  } else {
    for (let k = 1; k <= ej.a; k++) pasos.push({ tipo: 'cuenta', k, n: k })
    for (let k = ej.a; k > ej.a - ej.b; k--) pasos.push({ tipo: 'quita', k })
    for (let k = 1; k <= ej.a - ej.b; k++) pasos.push({ tipo: 'recuenta', k, n: k })
  }
  pasos.push({ tipo: 'fin' })
  const [paso, otraVez] = usePasos(pasos.length, 750, [ej.a, ej.b, ej.op])
  const p = pasos[paso - 1]
  useEffect(() => {
    if (!p) {
      decir?.(
        ej.op === '+'
          ? `Mira: ${ej.a} más ${ej.b}. Cuento todos juntos.`
          : `Mira: había ${ej.a} y se van ${ej.b}.`,
      )
      return
    }
    if (p.tipo === 'quita') decir?.('se va')
    else if (p.tipo === 'fin')
      decir?.(
        ej.op === '+'
          ? `${ej.a} más ${ej.b} son ${resultado(ej)}. Ahora tú haz el tuyo.`
          : `${ej.a} menos ${ej.b} son ${resultado(ej)}. Ahora tú haz el tuyo.`,
      )
    else decir?.(numeroDicho(p.n))
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [paso])
  const total = ej.a + (ej.op === '+' ? ej.b : 0)
  const hecho = pasos.slice(0, paso)
  const quitadas = new Set(hecho.filter((x) => x.tipo === 'quita').map((x) => x.k))
  const recontando = hecho.some((x) => x.tipo === 'recuenta')
  const numero = (k) => {
    const lista = hecho.filter(
      (x) => x.k === k && (recontando ? x.tipo === 'recuenta' : x.tipo === 'cuenta'),
    )
    return lista.length ? lista[lista.length - 1].n : 0
  }
  const src = imagenDe(cosa)
  const parte = (k) => (ej.op === '+' ? (k <= ej.a ? 'a' : 'b') : quitadas.has(k) ? 'b' : 'a')
  return (
    <div className="herr-panel como">
      <p className="herr-txt">
        Un ejemplo parecido: <b>{ej.op === '+' ? `${ej.a} + ${ej.b}` : `${ej.a} − ${ej.b}`}</b>
      </p>
      <div className="ej-cosas">
        {Array.from({ length: total }, (_, i) => {
          const k = i + 1
          const n = quitadas.has(k) ? 0 : numero(k)
          const ahora = p && p.k === k
          return (
            <span
              key={k}
              className={`ej-cosa ${n ? 'contada' : 'gris'} ${quitadas.has(k) ? 'fuera' : ''} ${ahora ? (p.tipo === 'quita' ? 'luz-roja' : 'luz-amarilla') : ''} ${ej.op === '+' && k === ej.a + 1 ? 'corte' : ''}`}
            >
              {src ? <img src={src} alt="" /> : <span className="emoji">{cosa}</span>}
              <b>{n || ''}</b>
            </span>
          )
        })}
      </div>
      <div className="ej-cuenta" aria-live="polite">
        <span className={p && parte(p.k) === 'a' && p.tipo !== 'recuenta' ? 'luz' : ''}>
          {ej.a}
        </span>{' '}
        {ej.op === '+' ? '+' : '−'}{' '}
        <span className={p && (p.tipo === 'quita' || (ej.op === '+' && p.k > ej.a)) ? 'luz' : ''}>
          {ej.b}
        </span>{' '}
        ={' '}
        <span className={p?.tipo === 'fin' || p?.tipo === 'recuenta' ? 'luz' : ''}>
          {p?.tipo === 'fin' ? resultado(ej) : '?'}
        </span>
      </div>
      <button type="button" className="sec" onClick={otraVez}>
        ▶ Otra vez
      </button>
    </div>
  )
}

/**
 * La caja: siempre a la vista debajo de la pregunta. En 🌱 las herramientas
 * son libres; en 🌿 y ⭐ abrir una cuenta como ayuda (concreteness fading: el
 * niño pasa de los dibujos a las herramientas y de ahí a los números solos).
 */
export function CajaHerramientas({ o, cosa, pista, conMarco, conRecta, esAyuda, decir, onUsar }) {
  const [abierta, setAbierta] = useState(null)
  const abrir = (k) => {
    setAbierta((x) => (x === k ? null : k))
    if (abierta !== k) onUsar?.()
  }
  const herr = [
    conMarco && ['marco', '🟩', 'Marco de 10'],
    conRecta && ['recta', '📏', 'Recta'],
    ['como', '💡', '¿Cómo se hace?'],
  ].filter(Boolean)
  return (
    <div className="caja-herr">
      <div className="caja-titulo">
        🧰 Herramientas{esAyuda ? <small> · usarlas cuenta como ayuda</small> : null}
      </div>
      <div className="caja-botones" role="group" aria-label="Herramientas">
        {herr.map(([k, ic, nombre]) => (
          <button
            key={k}
            type="button"
            className="herr"
            aria-pressed={abierta === k}
            onClick={() => abrir(k)}
          >
            <span aria-hidden="true">{ic}</span> {nombre}
          </button>
        ))}
      </div>
      {abierta === 'marco' ? <MarcoDiez o={o} decir={decir} /> : null}
      {abierta === 'recta' ? <RectaSaltos o={o} decir={decir} /> : null}
      {abierta === 'como' ? <ComoSeHace o={o} cosa={cosa} pista={pista} decir={decir} /> : null}
    </div>
  )
}

/**
 * El texto con la luz que va palabra por palabra mientras Kusi lo lee: la
 * misma luz amarilla de contar, ahora en Lenguaje, para que el niño siga con
 * los ojos lo que escucha.
 */
export function TextoConLuz({ texto, luz = -1 }) {
  let k = -1
  return String(texto ?? '')
    .split(/(\s+)/)
    .map((t, i) => {
      if (!t.trim()) return t
      k += 1
      return (
        <span key={i} className={k === luz ? 'palabra-luz' : undefined}>
          {t}
        </span>
      )
    })
}
