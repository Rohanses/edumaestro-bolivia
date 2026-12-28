/* eslint-disable react-refresh/only-export-components -- este archivo junta la
   configuración de cada juego del patio con la parte que se toca. */
import * as B from '../../../lib/juegosFamilia/patio/balanza.js'
import * as G from '../../../lib/juegosFamilia/patio/geoplano.js'
import * as F from '../../../lib/juegosFamilia/patio/fracciones.js'
import * as M from '../../../lib/juegosFamilia/patio/medidas.js'
import * as E from '../../../lib/juegosFamilia/patio/encuesta.js'
import * as T from '../../../lib/juegosFamilia/patio/termometro.js'
import * as R from '../../../lib/juegosFamilia/patio/radio.js'
import * as S from '../../../lib/juegosFamilia/patio/silabas.js'
import * as TR from '../../../lib/juegosFamilia/patio/tren.js'
import * as O from '../../../lib/juegosFamilia/patio/ordenes.js'
import * as L from '../../../lib/juegosFamilia/patio/lector.js'
import * as HI from '../../../lib/juegosFamilia/patio/historietas.js'
import * as ES from '../../../lib/juegosFamilia/patio/escucha.js'
import { useEscucha } from './useEscucha.js'
import * as A from '../../../lib/juegosFamilia/abaco.js'
import { Soroban, TutorialAbaco } from '../Abaco.jsx'
import { useEffect, useRef, useState } from 'react'
import { Opciones } from './JuegoPatio.jsx'

/**
 * Los juegos del patio que usan el molde de JuegoPatio.jsx. La lista que ve la
 * familia (nombre, para qué grados, a qué aprendizaje suma) está en
 * lib/juegosFamilia/patio.js; aquí, cómo se juega cada uno.
 */
