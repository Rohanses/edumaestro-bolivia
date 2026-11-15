/* eslint-disable react-refresh/only-export-components -- este archivo junta la
   configuración de cada juego del patio con la parte que se toca. */
import * as B from '../../../lib/juegosFamilia/patio/balanza.js'
import * as G from '../../../lib/juegosFamilia/patio/geoplano.js'
import * as F from '../../../lib/juegosFamilia/patio/fracciones.js'
import * as M from '../../../lib/juegosFamilia/patio/medidas.js'
import * as E from '../../../lib/juegosFamilia/patio/encuesta.js'
import * as T from '../../../lib/juegosFamilia/patio/termometro.js'
import * as R from '../../../lib/juegosFamilia/patio/radio.js'
import * as A from '../../../lib/juegosFamilia/abaco.js'
import { Soroban, TutorialAbaco } from '../Abaco.jsx'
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
function AreaBalanza({ reto, valor, setValor, listo }) {
  const derecha = reto.tipo === 'equilibrar' ? B.sumaPesas(valor ?? []) : reto.total
  const izquierda = reto.tipo === 'equilibrar' ? reto.peso : reto.total
  // Inclinación: hacia el lado que pesa más (sólo al equilibrar se mueve).
  const giro =
    reto.tipo === 'equilibrar' ? Math.max(-12, Math.min(12, (derecha - izquierda) * 1.5)) : 0
  const cosas = reto.tipo === 'equilibrar' || reto.tipo === 'cuanto' ? 1 : reto.k
  return (
    <div className="pt-area">
      <div
        className="pt-balanza"
        aria-label={`Balanza: izquierda ${izquierda} kg, derecha ${derecha} kg`}
      >
        <div className="pt-brazo" style={{ transform: `rotate(${giro}deg)` }}>
          <div className="pt-plato izq">
            <div className="pt-carga">
              {Array.from({ length: cosas }, (_, k) => (
                <span key={k} className="pt-cosa">
                  {reto.cosa.e}
                  <small>{reto.tipo === 'equilibrar' ? `${reto.peso} kg` : '?'}</small>
                </span>
              ))}
              {reto.pesa ? <span className="pt-pesa">{reto.pesa}</span> : null}
            </div>
          </div>
          <div className="pt-plato der">
            <div className="pt-carga">
              {reto.tipo === 'equilibrar' ? (
                (valor ?? []).map((p, k) => (
                  <button
                    key={k}
                    type="button"
                    className="pt-pesa"
                    aria-label={`Sacar la pesa de ${p} kg`}
                    disabled={listo}
                    onClick={() => setValor(valor.filter((_, j) => j !== k))}
                  >
                    {p}
                  </button>
                ))
              ) : (
                <span className="pt-pesa grande">{reto.total}</span>
              )}
            </div>
          </div>
        </div>
        <div className="pt-pie" aria-hidden="true" />
      </div>
      {reto.tipo === 'equilibrar' ? (
        <div className="pt-cajon">
          <span>Pesas:</span>
          {reto.pesas.map((p) => (
            <button
              key={p}
              type="button"
              className="pt-pesa"
              disabled={listo}
              aria-label={`Poner una pesa de ${p} kg`}
              onClick={() => setValor([...(valor ?? []), p])}
            >
              {p}
            </button>
          ))}
        </div>
      ) : (
        <Opciones
          opciones={reto.opciones}
          valor={valor}
          setValor={setValor}
          listo={listo}
          etiqueta={(o) => `${o} kg`}
        />
      )}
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
          titulo: `${r.cosa.e} ${r.cosa.n} pesa ${r.peso} kg`,
          sub: 'Pon pesas en el otro platillo hasta que quede derecha. Toca una pesa para sacarla.',
        }
      : r.tipo === 'cuanto'
        ? {
            titulo: `¿Cuánto pesa ${r.cosa.n}?`,
            sub: `La balanza está derecha: ${r.cosa.n} y una pesa de ${r.pesa} kg pesan lo mismo que ${r.total} kg.`,
          }
        : {
            titulo: `¿Cuánto pesa cada bolsa?`,
            sub: `${r.k} bolsas iguales de ${r.cosa.n}${r.pesa ? ` y una pesa de ${r.pesa} kg` : ''} pesan ${r.total} kg.`,
          },
  Area: AreaBalanza,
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
  // Tiene sumas y restas: se puede abrir el cuaderno de cuentas.
  cuentas: true,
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
  const nivel = (t) => ((t - T.MIN_T) / (T.MAX_T - T.MIN_T)) * 100
  return (
    <div className="pt-area pt-termo-area">
      <div className="pt-termo">
        <div className="pt-escala">
          {marcas.map((t) => (
            <span
              key={t}
              className={`${t === 0 ? 'cero' : ''} ${t === reto.frio || t === reto.calor ? 'ref' : ''}`}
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

export const JUEGOS_PATIO = {
  abaco: ABACO,
  balanza: BALANZA,
  geoplano: GEOPLANO,
  fracciones: FRACCIONES,
  medidas: MEDIDAS,
  encuesta: ENCUESTA,
  termometro: TERMOMETRO,
  radio: RADIO,
}
