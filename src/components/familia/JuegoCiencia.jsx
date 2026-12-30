import { useEffect, useRef, useState } from 'react'
import { FLECHAS, NOMBRE_MOLDE, correrCamino } from '../../lib/juegosFamilia/ciencias.js'
import { marcarMirame, vioMirame } from '../../lib/juegosFamilia/explicaDibujo.js'
import { ExplicaDibujo, Mirame } from './ExplicaDibujo.jsx'
import { leccionDe, marcarLeccion, vioLeccion } from '../../lib/juegosFamilia/practica.js'
import { ComoSeHace, Experimento, Leccion, Melodia, Sesion, TallerColor } from './Practica.jsx'
import { GUIAS_TECNICA, PALETAS } from './practicaDibujos.js'
import { armarJuego } from '../../lib/juegosFamilia/tablero.js'
import { Clasifica, Une } from './Tablero.jsx'

/** La voz del celular, para 1.° y 2.°. Sin voz, el texto sigue en pantalla. */
function decir(texto, lang = 'es-ES') {
  try {
    if (!('speechSynthesis' in window) || !texto) return
    window.speechSynthesis.cancel()
    const u = new SpeechSynthesisUtterance(String(texto))
    u.lang = lang
    u.rate = lang === 'es-ES' ? 0.85 : 0.75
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
export default function JuegoCiencia({ juego, chico, hijoId, volverTexto, onSalir, onTerminar }) {
  const [ronda, setRonda] = useState(() => armarJuego(juego))
  // «Aprende primero» (dueño, 30-12-2026): sin la cartilla del colegio el niño
  // no podía responder. La primera vez se enseña con las mismas tarjetas; después
  // queda el botón 📖 para repasar cuando quiera.
  const [leccion] = useState(() => leccionDe(juego))
  const [viendo, setViendo] = useState(() =>
    leccion && !(hijoId && vioLeccion(hijoId, juego.id)) ? 'primera' : null,
  )
  // «Mírame primero»: con la primera tarjeta de canastas, una vez por niño y juego.
  const [mirame, setMirame] = useState(() => {
    const d = ronda.pasos.find((p) => p.dibujo)?.dibujo
    return d && hijoId && !vioMirame(hijoId, juego.id) ? d : null
  })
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
    // Una mesa de manipular cuenta cuántas tarjetas salieron a la primera.
    if (typeof aLaPrimera === 'number') {
      setBien((b) => b + aLaPrimera)
      setI((x) => x + 1)
      return
    }
    if (aLaPrimera) setBien((b) => b + 1)
    // La tarjeta que costó vuelve al final de la ronda (una sola vez): así
    // termina acertándola. No suma a «a la primera».
    else if (paso.dibujo && !paso.vuelta)
      setRonda((r) => ({ ...r, pasos: [...r.pasos, { ...paso, vuelta: true }] }))
    if (paso.parte !== undefined) setHechas((h) => [...h, paso.parte])
    setI((x) => x + 1)
  }
  const otraVez = () => {
    setRonda(armarJuego(juego))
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
        {leccion && !viendo ? (
          <button type="button" className="pr-repasar" onClick={() => setViendo('repaso')}>
            📖 Aprender
          </button>
        ) : null}
      </div>

      {viendo ? (
        <Leccion
          leccion={leccion}
          chico={chico}
          repaso={viendo === 'repaso'}
          onListo={() => {
            if (hijoId) marcarLeccion(hijoId, juego.id)
            setViendo(null)
          }}
        />
      ) : null}
      {/* Al repasar, la mesa queda montada (escondida): no se pierde lo ya puesto. */}
      {viendo === 'primera' ? null : (
        <div hidden={viendo === 'repaso'}>
          {mirame ? (
            <Mirame
              d={mirame}
              onListo={() => {
                marcarMirame(hijoId, juego.id)
                setMirame(null)
              }}
            />
          ) : !fin ? (
            <>
              <p className="vl-consigna">{juego.consigna}</p>
              {ronda.reloj ? <Reloj key={vez} segundos={ronda.reloj} parado={fin} /> : null}
              {ronda.pasos.length > 1 ? (
                <div className="jc-avance" aria-label={`Paso ${i + 1} de ${ronda.pasos.length}`}>
                  {ronda.pasos.map((_, k) => (
                    <span key={k} className={k < i ? 'hecho' : k === i ? 'aqui' : ''} />
                  ))}
                </div>
              ) : null}
              {ronda.hoja ? <Hoja ronda={ronda} hechas={hechas} actual={paso.parte} /> : null}
              {paso.tipo === 'pinta' ? (
                <Pinta key={`${vez}-${i}`} paso={paso} onListo={siguiente} />
              ) : paso.tipo === 'color' ? (
                <TallerColor key={`${vez}-${i}`} paso={paso} onListo={siguiente} />
              ) : paso.tipo === 'sesion' ? (
                <Sesion
                  key={`${vez}-${i}`}
                  paso={paso}
                  juegoId={juego.id}
                  hijoId={hijoId}
                  primero={i === 0}
                  papa={ronda.papa}
                  onListo={siguiente}
                />
              ) : paso.tipo === 'melodia' ? (
                <Melodia key={`${vez}-${i}`} paso={paso} onListo={siguiente} />
              ) : paso.tipo === 'experimento' ? (
                <Experimento key={`${vez}-${i}`} paso={paso} onListo={siguiente} />
              ) : paso.tipo === 'ritmo' ? (
                <Ritmo key={`${vez}-${i}`} paso={paso} onListo={siguiente} />
              ) : paso.tipo === 'camino' ? (
                <Camino key={`${vez}-${i}`} paso={paso} onListo={siguiente} />
              ) : paso.tipo === 'reto' ? (
                <Reto
                  key={`${vez}-${i}`}
                  paso={paso}
                  sec={juego.sec || /-s\d+$/.test(juego.id)}
                  onListo={siguiente}
                />
              ) : paso.tipo === 'clasifica' ? (
                <Clasifica
                  key={`${vez}-${i}`}
                  paso={paso}
                  chico={chico}
                  onListo={siguiente}
                  onRepasar={leccion ? () => setViendo('repaso') : null}
                />
              ) : paso.tipo === 'une' ? (
                <Une
                  key={`${vez}-${i}`}
                  paso={paso}
                  chico={chico}
                  onListo={siguiente}
                  onRepasar={leccion ? () => setViendo('repaso') : null}
                />
              ) : paso.tipo === 'orden' ? (
                <Orden key={`${vez}-${i}`} paso={paso} chico={chico} onListo={siguiente} />
              ) : (
                <Elegir
                  key={`${vez}-${i}`}
                  paso={paso}
                  chico={chico}
                  onListo={siguiente}
                  onRepasar={leccion ? () => setViendo('repaso') : null}
                />
              )}
            </>
          ) : (
            <div className="vl-fin">
              <div className="vl-fin-emoji" aria-hidden="true">
                🎉
              </div>
              <h2>¡Lo lograste!</h2>
              <p>
                {bien} de {ronda.total ?? ronda.pasos.length} a la primera. Este juego ya cuenta
                para la medalla del tema.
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
        </div>
      )}
    </section>
  )
}

// ── simulacro: un reloj que baja; al llegar a cero sólo avisa ───────────────
const mmss = (t) => `${Math.floor(t / 60)}:${String(t % 60).padStart(2, '0')}`
/** Se vuelve a montar con cada ronda (key), así empieza siempre de cero. */
function Reloj({ segundos, parado }) {
  const [queda, setQueda] = useState(segundos)
  useEffect(() => {
    if (parado) return undefined
    const t = setInterval(() => setQueda((q) => Math.max(0, q - 1)), 1000)
    return () => clearInterval(t)
  }, [parado])
  return (
    <p className={`jc-reloj ${queda === 0 ? 'fin' : ''}`} role="timer">
      ⏱️ {queda === 0 ? '¡Se acabó el tiempo! Termina igual.' : mmss(queda)}
    </p>
  )
}

// ── gráfica: el plano cartesiano (o la recta numérica, para los intervalos) ──
const LADO = 240
const R = 6 // de −6 a 6
const px = (x) => ((x + R) / (2 * R)) * LADO
const py = (y) => LADO - ((y + R) / (2 * R)) * LADO
const curva = (f, desde = -R, hasta = R) => {
  const pts = []
  for (let k = 0; k <= 120; k++) {
    const x = desde + ((hasta - desde) * k) / 120
    const y = f(x)
    if (Number.isFinite(y) && Math.abs(y) < R * 3)
      pts.push(`${px(x).toFixed(1)},${py(y).toFixed(1)}`)
  }
  return pts.join(' ')
}
const COLOR = ['#e0892b', '#2f7d55', '#7c4dcc', '#d6336c']

function Plano({ figuras }) {
  const soloRecta = figuras.every((f) => f.f === 'intervalo')
  if (soloRecta) return <RectaNumerica intervalo={figuras[0]} />
  const marcas = []
  for (let k = -R + 1; k < R; k++) marcas.push(k)
  return (
    <svg
      className="jc-plano"
      viewBox={`0 0 ${LADO} ${LADO}`}
      role="img"
      aria-label="Plano cartesiano"
    >
      {marcas.map((k) => (
        <g key={k} className="cuad">
          <line x1={px(k)} y1={0} x2={px(k)} y2={LADO} />
          <line x1={0} y1={py(k)} x2={LADO} y2={py(k)} />
        </g>
      ))}
      <line className="eje" x1={0} y1={py(0)} x2={LADO} y2={py(0)} />
      <line className="eje" x1={px(0)} y1={0} x2={px(0)} y2={LADO} />
      {[-4, -2, 2, 4].map((k) => (
        <g key={`n${k}`} className="num">
          <text x={px(k)} y={py(0) + 12} textAnchor="middle">
            {k < 0 ? `−${-k}` : k}
          </text>
          <text x={px(0) - 4} y={py(k) + 4} textAnchor="end">
            {k < 0 ? `−${-k}` : k}
          </text>
        </g>
      ))}
      {figuras.map((g, k) => {
        const c = COLOR[k % COLOR.length]
        const [a, b, cc, d] = g.n
        if (g.f === 'punto')
          return (
            <g key={k}>
              <circle cx={px(a)} cy={py(b)} r={5} fill={c} />
              {g.etiqueta ? (
                <text className="etq" x={px(a) + 7} y={py(b) - 7} fill={c}>
                  {g.etiqueta}
                </text>
              ) : null}
            </g>
          )
        if (g.f === 'recta') return <polyline key={k} points={curva((x) => a * x + b)} stroke={c} />
        if (g.f === 'vertical')
          return (
            <line key={k} x1={px(a)} y1={0} x2={px(a)} y2={LADO} stroke={c} className="trazo" />
          )
        if (g.f === 'parabola')
          return <polyline key={k} points={curva((x) => a * (x - b) ** 2 + cc)} stroke={c} />
        if (g.f === 'circunferencia')
          return (
            <ellipse
              key={k}
              cx={px(a)}
              cy={py(b)}
              rx={(cc / (2 * R)) * LADO}
              ry={(cc / (2 * R)) * LADO}
              stroke={c}
              className="trazo"
            />
          )
        if (g.f === 'elipse')
          return (
            <ellipse
              key={k}
              cx={px(a)}
              cy={py(b)}
              rx={(cc / (2 * R)) * LADO}
              ry={(d / (2 * R)) * LADO}
              stroke={c}
              className="trazo"
            />
          )
        if (g.f === 'hiperbola') {
          // x = h ± a·cosh(t), y = k + b·sinh(t)
          const rama = (s) => {
            const pts = []
            for (let t = -2.5; t <= 2.5; t += 0.05) {
              const x = a + s * cc * Math.cosh(t)
              const y = b + d * Math.sinh(t)
              if (Math.abs(x) <= R * 1.2 && Math.abs(y) <= R * 1.2)
                pts.push(`${px(x).toFixed(1)},${py(y).toFixed(1)}`)
            }
            return pts.join(' ')
          }
          return (
            <g key={k}>
              <polyline points={rama(1)} stroke={c} />
              <polyline points={rama(-1)} stroke={c} />
            </g>
          )
        }
        if (g.f === 'flecha')
          return (
            <g key={k}>
              <line
                x1={px(a)}
                y1={py(b)}
                x2={px(cc)}
                y2={py(d)}
                stroke={c}
                className="trazo"
                markerEnd="url(#jc-punta)"
              />
            </g>
          )
        return null
      })}
      <defs>
        <marker
          id="jc-punta"
          viewBox="0 0 10 10"
          refX="9"
          refY="5"
          markerWidth="7"
          markerHeight="7"
          orient="auto"
        >
          <path d="M0,0 L10,5 L0,10 z" fill={COLOR[0]} />
        </marker>
      </defs>
    </svg>
  )
}

function RectaNumerica({ intervalo }) {
  const [a, b] = intervalo.n
  const [ca, cb] = intervalo.cierre
  const marcas = []
  for (let k = -R; k <= R; k++) marcas.push(k)
  const y = 40
  return (
    <svg
      className="jc-plano jc-recta"
      // Margen a los lados: el −6 y el 6 caían justo en el borde y se cortaban
      // (dueño, 21-12-2026).
      viewBox={`-16 0 ${LADO + 32} 70`}
      role="img"
      aria-label="Recta numérica"
    >
      <line className="eje" x1={-10} y1={y} x2={LADO + 10} y2={y} />
      {marcas.map((k) => (
        <g key={k} className="num">
          <line x1={px(k)} y1={y - 4} x2={px(k)} y2={y + 4} className="eje" />
          <text x={px(k)} y={y + 18} textAnchor="middle">
            {k < 0 ? `−${-k}` : k}
          </text>
        </g>
      ))}
      <line x1={px(a)} y1={y} x2={px(b)} y2={y} stroke={COLOR[0]} strokeWidth={6} />
      <circle
        cx={px(a)}
        cy={y}
        r={6}
        fill={ca === 'c' ? COLOR[0] : '#fff'}
        stroke={COLOR[0]}
        strokeWidth={3}
      />
      <circle
        cx={px(b)}
        cy={y}
        r={6}
        fill={cb === 'c' ? COLOR[0] : '#fff'}
        stroke={COLOR[0]}
        strokeWidth={3}
      />
    </svg>
  )
}

// ── sudoku 4 × 4 ─────────────────────────────────────────────────────────────
function Cuadro({ filas }) {
  return (
    <table className="jc-sudoku" aria-label="Sudoku">
      <tbody>
        {filas.map((f, r) => (
          <tr key={r}>
            {f.map((ch, c) => (
              <td key={c} className={ch === '⭐' ? 'aqui' : ch === '.' ? 'vacia' : ''}>
                {ch === '.' ? '' : ch}
              </td>
            ))}
          </tr>
        ))}
      </tbody>
    </table>
  )
}

/** Un emoji, o una imagen del banco si viene su ruta (los planetas en 3D). */
function Dib({ e }) {
  return typeof e === 'string' && e.startsWith('/') ? (
    <img className="jc-img" src={e} alt="" width="64" height="64" />
  ) : (
    e
  )
}

// ── arma el dibujo: cada parte con su dibujo; el nombre aparece al acertarlo ──
function Hoja({ ronda, hechas, actual }) {
  return (
    <div className="jc-dibujo" aria-label={ronda.titulo}>
      {ronda.titulo ? <h3 className="vl-titulo">{ronda.titulo}</h3> : null}
      <ul>
        {ronda.hoja.map((h, k) => (
          <li key={k} className={hechas.includes(k) ? 'puesta' : k === actual ? 'aqui' : ''}>
            <span aria-hidden="true">
              <Dib e={h.emoji} />
            </span>
            <b>{hechas.includes(k) ? h.nombre : '?'}</b>
          </li>
        ))}
      </ul>
    </div>
  )
}

// ── elegir una: canastas, mapa, parejas, ¿qué harías?, arma el dibujo ────────
function Elegir({ paso, chico, onListo, onRepasar }) {
  const [malas, setMalas] = useState([])
  const [ok, setOk] = useState(false)
  useEffect(() => {
    if (paso.oir) decir(paso.oir, paso.lang)
    else if (chico) decir(paso.tarjeta ? `${paso.tarjeta}. ${paso.pregunta}` : paso.pregunta)
  }, [chico, paso])
  const tocar = (op) => {
    if (ok || malas.includes(op)) return
    if (op !== paso.correcta) return setMalas((m) => [...m, op])
    setOk(true)
    if (chico) decir('¡Muy bien!')
  }
  return (
    <div className="vl-completar jc-elegir">
      {paso.oir ? (
        <button type="button" className="jc-oir" onClick={() => decir(paso.oir, paso.lang)}>
          <span aria-hidden="true">🔊</span> {ok ? `«${paso.oir}»` : 'Escuchar otra vez'}
        </button>
      ) : null}
      {paso.ecuacion ? <p className="jc-ecuacion">{paso.ecuacion}</p> : null}
      {paso.grafica ? <Plano figuras={paso.grafica} /> : null}
      {paso.cuadro ? <Cuadro filas={paso.cuadro} /> : null}
      {paso.oir ? null : paso.tarjeta ? (
        <div className="jc-tarjeta">
          {paso.emoji ? (
            <span className="jc-emoji" aria-hidden="true">
              <Dib e={paso.emoji} />
            </span>
          ) : null}
          <span>{paso.tarjeta}</span>
        </div>
      ) : paso.emoji ? (
        <div className="jc-emoji grande" aria-hidden="true">
          <Dib e={paso.emoji} />
        </div>
      ) : null}
      <p className="vl-dato">{paso.pregunta}</p>
      <div className={`vl-partes ${paso.ops.every(esDibujo) ? 'jc-dibujos' : ''}`}>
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
      {malas.length && !ok ? (
        paso.dibujo ? (
          <ExplicaDibujo
            d={{ ...paso.dibujo, elegido: malas.at(-1) }}
            texto="Mira por qué ahí no va. Prueba otra."
          />
        ) : (
          <p className="vl-pista">
            {paso.pista ?? 'Todavía no. Prueba otra.'}{' '}
            {onRepasar ? (
              <button type="button" className="pr-repasar en-pista" onClick={onRepasar}>
                📖 Repasa la lección
              </button>
            ) : null}
          </p>
        )
      ) : null}
      {malas.length && ok && paso.dibujo ? (
        <ExplicaDibujo
          d={paso.dibujo}
          ok
          texto="¡Eso es! Mira la tabla. Esta tarjeta vuelve al final."
        />
      ) : null}
      {ok ? (
        <button type="button" className="jugar" onClick={() => onListo(malas.length === 0)}>
          ¡Muy bien! Siguiente ›
        </button>
      ) : null}
    </div>
  )
}

const esDibujo = (op) => /^[\p{Extended_Pictographic}\p{EMod}\uFE0F\u200D\d\s]{1,8}$/u.test(op)

// ── reto en casa: se hace fuera de la pantalla y el adulto lo marca ─────────
function Reto({ paso, sec, onListo }) {
  return (
    <div className="vl-ordenar jc-reto">
      <ol className="vl-hoja">
        {paso.pasos.map((t, k) => (
          <li key={k} className="puesta">
            <small>Paso {k + 1}</small>
            <span>{t}</span>
          </li>
        ))}
      </ol>
      {paso.papa ? (
        <p className="vl-pista">
          {/* En Secundaria el reto lo hace el estudiante: la nota es para él. */}
          <b>{sec ? 'Ojo:' : 'Para la mamá o el papá:'}</b> {paso.papa}
        </p>
      ) : null}
      <button type="button" className="jugar" onClick={() => onListo(true)}>
        ¡Lo hicimos! ✓
      </button>
    </div>
  )
}

// ── pinta: dibujar con el dedo sobre una guía (nada se guarda ni se sube) ────
const GUIAS = {
  linea: 'M20 100 L280 100',
  zigzag: 'M20 140 L70 60 L120 140 L170 60 L220 140 L270 60',
  onda: 'M20 100 C60 40 100 40 140 100 S220 160 260 100',
  espiral:
    'M150 100 m0 0 a10 10 0 1 1 20 0 a20 20 0 1 1 -40 0 a30 30 0 1 1 60 0 a40 40 0 1 1 -80 0 a50 50 0 1 1 100 0',
}
const COLORES = ['#e53935', '#fdd835', '#1e88e5', '#43a047', '#8e24aa', '#fb8c00', '#3e2723']

/**
 * El dibujo para pintar, como hoja de colorear: sólo el contorno, en tinta
 * oscura. Dueño, 21-12-2026: «marcar mejor el contorno de la flor»; antes el
 * emoji salía entero y desteñido y no se veía dónde pintar. Se dibuja el emoji
 * (o la letra) en un lienzo aparte y se quedan sus bordes (Sobel sobre luz y
 * transparencia): sirve para cualquier emoji sin dibujar cada uno a mano.
 */
// Hojas de colorear dibujadas a mano para los más usados (dueño, 21-12-2026:
// «marcar mejor el contorno de la flor»). Los demás emojis salen por contorno.
const DIBUJOS = {
  '🌸': '<ellipse cx="150" cy="45" rx="18" ry="23" transform="rotate(0 150 82)"/><ellipse cx="150" cy="45" rx="18" ry="23" transform="rotate(72 150 82)"/><ellipse cx="150" cy="45" rx="18" ry="23" transform="rotate(144 150 82)"/><ellipse cx="150" cy="45" rx="18" ry="23" transform="rotate(216 150 82)"/><ellipse cx="150" cy="45" rx="18" ry="23" transform="rotate(288 150 82)"/><circle class="tapa" cx="150" cy="82" r="17"/><path d="M150 112 C146 140 154 165 150 194"/><path d="M150 160 C130 140 106 142 98 152 C112 168 136 168 150 160 Z"/><path d="M151 176 C170 158 194 160 202 170 C188 186 164 186 151 176 Z"/>',
  '☀️': '<circle cx="150" cy="100" r="40"/><line x1="150" y1="40" x2="150" y2="18" transform="rotate(0 150 100)"/><line x1="150" y1="40" x2="150" y2="18" transform="rotate(30 150 100)"/><line x1="150" y1="40" x2="150" y2="18" transform="rotate(60 150 100)"/><line x1="150" y1="40" x2="150" y2="18" transform="rotate(90 150 100)"/><line x1="150" y1="40" x2="150" y2="18" transform="rotate(120 150 100)"/><line x1="150" y1="40" x2="150" y2="18" transform="rotate(150 150 100)"/><line x1="150" y1="40" x2="150" y2="18" transform="rotate(180 150 100)"/><line x1="150" y1="40" x2="150" y2="18" transform="rotate(210 150 100)"/><line x1="150" y1="40" x2="150" y2="18" transform="rotate(240 150 100)"/><line x1="150" y1="40" x2="150" y2="18" transform="rotate(270 150 100)"/><line x1="150" y1="40" x2="150" y2="18" transform="rotate(300 150 100)"/><line x1="150" y1="40" x2="150" y2="18" transform="rotate(330 150 100)"/><circle cx="137" cy="92" r="4"/><circle cx="163" cy="92" r="4"/><path d="M134 110 Q150 124 166 110"/>',
  '❤️': '<path d="M150 182 C95 140 70 112 72 80 C74 50 112 38 150 74 C188 38 226 50 228 80 C230 112 205 140 150 182 Z"/>',
  '🍃': '<path d="M70 160 C80 80 150 40 236 36 C228 120 170 168 70 160 Z"/><path d="M70 160 C120 120 170 80 236 36"/><path d="M118 126 L112 96 M150 102 L148 70 M182 78 L186 56 M128 118 L160 126 M160 94 L192 100"/>',
  '🦋': '<path d="M146 70 C120 30 70 28 62 56 C56 84 96 100 146 100 Z"/><path d="M154 70 C180 30 230 28 238 56 C244 84 204 100 154 100 Z"/><path d="M146 104 C110 104 84 124 92 150 C102 172 134 156 146 124 Z"/><path d="M154 104 C190 104 216 124 208 150 C198 172 166 156 154 124 Z"/><ellipse cx="150" cy="104" rx="7" ry="44"/><path d="M147 62 C140 44 132 36 124 34 M153 62 C160 44 168 36 176 34"/><circle cx="100" cy="62" r="10"/><circle cx="200" cy="62" r="10"/>',
  '🍎': '<path d="M150 66 C120 46 76 58 78 104 C80 150 112 186 150 172 C188 186 220 150 222 104 C224 58 180 46 150 66 Z"/><path d="M150 66 C150 50 154 38 160 28"/><path d="M156 46 C170 26 196 28 204 34 C192 50 170 54 156 46 Z"/>',
}

function ContornoGuia({ guia }) {
  const ref = useRef(null)
  const suave = useRef(null)
  useEffect(() => {
    const c = ref.current
    const ctx = c?.getContext?.('2d')
    if (!ctx) return
    const W = c.width,
      H = c.height
    // Se dibuja chico, se recorta a lo que ocupa y se agranda hasta llenar el
    // lienzo: los emojis de color no crecen con la letra en todos los teléfonos.
    const chico = document.createElement('canvas')
    chico.width = chico.height = 240
    const k = chico.getContext('2d')
    if (!k) return
    const letra = /^[\p{L}\p{N}]+$/u.test(guia)
    k.font = `900 160px system-ui, "Noto Color Emoji", sans-serif`
    k.textAlign = 'center'
    k.textBaseline = 'middle'
    k.fillStyle = '#000'
    k.fillText(guia, 120, 130)
    const a0 = k.getImageData(0, 0, 240, 240).data
    let x0 = 240,
      y0 = 240,
      x1 = -1,
      y1 = -1
    for (let y = 0; y < 240; y++)
      for (let x = 0; x < 240; x++)
        if (a0[(y * 240 + x) * 4 + 3] > 20) {
          x0 = Math.min(x0, x)
          x1 = Math.max(x1, x)
          y0 = Math.min(y0, y)
          y1 = Math.max(y1, y)
        }
    if (x1 < x0) return
    const tmp = document.createElement('canvas')
    tmp.width = W
    tmp.height = H
    const t = tmp.getContext('2d')
    if (!t) return
    const e = Math.min((H * 0.82) / (y1 - y0 + 1), (W * 0.82) / (x1 - x0 + 1))
    const dw = (x1 - x0 + 1) * e,
      dh = (y1 - y0 + 1) * e
    t.imageSmoothingQuality = 'high'
    t.drawImage(chico, x0, y0, x1 - x0 + 1, y1 - y0 + 1, (W - dw) / 2, (H - dh) / 2, dw, dh)
    const src = t.getImageData(0, 0, W, H).data
    // Valor de cada píxel: luz mezclada con el fondo blanco (lo transparente es blanco).
    const v = new Float32Array(W * H)
    for (let i = 0; i < W * H; i++) {
      const a = src[i * 4 + 3] / 255
      const l = (0.3 * src[i * 4] + 0.59 * src[i * 4 + 1] + 0.11 * src[i * 4 + 2]) / 255
      v[i] = 1 - a + a * l
    }
    // Borde: donde cambia mucho la luz. Después se engruesa 2 px para que se
    // vea como el trazo de un cuaderno de colorear y no como un hilo.
    const borde = new Uint8Array(W * H)
    let hay = 0
    for (let y = 1; y < H - 1; y++)
      for (let x = 1; x < W - 1; x++) {
        const i = y * W + x
        const gx =
          v[i - W + 1] + 2 * v[i + 1] + v[i + W + 1] - v[i - W - 1] - 2 * v[i - 1] - v[i + W - 1]
        const gy =
          v[i + W - 1] + 2 * v[i + W] + v[i + W + 1] - v[i - W - 1] - 2 * v[i - W] - v[i - W + 1]
        if (Math.hypot(gx, gy) > (letra ? 0.6 : 0.45)) {
          borde[i] = 1
          hay += 1
        }
      }
    const out = ctx.createImageData(W, H)
    const R = 2
    for (let y = R; y < H - R; y++)
      for (let x = R; x < W - R; x++) {
        if (!borde[y * W + x]) continue
        for (let dy = -R; dy <= R; dy++)
          for (let dx = -R; dx <= R; dx++) {
            if (dx * dx + dy * dy > R * R + 1) continue
            const j = ((y + dy) * W + x + dx) * 4
            out.data[j] = 45
            out.data[j + 1] = 36
            out.data[j + 2] = 30
            out.data[j + 3] = 255
          }
      }
    ctx.putImageData(out, 0, 0)
    // Con contorno, el dibujo suave de respaldo sobra.
    if (suave.current) suave.current.hidden = hay > 50
  }, [guia])
  return (
    <>
      {/* Si el lienzo no puede dibujar (navegador viejo), queda el dibujo suave. */}
      <span ref={suave} className="jc-guia" aria-hidden="true">
        {guia}
      </span>
      <canvas ref={ref} className="jc-contorno" width={600} height={400} aria-hidden="true" />
    </>
  )
}

function Pinta({ paso, onListo }) {
  // Técnicas de dibujo: primero el ejemplo hecho y los pasos, después la práctica.
  const [mirando, setMirando] = useState(Boolean(paso.como?.length))
  if (mirando) return <ComoSeHace paso={paso} onListo={() => setMirando(false)} />
  return (
    <Lienzo
      paso={paso}
      onListo={onListo}
      onVerComo={paso.como?.length ? () => setMirando(true) : null}
    />
  )
}

const GROSOR = { fino: 4, medio: 10, grueso: 18 }

function Lienzo({ paso, onListo, onVerComo }) {
  const lienzo = useRef(null)
  const paleta = PALETAS[paso.paleta] ?? COLORES
  const [color, setColor] = useState(paleta[paso.paleta === 'grises' ? 3 : 0])
  const [grosor, setGrosor] = useState(paso.como ? 'fino' : 'medio')
  const [trazos, setTrazos] = useState(0)
  const ultimo = useRef(null)
  const punto = (e) => {
    const r = lienzo.current.getBoundingClientRect()
    return [
      ((e.clientX - r.left) / r.width) * lienzo.current.width,
      ((e.clientY - r.top) / r.height) * lienzo.current.height,
    ]
  }
  const pintar = (e) => {
    if (!ultimo.current) return
    const ctx = lienzo.current?.getContext?.('2d')
    if (!ctx) return
    const p = punto(e)
    ctx.strokeStyle = color
    ctx.lineWidth = GROSOR[grosor]
    ctx.lineCap = 'round'
    ctx.beginPath()
    ctx.moveTo(...ultimo.current)
    ctx.lineTo(...p)
    ctx.stroke()
    ultimo.current = p
  }
  const borrar = () => {
    const ctx = lienzo.current?.getContext?.('2d')
    ctx?.clearRect(0, 0, lienzo.current.width, lienzo.current.height)
    setTrazos(0)
  }
  // Un toque sin arrastrar deja un punto (el puntillismo se hace así).
  const puntito = (p) => {
    const ctx = lienzo.current?.getContext?.('2d')
    if (!ctx) return
    ctx.fillStyle = color
    ctx.beginPath()
    ctx.arc(p[0], p[1], GROSOR[grosor] / 2, 0, Math.PI * 2)
    ctx.fill()
  }
  const svg = GUIAS[paso.guia] ?? GUIAS_TECNICA[paso.guia]
  return (
    <div className="vl-ordenar jc-pinta">
      <h3 className="vl-titulo">{paso.titulo}</h3>
      <div className="jc-lienzo">
        {svg ? (
          <svg viewBox="0 0 300 200" aria-hidden="true">
            <path d={svg} />
          </svg>
        ) : DIBUJOS[paso.guia] ? (
          <svg
            className="jc-colorear"
            viewBox="0 0 300 200"
            aria-hidden="true"
            dangerouslySetInnerHTML={{ __html: DIBUJOS[paso.guia] }}
          />
        ) : (
          <ContornoGuia guia={paso.guia} />
        )}
        <canvas
          ref={lienzo}
          width={600}
          height={400}
          aria-label="Lienzo para pintar"
          onPointerDown={(e) => {
            ultimo.current = punto(e)
            puntito(ultimo.current)
            setTrazos((t) => t + 1)
          }}
          onPointerMove={pintar}
          onPointerUp={() => (ultimo.current = null)}
          onPointerLeave={() => (ultimo.current = null)}
        />
      </div>
      <div className="jc-colores" role="radiogroup" aria-label="Colores">
        {paleta.map((c) => (
          <button
            key={c}
            type="button"
            role="radio"
            aria-checked={color === c}
            aria-label={`Color ${c}`}
            className={color === c ? 'sel' : ''}
            style={{ background: c }}
            onClick={() => setColor(c)}
          />
        ))}
      </div>
      {paso.como ? (
        <div className="pr-grosor" role="radiogroup" aria-label="Grosor del trazo">
          {Object.entries(GROSOR).map(([g, w]) => (
            <button
              key={g}
              type="button"
              role="radio"
              aria-checked={grosor === g}
              className={grosor === g ? 'sel' : ''}
              onClick={() => setGrosor(g)}
            >
              <span style={{ width: w, height: w }} /> {g}
            </button>
          ))}
        </div>
      ) : null}
      <div className="botones">
        {onVerComo ? (
          <button type="button" className="sec" onClick={onVerComo}>
            👀 Ver cómo
          </button>
        ) : null}
        <button type="button" className="sec" onClick={borrar}>
          🧽 Borrar
        </button>
        <button type="button" className="jugar" onClick={() => onListo(true)}>
          {trazos ? '¡Terminé! ›' : 'Siguiente ›'}
        </button>
      </div>
    </div>
  )
}

// ── ritmo: repetir palmadas y silencios ─────────────────────────────────────
function tocarRitmo(patron) {
  try {
    const AC = window.AudioContext || window.webkitAudioContext
    if (!AC) return
    const ctx = new AC()
    patron.forEach((x, k) => {
      if (x !== 'x') return
      const t = ctx.currentTime + k * 0.5
      const o = ctx.createOscillator()
      const g = ctx.createGain()
      o.frequency.value = 520
      g.gain.setValueAtTime(0.6, t)
      g.gain.exponentialRampToValueAtTime(0.001, t + 0.18)
      o.connect(g).connect(ctx.destination)
      o.start(t)
      o.stop(t + 0.2)
    })
  } catch {
    // sin sonido: el ritmo igual se ve
  }
}
const FIG = { x: '👏', '.': '🤫' }

function Ritmo({ paso, onListo }) {
  const [hecho, setHecho] = useState([])
  const [errores, setErrores] = useState(0)
  const [mal, setMal] = useState(false)
  const listo = hecho.length >= paso.patron.length
  const tocar = (x) => {
    if (listo) return
    if (x !== paso.patron[hecho.length]) {
      setMal(true)
      setErrores((e) => e + 1)
      setHecho([])
      return
    }
    setMal(false)
    setHecho((h) => [...h, x])
  }
  return (
    <div className="vl-ordenar jc-ritmo">
      <h3 className="vl-titulo">{paso.titulo}</h3>
      <div className="jc-patron" aria-label="El ritmo">
        {paso.patron.map((x, k) => (
          <span key={k} className={k < hecho.length ? 'puesta' : ''}>
            {FIG[x]}
          </span>
        ))}
      </div>
      <button type="button" className="sec" onClick={() => tocarRitmo(paso.patron)}>
        🔊 Escuchar el ritmo
      </button>
      {!listo ? (
        <>
          <p className="vl-ayuda">Repítelo: palmada o silencio, en orden.</p>
          <div className="vl-partes jc-dibujos">
            <button type="button" className="vl-parte" onClick={() => tocar('x')}>
              👏
            </button>
            <button type="button" className="vl-parte" onClick={() => tocar('.')}>
              🤫
            </button>
          </div>
          {mal ? <p className="vl-pista">¡Uy! Empecemos otra vez desde el principio.</p> : null}
        </>
      ) : (
        <button type="button" className="jugar" onClick={() => onListo(errores === 0)}>
          ¡Qué buen ritmo! Siguiente ›
        </button>
      )}
    </div>
  )
}

// ── programa el camino: flechas para llevar a Kusi a su casa ─────────────────
function Camino({ paso, onListo }) {
  const [prog, setProg] = useState([])
  const [res, setRes] = useState(null)
  const [errores, setErrores] = useState(0)
  const pisado = new Set((res?.camino ?? []).map(([r, c]) => `${r},${c}`))
  const fin = res?.camino.at(-1)
  const correr = () => {
    const r = correrCamino(paso, prog)
    setRes(r)
    if (!r.ok) setErrores((e) => e + 1)
  }
  const lleno = paso.max && prog.length >= paso.max
  return (
    <div className="vl-ordenar jc-camino">
      <div
        className="jc-tablero"
        style={{ gridTemplateColumns: `repeat(${paso.filas[0].length}, 1fr)` }}
        aria-label="El tablero"
      >
        {paso.filas.flatMap((fila, r) =>
          fila.map((ch, c) => {
            const aqui = fin ? fin[0] === r && fin[1] === c : ch === 'K'
            return (
              <span key={`${r}-${c}`} className={pisado.has(`${r},${c}`) ? 'pisado' : ''}>
                {aqui ? '🦙' : ch === 'M' ? '🏠' : ch === '#' ? '🪨' : ''}
              </span>
            )
          }),
        )}
      </div>
      <p className="vl-ayuda">
        Arma el programa con flechas{paso.max ? ` (máximo ${paso.max})` : ''} y toca «¡Vamos!».
      </p>
      <div className="jc-programa" aria-label="El programa">
        {prog.length ? prog.join(' ') : '…'}
      </div>
      {res?.ok ? (
        <button type="button" className="jugar" onClick={() => onListo(errores === 0)}>
          ¡Kusi llegó a casa! Siguiente ›
        </button>
      ) : (
        <>
          <div className="jc-flechas">
            {Object.keys(FLECHAS).map((f) => (
              <button
                key={f}
                type="button"
                className="vl-parte"
                disabled={lleno}
                aria-label={`Flecha ${f}`}
                onClick={() => {
                  setRes(null)
                  setProg((p) => [...p, f])
                }}
              >
                {f}
              </button>
            ))}
          </div>
          <div className="botones">
            <button
              type="button"
              className="sec"
              onClick={() => (setProg((p) => p.slice(0, -1)), setRes(null))}
            >
              ⌫ Borrar
            </button>
            <button type="button" className="jugar" disabled={!prog.length} onClick={correr}>
              ▶ ¡Vamos!
            </button>
          </div>
          {res && !res.ok ? (
            <p className="vl-pista">
              {res.choco
                ? `¡Ay! Kusi chocó en la flecha ${res.choco}. Borra y prueba otra vez.`
                : 'Kusi no llegó a su casa. Agrega o cambia flechas.'}
            </p>
          ) : null}
        </>
      )}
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