/** La voz del celular. Sin voz, el texto sigue en pantalla. */
export function hablar(texto) {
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

// ── ⚖️ La balanza de la feria ──────────────────────────────────────────────
/**
 * Una pesa de verdad: de metal con asa y lo que pesa escrito (dueño,
 * 19-11-2026, con fotos de balanzas). Más grande cuanto más pesa; las de
 * gramos son doradas y chiquitas, las de libras, azules.
 */
function Pesa({ valor, u, escala = 1, como = 'span', ...props }) {
  const Tag = como
  const t = Math.round(38 + 22 * escala)
  return (
    <Tag
      className={`pt-pesa pt-pesa-${u} ${String(valor).length > 2 ? 'largo' : ''}`}
      style={{ '--t': `${t}px` }}
      {...props}
    >
      <svg viewBox="0 0 40 44" aria-hidden="true">
        <circle cx="20" cy="8" r="6" className="asa" />
        <path
          d="M9 16 Q9 13 12 13 L28 13 Q31 13 31 16 L35 40 Q35 43 32 43 L8 43 Q5 43 5 40 Z"
          className="cuerpo"
        />
        <path d="M11 17 L13 39" className="brillo" />
      </svg>
      <b>
        {valor}
        <small>{u}</small>
      </b>
    </Tag>
  )
}

/** Qué tan grande dibujar cada pesa: según su lugar entre las del cajón. */
const escalaDe = (reto, p) => {
  const ps = reto.pesas ?? [p]
  const i = ps.indexOf(p)
  return i < 0 ? 0.6 : i / Math.max(1, ps.length - 1)
}

function AreaBalanza({ reto, valor, setValor, listo }) {
  const u = reto.u ?? 'kg'
  const derecha = reto.tipo === 'equilibrar' ? B.sumaPesas(valor ?? []) : reto.total
  const izquierda = reto.tipo === 'equilibrar' ? reto.peso : reto.total
  // Inclinación: hacia el lado que pesa más (sólo al equilibrar se mueve).
  const paso = reto.pesas ? reto.pesas[0] : 1
  const giro =
    reto.tipo === 'equilibrar'
      ? Math.max(-12, Math.min(12, ((derecha - izquierda) / paso) * 1.5))
      : 0
  const cosas = reto.tipo === 'equilibrar' || reto.tipo === 'cuanto' ? 1 : reto.k
  return (
    <div className="pt-area">
      <div
        className="pt-balanza"
        aria-label={`Balanza: izquierda ${izquierda} ${u}, derecha ${derecha} ${u}`}
      >
        <div className="pt-brazo" style={{ transform: `rotate(${giro}deg)` }}>
          <div className="pt-plato izq">
            <div className="pt-carga">
              {Array.from({ length: cosas }, (_, k) => (
                <span key={k} className="pt-cosa">
                  {reto.cosa.e}
                  <small>{reto.tipo === 'equilibrar' ? `${reto.peso} ${u}` : '?'}</small>
                </span>
              ))}
              {reto.pesa ? <Pesa valor={reto.pesa} u={u} escala={0.4} /> : null}
            </div>
          </div>
          <div className="pt-plato der">
            <div className="pt-carga">
              {reto.tipo === 'equilibrar' ? (
                (valor ?? []).map((p, k) => (
                  <Pesa
                    key={k}
                    como="button"
                    type="button"
                    valor={p}
                    u={u}
                    escala={escalaDe(reto, p) * 0.7}
                    aria-label={`Sacar la pesa de ${p} ${u}`}
                    disabled={listo}
                    onClick={() => setValor(valor.filter((_, j) => j !== k))}
                  />
                ))
              ) : (
                <Pesa valor={reto.total} u={u} escala={1} />
              )}
            </div>
          </div>
        </div>
        <div className="pt-pie" aria-hidden="true" />
      </div>
      {reto.tipo === 'equilibrar' ? (
        <div className="pt-cajon">
          <span>Pesas en {B.UNIDADES[reto.unidad ?? 'kg'].largo}:</span>
          <div className="pt-cajon-pesas">
            {reto.pesas.map((p) => (
              <Pesa
                key={p}
                como="button"
                type="button"
                valor={p}
                u={u}
                escala={escalaDe(reto, p)}
                disabled={listo}
                aria-label={`Poner una pesa de ${p} ${u}`}
                onClick={() => setValor([...(valor ?? []), p])}
              />
            ))}
          </div>
        </div>
      ) : (
        <Opciones
          opciones={reto.opciones}
          valor={valor}
          setValor={setValor}
          listo={listo}
          etiqueta={(o) => `${o} ${u}`}
        />
      )}
      {reto.dato ? <p className="pt-dato">📏 {reto.dato}</p> : null}
    </div>
  )
}

export const BALANZA = {
  id: 'balanza',
  // Tiene sumas y restas: se puede abrir el cuaderno de cuentas.
  cuentas: true,
  titulo: 'La balanza de la feria',
  ic: '⚖️',
  saludo: (h) =>
    `¡Hola, ${h.apodo}! En la feria todo se pesa. Cuando los dos platillos pesan lo mismo, la balanza queda derecha.`,
  modos: B.modosBalanza,
  aprendizaje: (g) => B.APRENDIZAJE_BALANZA[Number(g)],
  armar: B.armarBalanza,
  inicial: B.inicialBalanza,
  revisar: B.revisarBalanza,
  pista: B.pistaBalanza,
  respuesta: B.respuestaBalanza,
  explicar: B.explicarBalanza,
  enunciado: (r) =>
    r.tipo === 'equilibrar'
      ? {
          titulo: `${r.cosa.e} ${r.cosa.n} pesa ${r.peso} ${r.u ?? 'kg'}`,
          sub: 'Pon pesas en el otro platillo hasta que quede derecha. Toca una pesa para sacarla.',
        }
      : r.tipo === 'cuanto'
        ? {
            titulo: `¿Cuánto pesa ${r.cosa.n}?`,
            sub: `La balanza está derecha: ${r.cosa.n} y una pesa de ${r.pesa} ${r.u ?? 'kg'} pesan lo mismo que ${r.total} ${r.u ?? 'kg'}.`,
          }
        : {
            titulo: `¿Cuánto pesa cada bolsa de ${r.cosa.n}?`,
            sub: `${r.k} bolsas iguales de ${r.cosa.n}${r.pesa ? ` y una pesa de ${r.pesa} ${r.u ?? 'kg'}` : ''} pesan ${r.total} ${r.u ?? 'kg'}.`,
          },
  Area: AreaBalanza,
  // Quita la última pesa puesta (también se puede tocar la pesa en el platillo).
  deshacer: (r, v) => (r.tipo === 'equilibrar' && v?.length ? v.slice(0, -1) : null),
}

// ── 📐 El geoplano ──────────────────────────────────────────────────────────
function AreaGeoplano({ valor, setValor, listo }) {
  const n = G.CLAVOS
  const S = 60
  const pos = (c) => 30 + c * S
  const tocar = (x, y) => {
    if (listo || valor.cerrada) return
    const pts = valor.pts
    if (pts.length >= 3 && pts[0][0] === x && pts[0][1] === y)
      return setValor({ pts, cerrada: true })
    const ult = pts.at(-1)
    if (ult && ult[0] === x && ult[1] === y) return
    setValor({ pts: [...pts, [x, y]], cerrada: false })
  }
  const linea = valor.pts.map((p) => `${pos(p[0])},${pos(p[1])}`).join(' ')
  return (
    <div className="pt-area">
      <svg
        className="pt-geoplano"
        viewBox="0 0 300 300"
        role="group"
        aria-label="Geoplano de 5 por 5 clavos"
      >
        <rect x="4" y="4" width="292" height="292" rx="18" className="pt-tabla" />
        {valor.cerrada ? (
          <polygon points={linea} className="pt-liga cerrada" />
        ) : (
          <polyline points={linea} className="pt-liga" />
        )}
        {Array.from({ length: n * n }, (_, k) => {
          const x = k % n
          const y = Math.floor(k / n)
          const i = valor.pts.findIndex((p) => p[0] === x && p[1] === y)
          return (
            <g key={k}>
              <circle
                cx={pos(x)}
                cy={pos(y)}
                r="22"
                className="pt-toque"
                role="button"
                tabIndex={0}
                aria-label={`Clavo ${x + 1}, ${y + 1}${i === 0 && !valor.cerrada && valor.pts.length >= 3 ? ', cerrar aquí' : ''}`}
                onClick={() => tocar(x, y)}
                onKeyDown={(e) => (e.key === 'Enter' || e.key === ' ') && tocar(x, y)}
              />
              <circle
                cx={pos(x)}
                cy={pos(y)}
                r={i >= 0 ? 9 : 6}
                className={`pt-clavo ${i === 0 ? 'primero' : i > 0 ? 'usado' : ''}`}
              />
            </g>
          )
        })}
      </svg>
    </div>
  )
}

export const GEOPLANO = {
  id: 'geoplano',
  // El cuaderno de cuentas sólo en perímetro y área: en «Haz un triángulo»
  // no hay nada que calcular (25-11-2026).
  cuentas: (r) => ['perimetro', 'area', 'areaTri'].includes(r?.tipo),
  titulo: 'El geoplano',
  ic: '📐',
  saludo: (h) =>
    `¡Hola, ${h.apodo}! Toca los clavos para tender la liga. Para cerrar la figura, toca otra vez el primer clavo.`,
  modos: G.modosGeoplano,
  aprendizaje: (g) => G.APRENDIZAJE_GEOPLANO[Number(g)],
  armar: G.armarGeoplano,
  inicial: G.inicialGeoplano,
  revisar: G.revisarGeoplano,
  pista: G.pistaGeoplano,
  respuesta: G.respuestaGeoplano,
  enunciado: G.enunciadoGeoplano,
  Area: AreaGeoplano,
  // Dueño, 19-11-2026: «el geoplano no tiene para borrar». Quita el último
  // clavo (o vuelve a abrir la figura si ya estaba cerrada).
  deshacer: (r, v) =>
    v.cerrada ? { ...v, cerrada: false } : v.pts.length ? { ...v, pts: v.pts.slice(0, -1) } : null,
}

// ── 🍫 La feria de fracciones ───────────────────────────────────────────────
function AreaFracciones({ reto, valor, setValor, listo }) {
  const total = F.totalCuadritos(reto)
  const pintado = new Set(valor)
  const tocar = (i) => {
    if (listo) return
    setValor(pintado.has(i) ? valor.filter((x) => x !== i) : [...valor, i])
  }
  return (
    <div className="pt-area">
      <div
        className="pt-chocolate"
        style={{ gridTemplateColumns: `repeat(${reto.cols}, minmax(0, 1fr))` }}
        role="group"
        aria-label={`Chocolate de ${total} cuadritos`}
      >
        {Array.from({ length: total }, (_, i) => (
          <button
            key={i}
            type="button"
            className={`pt-cuadrito ${pintado.has(i) ? 'pintado' : ''} ${F.marcado(reto, i) ? '' : 'fuera'}`}
            aria-pressed={pintado.has(i)}
            aria-label={`Cuadrito ${i + 1}`}
            onClick={() => tocar(i)}
          />
        ))}
      </div>
      <p className="pt-cuenta">
        Pintaste {valor.length} de {total}
      </p>
    </div>
  )
}

export const FRACCIONES = {
  id: 'fracciones',
  titulo: 'La feria de fracciones',
  ic: '🍫',
  saludo: (h) =>
    `¡Hola, ${h.apodo}! En este puesto se vende chocolate por partes. Pinta los cuadritos que pide cada pedido.`,
  modos: F.modosFracciones,
  aprendizaje: (g) => F.APRENDIZAJE_FRACCIONES[Number(g)],
  armar: F.armarFracciones,
  inicial: F.inicialFracciones,
  revisar: F.revisarFracciones,
  pista: F.pistaFracciones,
  respuesta: F.respuestaFracciones,
  enunciado: F.enunciadoFracciones,
  Area: AreaFracciones,
}

// ── 📏 El sastre y el albañil ───────────────────────────────────────────────
function Regla({ reto }) {
  const cm = 15
  const W = 330
  const px = (W - 20) / cm
  const x0 = 10
  const largo = reto.largo + reto.mm / 10
  return (
    <svg className="pt-regla" viewBox={`0 0 ${W} 110`} aria-label="Regla en centímetros">
      <rect
        x={x0 + reto.desde * px}
        y="10"
        width={largo * px}
        height="26"
        rx="8"
        fill={reto.cosa.color}
        className="pt-objeto"
      />
      <rect x="2" y="46" width={W - 4} height="58" rx="6" className="pt-madera" />
      {Array.from({ length: cm * 10 + 1 }, (_, k) => {
        const x = x0 + (k * px) / 10
        const alto = k % 10 === 0 ? 20 : k % 5 === 0 ? 14 : 8
        return <line key={k} x1={x} x2={x} y1="46" y2={46 + alto} className="pt-raya" />
      })}
      {Array.from({ length: cm + 1 }, (_, k) => (
        <text key={k} x={x0 + k * px} y="86" className="pt-num">
          {k}
        </text>
      ))}
    </svg>
  )
}
function AreaMedidas({ reto, valor, setValor, listo }) {
  const conRegla = ['medir', 'medirDesde', 'mm'].includes(reto.tipo)
  return (
    <div className="pt-area">
      {conRegla ? (
        <Regla reto={reto} />
      ) : (
        <div className="pt-cartel">{reto.tipo === 'estimar' ? '🤔' : '🔁'}</div>
      )}
      <Opciones
        opciones={reto.opciones}
        valor={valor}
        setValor={setValor}
        listo={listo}
        etiqueta={M.etiquetaMedidas(reto)}
      />
    </div>
  )
}

export const MEDIDAS = {
  id: 'medidas',
  // Tiene sumas y restas: se puede abrir el cuaderno de cuentas.
  cuentas: true,
  titulo: 'El sastre y el albañil',
  ic: '📏',
  saludo: (h) =>
    `¡Hola, ${h.apodo}! El sastre y el albañil miden todo el día. Ayúdalos a medir, a calcular más o menos y a cambiar de unidad.`,
  modos: M.modosMedidas,
  aprendizaje: (g) => M.APRENDIZAJE_MEDIDAS[Number(g)],
  armar: M.armarMedidas,
  inicial: () => null,
  revisar: M.revisarMedidas,
  pista: M.pistaMedidas,
  respuesta: (r) => r.ok,
  explicar: M.explicarMedidas,
  enunciado: M.enunciadoMedidas,
  Area: AreaMedidas,
}

// ── 📊 La encuesta del curso ────────────────────────────────────────────────
function AreaEncuesta({ reto, valor, setValor, listo }) {
  const armar = reto.tipo === 'armar'
  const alturas = armar ? valor : reto.votos.map((v) => v / reto.esc)
  const tope = 8
  return (
    <div className="pt-area">
      {armar ? (
        <ul className="pt-votos">
          {reto.tema.cats.map(([n, e], k) => (
            <li key={n}>
              {e} {n}: <b>{reto.votos[k]}</b> votos
            </li>
          ))}
        </ul>
      ) : null}
      <div className="pt-grafico" role="group" aria-label="Gráfico de barras">
        {reto.tema.cats.map(([n, e], k) => (
          <div key={n} className="pt-col">
            {armar ? (
              <button
                type="button"
                className="pt-mas"
                disabled={listo || alturas[k] >= tope}
                aria-label={`Subir ${n}`}
                onClick={() => setValor(valor.map((x, j) => (j === k ? x + 1 : x)))}
              >
                +
              </button>
            ) : null}
            <div className="pt-pila">
              {Array.from({ length: tope }, (_, j) => (
                <i key={j} className={tope - j <= alturas[k] ? 'lleno' : ''} />
              ))}
            </div>
            <span className="pt-cat">
              <span aria-hidden="true">{e}</span>
              {n}
            </span>
            {armar ? (
              <button
                type="button"
                className="pt-mas"
                disabled={listo || alturas[k] <= 0}
                aria-label={`Bajar ${n}`}
                onClick={() => setValor(valor.map((x, j) => (j === k ? x - 1 : x)))}
              >
                −
              </button>
            ) : null}
          </div>
        ))}
      </div>
      {reto.esc > 1 ? <p className="pt-cuenta">Cada cuadrito = 2 votos</p> : null}
      {armar ? null : (
        <Opciones opciones={reto.opciones} valor={valor} setValor={setValor} listo={listo} />
      )}
    </div>
  )
}

export const ENCUESTA = {
  id: 'encuesta',
  // Tiene sumas y restas: se puede abrir el cuaderno de cuentas.
  cuentas: true,
  titulo: 'La encuesta del curso',
  ic: '📊',
  saludo: (h) =>
    `¡Hola, ${h.apodo}! Preguntamos a los compañeros qué les gusta. Arma el gráfico con los votos y responde. Después puedes hacer tu propia encuesta en casa.`,
  modos: E.modosEncuesta,
  aprendizaje: (g) => E.APRENDIZAJE_ENCUESTA[Number(g)],
  armar: E.armarEncuesta,
  inicial: E.inicialEncuesta,
  revisar: E.revisarEncuesta,
  pista: E.pistaEncuesta,
  respuesta: E.respuestaEncuesta,
  enunciado: E.enunciadoEncuesta,
  Area: AreaEncuesta,
}

// ── 🌡️ El termómetro del Illimani ──────────────────────────────────────────
function AreaTermometro({ reto, valor, setValor, listo }) {
  const marcas = []
  for (let t = T.MAX_T; t >= T.MIN_T; t--) marcas.push(t)
  const actual = reto.tipo === 'diferencia' ? null : valor
  // Cada rayita mide 8 px dentro de 248 px: el líquido llega justo al centro
  // de la rayita de su temperatura.
  const nivel = (t) => ((4 + ((t - T.MIN_T) * 240) / (T.MAX_T - T.MIN_T)) / 248) * 100
  return (
    <div className="pt-area pt-termo-area">
      <div className="pt-termo">
        <div className="pt-escala">
          {marcas.map((t) => (
            <span
              key={t}
              className={`${t === 0 ? 'cero' : ''} ${t % 5 === 0 ? 'cinco' : ''} ${t === reto.frio || t === reto.calor ? 'ref' : ''}`}
            >
              {t % 5 === 0 || t === reto.frio || t === reto.calor
                ? T.grados(t).replace(' °C', '°')
                : ''}
            </span>
          ))}
        </div>
        <div className="pt-tubo">
          {actual != null ? (
            <i style={{ height: `${nivel(actual)}%` }} className={actual < 0 ? 'frio' : ''} />
          ) : null}
        </div>
      </div>
      {reto.tipo === 'diferencia' ? (
        <Opciones
          opciones={reto.opciones}
          valor={valor}
          setValor={setValor}
          listo={listo}
          etiqueta={(o) => `${o} grados`}
        />
      ) : (
        <div className="pt-flechas">
          <button
            type="button"
            className="pt-btn sec"
            disabled={listo || valor >= T.MAX_T}
            onClick={() => setValor(valor + 1)}
            aria-label="Subir un grado"
          >
            ▲ Sube
          </button>
          <b className="pt-temp">{T.grados(valor)}</b>
          <button
            type="button"
            className="pt-btn sec"
            disabled={listo || valor <= T.MIN_T}
            onClick={() => setValor(valor - 1)}
            aria-label="Bajar un grado"
          >
            ▼ Baja
          </button>
        </div>
      )}
    </div>
  )
}

export const TERMOMETRO = {
  id: 'termometro',
  titulo: 'El termómetro del Illimani',
  ic: '🌡️',
  saludo: (h) =>
    `¡Hola, ${h.apodo}! En Bolivia hay lugares bajo cero y lugares muy calurosos. Bajo cero los números llevan el signo −.`,
  modos: T.modosTermometro,
  aprendizaje: (g) => T.APRENDIZAJE_TERMOMETRO[Number(g)],
  armar: T.armarTermometro,
  inicial: T.inicialTermometro,
  revisar: T.revisarTermometro,
  pista: T.pistaTermometro,
  respuesta: T.respuestaTermometro,
  enunciado: T.enunciadoTermometro,
  Area: AreaTermometro,
}

// ── 📻 La radio de Kusi ─────────────────────────────────────────────────────
function AreaRadio({ reto, valor, setValor, listo, nivel }) {
  return (
    <div className="pt-area">
      <div className="pt-radio">
        <button type="button" className="pt-btn" onClick={() => hablar(reto.cuento.texto)}>
          🔊 {reto.k === 0 ? 'Escuchar el cuento' : 'Escuchar otra vez'}
        </button>
        {nivel === 'N' ? <p className="pt-texto">{reto.cuento.texto}</p> : null}
      </div>
      <Opciones opciones={reto.opciones} valor={valor} setValor={setValor} listo={listo} />
    </div>
  )
}

export const RADIO = {
  id: 'radio',
  titulo: 'La radio de Kusi',
  ic: '📻',
  saludo: (h) =>
    `¡Hola, ${h.apodo}! Soy Kusi y hoy cuento cuentos por la radio. Escucha bien: después te hago preguntas. Sube el volumen del celular.`,
  nota: 'Dos cuentos con tres preguntas cada uno.',
  modos: R.modosRadio,
  aprendizaje: (g) => R.APRENDIZAJE_RADIO[Number(g)],
  armar: R.armarRadio,
  inicial: R.inicialRadio,
  revisar: R.revisarRadio,
  pista: R.pistaRadio,
  respuesta: R.respuestaRadio,
  enunciado: R.enunciadoRadio,
  Area: AreaRadio,
}

// ── El ábaco japonés ────────────────────────────────────────────────────────
// Dueño, 14-11-2026: el mismo acabado que el camino. El ábaco pasó al molde:
// su valor es el soroban y el paso (multiplicar suma varias veces).
const ultimo = (r) => r.pasos[r.pasos.length - 1]
export const ABACO = {
  id: 'abaco',
  titulo: 'El ábaco japonés',
  Tutorial: ({ onListo }) => <TutorialAbaco onListo={onListo} hablar={hablar} />,
  ic: '🧮',
  saludo: (h) =>
    `¡Hola, ${h.apodo}! Este es un soroban. La cuenta de arriba vale 5 y las de abajo valen 1. Sólo cuentan las que tocan la viga del medio.`,
  nota: 'Seis retos por ronda. Al final ves cómo te fue.',
  modos: (g) =>
    A.modosDelGrado(g).map((k) => ({
      k,
      nombre: A.MODOS_ABACO[k].nombre,
      d: A.MODOS_ABACO[k].d,
      ic: A.MODOS_ABACO[k].ic,
    })),
  aprendizaje: (g, modo) => A.APRENDIZAJE_ABACO[Number(g)]?.[modo],
  armar: (g, nivel, modo) =>
    A.armarRonda(modo, g, nivel).map((r) => ({ ...r, varillas: A.varillasDe(g) })),
  inicial: (r) => ({ estado: A.ponerNumero(r.inicio, r.varillas), paso: 0 }),
  // «Limpiar» vuelve al comienzo del paso, no al del reto.
  limpiar: (r, v) => ({
    estado: A.ponerNumero(v.paso ? r.pasos[v.paso - 1] : r.inicio, r.varillas),
    paso: v.paso,
  }),
  revisar: (r, v) => {
    const actual = A.valorDe(v.estado)
    const meta = r.pasos[v.paso]
    if (actual === meta) {
      if (v.paso < r.pasos.length - 1)
        return {
          avanza: { ...v, paso: v.paso + 1 },
          msg: `¡Bien! Ya van ${v.paso + 1}. Suma otra vez ${r.sumando}.`,
        }
      return { ok: true, msg: `¡Muy bien! ${r.tipo === 'formar' ? 'Formaste el' : 'Es'} ${meta}.` }
    }
    return {
      ok: false,
      msg: `El ábaco muestra ${actual}. ${actual < meta ? 'Falta.' : 'Te pasaste.'} Mira varilla por varilla.`,
    }
  },
  pista: (r, v) => {
    const actual = A.valorDe(v.estado)
    const llevar = v.paso === 0 && actual === r.inicio ? A.pistaLlevar(r) : null
    return llevar ?? A.pista(r, actual, r.pasos[v.paso])
  },
  respuesta: (r) => ({ estado: A.ponerNumero(ultimo(r), r.varillas), paso: r.pasos.length - 1 }),
  explicar: (r) => `Así se ve el ${ultimo(r)}.`,
  enunciado: (r, _nivel, v) => ({
    titulo:
      r.tipo === 'multiplicar'
        ? `${r.texto}: suma ${r.sumando} (vez ${(v?.paso ?? 0) + 1} de ${r.veces})`
        : r.tipo === 'sumar'
          ? `${r.texto} = ?`
          : r.texto,
    sub:
      r.tipo === 'sumar'
        ? `El ${r.inicio} ya está puesto.`
        : r.tipo === 'multiplicar' && v?.paso > 0
          ? `Llevas ${r.pasos[v.paso - 1]}.`
          : 'Empieza por la izquierda.',
  }),
  ayuda: (r) => A.DEDOS[r.tipo],
  Area: ({ valor, setValor, nivel }) => (
    <Soroban
      estado={valor.estado}
      conDigitos={nivel === 'N'}
      explicar={nivel === 'N'}
      onMover={(k, cambio) =>
        setValor({
          ...valor,
          estado: valor.estado.map((x, j) => (j === k ? { ...x, ...cambio } : x)),
        })
      }
    />
  ),
}

// ══ Rincón de lectura (dueño, 18-11-2026: «mejora el camino de Lenguaje») ═══

// ── 🧩 Arma la palabra ──────────────────────────────────────────────────────
function AreaSilabas({ reto, valor, setValor, listo }) {
  useEffect(() => {
    if (reto.tipo === 'armar') hablar(reto.palabra.p)
  }, [reto])
  if (reto.tipo === 'leer')
    return (
      <div className="pt-area">
        <div className="pt-palabra-grande">{reto.palabra}</div>
        <div className="pt-dibujos" role="group" aria-label="Dibujos">
          {reto.opciones.map((o) => (
            <button
              key={o}
              type="button"
              className={`pt-dibujo-op ${valor === o ? 'elegida' : ''}`}
              aria-label={o}
              aria-pressed={valor === o}
              disabled={listo}
              onClick={() => setValor(o)}
            >
              {S.dibujoDe(o)}
            </button>
          ))}
        </div>
      </div>
    )
  const p = reto.palabra
  const puestas = valor ?? []
  return (
    <div className="pt-area">
      <div className="pt-silaba-dibujo" aria-hidden="true">
        {p.e}
      </div>
      <button type="button" className="pt-btn sec pt-oir" onClick={() => hablar(p.p)}>
        🔊 Escuchar
      </button>
      <div className="pt-huecos" aria-label="La palabra">
        {p.s.map((_, k) => (
          <span key={k} className={`pt-hueco ${puestas[k] != null ? 'lleno' : ''}`}>
            {puestas[k] != null ? reto.fichas[puestas[k]] : ''}
          </span>
        ))}
      </div>
      <div className="pt-fichas" role="group" aria-label="Sílabas">
        {reto.fichas.map((f, i) => (
          <button
            key={i}
            type="button"
            className="pt-ficha"
            disabled={listo || puestas.includes(i) || puestas.length >= p.s.length}
            onClick={() => {
              hablar(f)
              setValor([...puestas, i])
            }}
          >
            {f}
          </button>
        ))}
      </div>
    </div>
  )
}

export const SILABAS = {
  id: 'silabas',
  titulo: 'Arma la palabra',
  ic: '🧩',
  saludo: (h) =>
    `¡Hola, ${h.apodo}! Las palabras están hechas de sílabas, como un rompecabezas. Escucha y júntalas.`,
  modos: S.modosSilabas,
  aprendizaje: (g, modo) => S.APRENDIZAJE_SILABAS[Number(g)]?.[modo ?? 'armar'],
  armar: S.armarSilabas,
  inicial: S.inicialSilabas,
  revisar: S.revisarSilabas,
  pista: S.pistaSilabas,
  respuesta: S.respuestaSilabas,
  enunciado: S.enunciadoSilabas,
  Area: AreaSilabas,
}

// ── 🚂 El tren de la oración ────────────────────────────────────────────────
function AreaTren({ reto, valor, setValor, listo }) {
  const puestas = valor ?? []
  return (
    <div className="pt-area">
      <div className="pt-tren" aria-label={`El tren: ${TR.escribir(TR.formadas(reto, puestas))}`}>
        <span className="pt-loco" aria-hidden="true">
          🚂
        </span>
        {puestas.map((i, k) => (
          <button
            key={k}
            type="button"
            className={`pt-vagon ${k === 0 ? 'primero' : ''} ${reto.fichas[i] === '.' || reto.fichas[i] === ',' ? 'signo' : ''}`}
            disabled={listo || k !== puestas.length - 1}
            aria-label={`Sacar «${reto.fichas[i]}»`}
            onClick={() => setValor(puestas.slice(0, -1))}
          >
            {reto.fichas[i]}
          </button>
        ))}
        {!listo ? <span className="pt-vagon vacio" aria-hidden="true" /> : null}
      </div>
      <div className="pt-fichas" role="group" aria-label="Palabras">
        {reto.fichas.map((f, i) => (
          <button
            key={i}
            type="button"
            className={`pt-ficha ${f === '.' || f === ',' ? 'signo' : ''}`}
            disabled={listo || puestas.includes(i)}
            onClick={() => setValor([...puestas, i])}
          >
            {f}
          </button>
        ))}
      </div>
      <p className="pt-nota-chica">Toca el último vagón para sacarlo.</p>
    </div>
  )
}

export const TREN = {
  id: 'tren',
  titulo: 'El tren de la oración',
  ic: '🚂',
  saludo: (h) =>
    `¡Hola, ${h.apodo}! Cada palabra es un vagón. La locomotora lleva la palabra con mayúscula y el último vagón es el punto.`,
  modos: TR.modosTren,
  aprendizaje: (g) => TR.APRENDIZAJE_TREN[Number(g)],
  armar: TR.armarTren,
  inicial: TR.inicialTren,
  revisar: TR.revisarTren,
  pista: TR.pistaTren,
  respuesta: TR.respuestaTren,
  enunciado: TR.enunciadoTren,
  Area: AreaTren,
}

// ── 👂 Haz lo que te digo ───────────────────────────────────────────────────
function AreaOrdenes({ reto, valor, setValor, listo }) {
  useEffect(() => {
    hablar(reto.frase)
  }, [reto])
  const tocadas = valor ?? []
  return (
    <div className="pt-area">
      <button type="button" className="pt-btn sec pt-oir" onClick={() => hablar(reto.frase)}>
        🔊 Escuchar la orden
      </button>
      <div
        className="pt-repisa"
        style={{ gridTemplateColumns: `repeat(${O.COLS}, 1fr)` }}
        role="group"
        aria-label="La repisa"
      >
        {reto.celdas.map((c, i) => {
          const n = tocadas.indexOf(i)
          return c ? (
            <button
              key={i}
              type="button"
              className={`pt-cosa-repisa ${n >= 0 ? 'tocada' : ''}`}
              aria-label={c[1]}
              disabled={listo || n >= 0}
              onClick={() => setValor([...tocadas, i])}
            >
              {c[0]}
              {n >= 0 && reto.pasos.length > 1 ? <small>{n + 1}</small> : null}
            </button>
          ) : (
            <span key={i} className="pt-cosa-repisa vacia" aria-hidden="true" />
          )
        })}
      </div>
    </div>
  )
}

export const ORDENES = {
  id: 'ordenes',
  titulo: 'Haz lo que te digo',
  ic: '👂',
  saludo: (h) =>
    `¡Hola, ${h.apodo}! Voy a decirte qué tocar en la repisa. Escucha bien hasta el final antes de tocar.`,
  nota: 'Seis órdenes por ronda. Sube el volumen del celular.',
  modos: O.modosOrdenes,
  aprendizaje: (g) => O.APRENDIZAJE_ORDENES[Number(g)],
  armar: O.armarOrdenes,
  inicial: O.inicialOrdenes,
  revisar: O.revisarOrdenes,
  pista: O.pistaOrdenes,
  respuesta: O.respuestaOrdenes,
  enunciado: O.enunciadoOrdenes,
  Area: AreaOrdenes,
}

// ── ⏱️ El cronómetro lector ─────────────────────────────────────────────────
const claveLector = (hijo, grado) => `familia-lector:${hijo?.id ?? 'x'}:${grado}`
function vezPasada(hijo, grado) {
  try {
    return Number(localStorage.getItem(claveLector(hijo, grado))) || null
  } catch {
    return null
  }
}

function AreaLector({ reto, valor, setValor, listo, hijo, grado }) {
  const v = valor
  const [ahora, setAhora] = useState(0)
  // La vez pasada se lee una sola vez: al guardar la de hoy no debe cambiar.
  const [antes] = useState(() => vezPasada(hijo, grado))
  const voz = useEscucha()
  const oyendo = v.fase === 'leyendo' && v.escucha
  useEffect(() => {
    if (v.fase !== 'leyendo') return undefined
    const t = setInterval(() => setAhora(Date.now()), 500)
    return () => clearInterval(t)
  }, [v.fase])
  const m = v.fase === 'listo' ? L.medir(reto, v) : null
  useEffect(() => {
    if (!listo || !m) return
    try {
      localStorage.setItem(claveLector(hijo, grado), String(m.ppm))
    } catch {
      /* sin almacenamiento: no compara la próxima vez */
    }
  }, [listo]) // eslint-disable-line react-hooks/exhaustive-deps -- se guarda una vez, al terminar
  const seg = v.fase === 'leyendo' ? Math.max(0, Math.round((ahora - v.inicio) / 1000)) : v.segundos
  const marcar = (k) => {
    if (listo || v.fase === 'antes') return
    const trabas = v.trabas.includes(k) ? v.trabas.filter((x) => x !== k) : [...v.trabas, k]
    setValor({ ...v, trabas })
  }
  const empezar = (escucha) => {
    const t = Date.now()
    setAhora(t)
    if (escucha) voz.empezar()
    setValor({ ...v, fase: 'leyendo', inicio: t, escucha })
  }
  // Al terminar con el micrófono, las palabras que no oyó quedan marcadas y el
  // texto se queda a la vista para que el adulto las revise antes de las
  // preguntas: el celular propone, el adulto decide.
  const terminar = () => {
    const segundos = Math.max(1, Math.round((Date.now() - v.inicio) / 1000))
    if (!v.escucha) {
      setValor({ ...v, fase: 'listo', segundos })
      return
    }
    voz.parar()
    const propuestas = ES.trabasPropuestas(reto.palabras, voz.oido)
    const trabas = [...new Set([...v.trabas, ...propuestas])].sort((a, b) => a - b)
    setValor({ ...v, fase: 'listo', segundos, trabas, revisarVoz: true })
  }
  // Se oyó el final del texto: el reloj para solo.
  useEffect(() => {
    if (oyendo && voz.oido && ES.terminoDeLeer(reto.palabras, voz.oido)) terminar()
  }, [voz.oido]) // eslint-disable-line react-hooks/exhaustive-deps -- sólo cuando entiende algo nuevo
  const leidas = oyendo ? new Set(ES.palabrasLeidas(reto.palabras, voz.oido)) : null
  // Terminó de leer: el texto se tapa para las preguntas (dueño, 19-11-2026).
  const conPreguntas = v.fase === 'listo' && (reto.preguntas ?? []).length > 0
  const oculto = conPreguntas && !v.miro && !listo && !v.revisarVoz
  return (
    <div className="pt-area">
      {oculto ? (
        <div className="pt-tapado">
          <span>📕 El texto está tapado. ¿Qué recuerdas?</span>
          <button
            type="button"
            className="pt-btn sec"
            onClick={() => setValor({ ...v, miro: true })}
          >
            👀 Volver a mirar el texto
          </button>
          <small>Si lo miras, las preguntas cuentan «con ayuda».</small>
        </div>
      ) : (
        <div className={`pt-lectura ${v.fase === 'antes' ? 'tapada' : ''}`}>
          {reto.palabras.map((p, k) => (
            <button
              key={k}
              type="button"
              className={`pt-pal ${v.trabas.includes(k) ? 'traba' : leidas?.has(k) ? 'oida' : ''}`}
              disabled={listo || v.fase === 'antes'}
              onClick={() => marcar(k)}
            >
              {p}
            </button>
          ))}
        </div>
      )}
      {oyendo ? (
        <p className="pt-escucha" aria-live="polite">
          {voz.escuchando
            ? '🎤 Escuchando… lee en voz alta, con calma.'
            : voz.error === 'permiso'
              ? '🎤 El celular no tiene permiso para el micrófono. Mamá o papá: toque las palabras donde se trabó y luego «Terminó».'
              : '🎤 El micrófono se cortó. Sigan leyendo: mamá o papá toca las trabas y luego «Terminó».'}
        </p>
      ) : null}
      {v.revisarVoz && !listo ? (
        <div className="pt-escucha">
          <p>
            🎤 En rojo están las palabras que el celular no escuchó bien. Si alguna sí la leyó bien,
            tóquela para quitar la marca.
          </p>
          <button
            type="button"
            className="pt-btn"
            onClick={() => setValor({ ...v, revisarVoz: false })}
          >
            ✓ Ya revisé
          </button>
        </div>
      ) : null}
      <div className="pt-reloj">
        <span className="pt-seg" aria-live="off">
          ⏱️ {Math.floor(seg / 60)}:{String(seg % 60).padStart(2, '0')}
        </span>
        {v.fase === 'antes' ? (
          <div className="pt-empezar">
            <button type="button" className="pt-btn" onClick={() => empezar(false)}>
              ▶ Empezar
            </button>
            {voz.disponible ? (
              <button type="button" className="pt-btn sec" onClick={() => empezar(true)}>
                🎤 Empezar y que el celular escuche
              </button>
            ) : null}
          </div>
        ) : v.fase === 'leyendo' ? (
          <button type="button" className="pt-btn pt-parar" onClick={terminar}>
            ⏹ Terminó
          </button>
        ) : null}
      </div>
      {v.fase === 'antes' && voz.disponible ? (
        <small className="pt-escucha-nota">
          Con 🎤 el celular escucha, marca solo las palabras y para el reloj al final. Puede
          equivocarse: usted revisa al terminar. La voz la procesa el servicio de voz del celular y
          pdcfaster no la guarda.
        </small>
      ) : null}
      {m && !v.revisarVoz ? (
        <div className="pt-medida">
          <div>
            <b>{m.ppm}</b>
            <span>palabras por minuto</span>
          </div>
          <div>
            <b>
              {m.bien}/{m.total}
            </b>
            <span>bien leídas</span>
          </div>
          {antes && reto.k === 0 ? (
            <p>
              La vez pasada: {antes} por minuto.{' '}
              {m.ppm > antes ? `¡Mejoró ${m.ppm - antes}!` : 'Sigan practicando, sin apuro.'}
            </p>
          ) : null}
        </div>
      ) : null}
      {conPreguntas && !v.revisarVoz ? (
        <PreguntasLector reto={reto} v={v} setValor={setValor} listo={listo} grado={grado} />
      ) : null}
    </div>
  )
}

function decir(texto) {
  try {
    window.speechSynthesis.cancel()
    const u = new SpeechSynthesisUtterance(texto)
    u.lang = 'es-ES'
    u.rate = 0.9
    window.speechSynthesis.speak(u)
  } catch {
    // Sin voz en este celular: la mamá o el papá la lee.
  }
}

const ETIQUETA_PREGUNTA = { dice: 'Qué dice', porque: 'Por qué', trata: 'De qué trata' }

/** Las 3 preguntas, una tras otra: la siguiente aparece al acertar la anterior. */
function PreguntasLector({ reto, v, setValor, listo, grado }) {
  const qs = reto.preguntas
  const hechas = qs.filter((q, k) => v.respuestas?.[k] === q.ok).length
  const visibles = Math.min(qs.length, hechas + 1)
  return (
    <div className="pt-preguntas">
      <div className="pt-preguntas-cab">
        Preguntas sobre el texto · {hechas} de {qs.length}
      </div>
      {qs.slice(0, visibles).map((q, k) => {
        const elegida = v.respuestas?.[k]
        const bien = elegida === q.ok
        const fallo = (v.fallos?.[k] ?? 0) > 0
        return (
          <div key={k} className={`pt-pregunta ${bien ? 'bien' : ''}`}>
            <div className="pt-pregunta-txt">
              <small>
                {k + 1}. {ETIQUETA_PREGUNTA[q.tipo]}
              </small>
              <b>{q.p}</b>
              {/* En 1.° y 2.° todavía cuesta leer la pregunta: se puede escuchar. */}
              {Number(grado) <= 2 ? (
                <button
                  type="button"
                  className="pt-oir"
                  aria-label="Escuchar la pregunta"
                  onClick={() => decir(`${q.p} ${q.ops.join('. ')}`)}
                >
                  🔊
                </button>
              ) : null}
            </div>
            <div className="pt-opciones pt-largas">
              {q.ops.map((op) => (
                <button
                  key={op}
                  type="button"
                  className={`pt-op ${elegida === op ? (bien ? 'elegida' : 'mala') : ''}`}
                  disabled={listo || bien || (fallo && elegida === op)}
                  onClick={() => setValor(L.responderLector(reto, v, k, op))}
                >
                  {op}
                </button>
              ))}
            </div>
            {elegida && !bien ? (
              <div className="pt-pregunta-msg">
                Esa no. Piensa otra vez{v.miro ? '.' : ' o vuelve a mirar el texto.'}
              </div>
            ) : null}
          </div>
        )
      })}
    </div>
  )
}

export const LECTOR = {
  id: 'lector',
  titulo: 'El cronómetro lector',
  ic: '⏱️',
  saludo: (h) =>
    `¡Hola, ${h.apodo}! Hoy lees en voz alta para tu familia. No es una carrera: lee claro, respetando los puntos.`,
  nota: 'Dos textos por ronda. Es para jugar con mamá o papá al lado.',
  modos: L.modosLector,
  aprendizaje: (g) => L.APRENDIZAJE_LECTOR[Number(g)],
  armar: L.armarLector,
  inicial: L.inicialLector,
  // «Limpiar» borra las marcas, no el tiempo.
  limpiar: (r, v) => ({ ...v, trabas: [] }),
  revisar: L.revisarLector,
  pista: L.pistaLector,
  respuesta: L.respuestaLector,
  enunciado: L.enunciadoLector,
  ayuda: (r) =>
    r.k === 0
      ? 'Para la mamá o el papá: toque «Empezar» y que lea en voz alta. Si se traba en una palabra, tóquela.'
      : null,
  Area: AreaLector,
}

// ── 📖 Historietas de mi tierra ─────────────────────────────────────────────
/**
 * Lee en voz alta una lista de textos, uno tras otro, y avisa qué palabra va
 * diciendo (la luz amarilla). Sin `onboundary` (algunos celulares), avanza la
 * luz con un reloj aproximado.
 */
function leerEnVoz(textos, onPal, onFin) {
  if (!('speechSynthesis' in window)) return onFin?.()
  const sy = window.speechSynthesis
  sy.cancel()
  let p = 0
  const sig = () => {
    if (p >= textos.length) {
      onPal(null)
      return onFin?.()
    }
    const t = textos[p]
    const n = p++
    const ws = t.split(' ')
    const ini = []
    let c = 0
    for (const w of ws) {
      ini.push(c)
      c += w.length + 1
    }
    const u = new SpeechSynthesisUtterance(t)
    u.lang = 'es-ES'
    u.rate = 0.85
    let borde = false
    let reloj = null
    u.onboundary = (e) => {
      if (e.name && e.name !== 'word') return
      borde = true
      const j = ini.findLastIndex((x) => e.charIndex >= x)
      if (j >= 0) onPal([n, j])
    }
    u.onstart = () => {
      onPal([n, 0])
      let j = 0
      reloj = setInterval(() => {
        if (borde) return clearInterval(reloj)
        j = Math.min(j + 1, ws.length - 1)
        onPal([n, j])
      }, 420)
    }
    u.onend = () => {
      clearInterval(reloj)
      sig()
    }
    u.onerror = u.onend
    sy.speak(u)
  }
  sig()
}

function Palabras({ texto, n, luz, onPalabra }) {
  return texto.split(' ').map((w, j) => (
    <span key={j}>
      <span
        className={`hc-pal ${luz && luz[0] === n && luz[1] === j ? 'on' : ''}`}
        role="button"
        tabIndex={0}
        onClick={(e) => {
          e.stopPropagation()
          onPalabra(w)
        }}
        onKeyDown={(e) => {
          if (e.key === 'Enter' || e.key === ' ') {
            e.preventDefault()
            onPalabra(w)
          }
        }}
      >
        {w}
      </span>{' '}
    </span>
  ))
}

/** Una viñeta de la historieta: el narrador va en franjas aparte, nunca sobre el dibujo. */
export function Vineta({ h, v, luz, onPalabra }) {
  const narr = (abajo) =>
    v.el.map((e, n) =>
      e.t === 'n' && Boolean(e.abajo) === abajo ? (
        <div key={n} className={`hc-narr ${abajo ? 'abajo' : ''}`}>
          <Palabras texto={e.x} n={n} luz={luz} onPalabra={onPalabra} />
        </div>
      ) : null,
    )
  const estilo = v.zoom
    ? { transform: `scale(${v.zoom})`, transformOrigin: v.org }
    : { objectPosition: v.pos }
  return (
    <div className={`hc-vin ${v.tipo}`}>
      {narr(false)}
      <div className="hc-marco">
        <div className="hc-lienzo">
          <img src={HI.imagenVineta(h.id, v.img)} alt="" style={estilo} />
        </div>
        {v.el.map((e, n) =>
          e.t === 'o' ? (
            <div
              key={n}
              className={`hc-ono ${e.g ? 'g' : ''}`}
              style={{ left: `${e.p[0]}%`, top: `${e.p[1]}%` }}
            >
              {e.x}
            </div>
          ) : e.t === 'g' ? (
            <div
              key={n}
              className={`hc-glo ${e.c} ${e.grito ? 'grito' : ''}`}
              style={{
                left: `${e.p[0]}%`,
                top: `${e.p[1]}%`,
                ...(e.w ? { maxWidth: `${e.w}%` } : {}),
              }}
            >
              <Palabras texto={e.x} n={n} luz={luz} onPalabra={onPalabra} />
            </div>
          ) : null,
        )}
      </div>
      {narr(true)}
    </div>
  )
}

function AreaHistorieta({ reto, valor, setValor, listo, nivel }) {
  const [luz, setLuz] = useState(null)
  const [pensar, setPensar] = useState(false)
  const vivo = useRef(true)
  useEffect(() => {
    vivo.current = true
    return () => {
      vivo.current = false
      try {
        window.speechSynthesis?.cancel()
      } catch {
        /* sin voz */
      }
    }
  }, [])
  const decirPalabra = (w) => hablar(w.replace(/[¡!¿?.,;:«»…]/g, ''))
  const h = reto.h
  const v = reto.tipo === 'leer' ? (valor?.v ?? 0) : null
  const leer = (textos) => leerEnVoz(textos, (x) => vivo.current && setLuz(x), null)
  // 🌱: Kusi lee cada viñeta al abrirla; en las preguntas, la pregunta y las respuestas.
  useEffect(() => {
    if (nivel !== 'N' || pensar) return
    if (reto.tipo === 'leer') leer(HI.textosVineta(h.V[v]))
    else leer([reto.q, ...reto.opciones])
    // eslint-disable-next-line react-hooks/exhaustive-deps -- sólo al cambiar de viñeta
  }, [v, reto, nivel, pensar])

  if (reto.tipo === 'pregunta') {
    return (
      <div className="pt-area hc-preg">
        {nivel !== 'L' ? (
          <button
            type="button"
            className="pt-btn sec"
            onClick={() => leer([reto.q, ...reto.opciones])}
          >
            🔊 Escuchar la pregunta
          </button>
        ) : null}
        <Opciones opciones={reto.opciones} valor={valor} setValor={setValor} listo={listo} />
      </div>
    )
  }

  const ir = (k) => {
    try {
      window.speechSynthesis?.cancel()
    } catch {
      /* sin voz */
    }
    setLuz(null)
    // A la mitad se para a imaginar: no hay respuesta mala, sólo invita a pensar.
    if (k > v && v === HI.pausaDe(h) && !valor.pensado) return setPensar(true)
    setValor({ ...valor, v: k, visto: Math.max(valor.visto, k) })
  }
  const ultima = v === h.V.length - 1
  return (
    <div className="pt-area hc-lector">
      <div className="hc-prog" aria-hidden="true">
        {h.V.map((_, k) => (
          <i key={k} className={k <= valor.visto ? 'ya' : ''} />
        ))}
      </div>
      {pensar ? (
        <div className="hc-pensar">
          <b>🤔 ¿Qué crees que pasará ahora?</b>
          <p>Cuéntaselo a tu familia antes de seguir. Aquí no hay respuesta mala.</p>
          <button
            type="button"
            className="pt-btn"
            onClick={() => {
              setPensar(false)
              setValor({ ...valor, pensado: true, v: v + 1, visto: Math.max(valor.visto, v + 1) })
            }}
          >
            ¡Ya lo pensé! ▶
          </button>
        </div>
      ) : (
        <Vineta h={h} v={h.V[v]} luz={luz} onPalabra={decirPalabra} />
      )}
      <div className="hc-nav">
        <button
          type="button"
          className="pt-btn sec"
          disabled={v === 0 || pensar}
          onClick={() => ir(v - 1)}
          aria-label="Viñeta anterior"
        >
          ◀
        </button>
        {nivel === 'N' ? (
          <button
            type="button"
            className="pt-btn sec"
            onClick={() => leer(HI.textosVineta(h.V[v]))}
          >
            🔊 Otra vez
          </button>
        ) : nivel === 'P' ? (
          <button
            type="button"
            className="pt-btn sec"
            onClick={() => {
              if (!listo) setValor({ ...valor, ayuda: true })
              leer(HI.textosVineta(h.V[v]))
            }}
          >
            🔊 Ayúdame
          </button>
        ) : (
          <span className="hc-tip">Toca una palabra para oírla</span>
        )}
        <button
          type="button"
          className="pt-btn"
          disabled={ultima || pensar}
          onClick={() => ir(v + 1)}
          aria-label="Viñeta siguiente"
        >
          ▶
        </button>
      </div>
      <p className="hc-cuenta">
        Viñeta {v + 1} de {h.V.length}
        {nivel === 'P' && !listo ? ' · «Ayúdame» cuenta como ayuda' : ''}
        {ultima && !listo ? ' · ¡Terminaste! Toca «Revisar»' : ''}
      </p>
    </div>
  )
}

export const HISTORIETAS_JUEGO = {
  id: 'historietas',
  titulo: 'Historietas de mi tierra',
  ic: '📖',
  // La historieta ya lee en voz alta cada viñeta: en modo chiquito no se lee dos veces.
  hablaSolo: true,
  saludo: (h) =>
    `¡Hola, ${h.apodo}! Son cuentos y leyendas de Bolivia. Elige uno: primero lo leemos juntos y después te hago preguntas.`,
  nota: 'Una historieta y cuatro preguntas. Más historietas se abren pronto.',
  modos: HI.modosHistorietas,
  aprendizaje: (g) => HI.APRENDIZAJE_HISTORIETAS[Number(g)],
  armar: HI.armarHistorieta,
  inicial: HI.inicialHistorieta,
  revisar: HI.revisarHistorieta,
  pista: HI.pistaHistorieta,
  respuesta: HI.respuestaHistorieta,
  enunciado: HI.enunciadoHistorieta,
  Area: AreaHistorieta,
}

export const JUEGOS_PATIO = {
  abaco: ABACO,
  balanza: BALANZA,
  geoplano: GEOPLANO,
  fracciones: FRACCIONES,
  medidas: MEDIDAS,
  encuesta: ENCUESTA,
  termometro: TERMOMETRO,
  radio: RADIO,
  silabas: SILABAS,
  tren: TREN,
  ordenes: ORDENES,
  lector: LECTOR,
  historietas: HISTORIETAS_JUEGO,
}
