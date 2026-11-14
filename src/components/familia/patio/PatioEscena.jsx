/**
 * El patio dibujado (dueño, 14-11-2026: «que aparezca un patio de juegos
 * infantil y que cada juego esté representado por un ícono o avatar que
 * ejemplifique algo del juego»). Cada juego es un juego de plaza que se parece
 * a lo que se hace adentro: la balanza es un sube y baja, el geoplano una tabla
 * con clavos, el termómetro un poste con el Illimani detrás. Lo maneja un
 * animal de Bolivia de los que el niño ya conoce del álbum. Tocarlo abre el
 * juego directo, sin otra pantalla en medio.
 *
 * Los juegos que no son del grado no se dibujan: queda pasto, no un hueco.
 */
import { ICONO_ESCALON, img3d } from '../../../lib/juegosFamilia/imagenes3d.js'
import './patio.css'

// Los dibujos van en un cuadro de 120 × 120. Colores de feria, no del tema:
// el patio es una ilustración y se ve igual de noche.
const AGUAYO = ['#d6336c', '#f2b53a', '#2f9e44', '#1c7ed6', '#e8590c']

function Tiendita() {
  return (
    <svg viewBox="0 0 120 120" aria-hidden="true">
      <defs>
        <clipPath id="pe-clip-tienda">
          <rect x="16" y="38" width="88" height="56" rx="4" />
        </clipPath>
      </defs>
      <rect x="14" y="30" width="6" height="80" rx="2" fill="#8a5a33" />
      <rect x="100" y="30" width="6" height="80" rx="2" fill="#8a5a33" />
      <image
        href="/familia/tiendita/rosa.webp"
        x="10"
        y="36"
        width="100"
        height="66"
        preserveAspectRatio="xMidYMid slice"
        clipPath="url(#pe-clip-tienda)"
      />
      <rect x="10" y="92" width="100" height="18" rx="3" fill="#c4552f" />
      {AGUAYO.map((c, i) => (
        <rect key={c} x="10" y={95 + i * 3} width="100" height="2" fill={c} opacity="0.85" />
      ))}
      {/* Toldo a rayas con borde de ondas */}
      {[0, 1, 2, 3, 4, 5].map((i) => (
        <path
          key={i}
          d={`M${6 + i * 18} 22 h18 v12 a9 9 0 0 1 -18 0 z`}
          fill={i % 2 ? '#fff4d6' : AGUAYO[i % AGUAYO.length]}
        />
      ))}
      <rect x="4" y="16" width="112" height="8" rx="4" fill="#8a5a33" />
    </svg>
  )
}

function Abaco() {
  const filas = [
    ['#e8590c', 4],
    ['#f2b53a', 2],
    ['#2f9e44', 5],
    ['#1c7ed6', 3],
  ]
  return (
    <svg viewBox="0 0 120 120" aria-hidden="true">
      <rect x="10" y="18" width="8" height="94" rx="3" fill="#8a5a33" />
      <rect x="102" y="18" width="8" height="94" rx="3" fill="#8a5a33" />
      <rect x="6" y="14" width="108" height="9" rx="4" fill="#5b3a1f" />
      {filas.map(([c, n], f) => (
        <g key={c}>
          <rect x="18" y={36 + f * 18} width="84" height="3" fill="#d9c7a8" />
          {Array.from({ length: n }, (_, i) => (
            <ellipse key={i} cx={26 + i * 10} cy={37.5 + f * 18} rx="5" ry="7" fill={c} />
          ))}
        </g>
      ))}
      <rect x="2" y="108" width="116" height="6" rx="3" fill="#5b3a1f" />
    </svg>
  )
}

function Balanza() {
  return (
    <svg viewBox="0 0 120 120" aria-hidden="true">
      <path d="M50 108 L60 76 L70 108 z" fill="#c4552f" />
      <circle cx="60" cy="76" r="5" fill="#5b3a1f" />
      <rect x="4" y="70" width="112" height="8" rx="4" fill="#f2b53a" />
      <rect x="4" y="70" width="112" height="3" rx="1.5" fill="#fff4d6" opacity="0.6" />
      {/* Pesas al lado derecho: el oso del otro lado */}
      <rect x="82" y="52" width="18" height="18" rx="3" fill="#495057" />
      <rect x="86" y="38" width="12" height="14" rx="3" fill="#868e96" />
      <text x="91" y="65" textAnchor="middle" fontSize="9" fontWeight="900" fill="#fff">
        5
      </text>
      <text x="92" y="48" textAnchor="middle" fontSize="8" fontWeight="900" fill="#fff">
        2
      </text>
      <rect x="0" y="108" width="120" height="6" rx="3" fill="#7a5230" opacity="0.5" />
    </svg>
  )
}

function Geoplano() {
  const p = (i) => 22 + i * 19
  return (
    <svg viewBox="0 0 120 120" aria-hidden="true">
      <rect x="10" y="10" width="100" height="100" rx="10" fill="#8a5a33" />
      <rect x="14" y="14" width="92" height="92" rx="8" fill="#e9c891" />
      <polygon
        points={`${p(0)},${p(4)} ${p(2)},${p(1)} ${p(4)},${p(4)}`}
        fill="#f2b53a"
        fillOpacity="0.25"
        stroke="#e8590c"
        strokeWidth="4"
        strokeLinejoin="round"
      />
      {[0, 1, 2, 3, 4].map((f) =>
        [0, 1, 2, 3, 4].map((c) => (
          <circle key={`${f}-${c}`} cx={p(c)} cy={p(f)} r="3.6" fill="#5b3a1f" />
        )),
      )}
    </svg>
  )
}

function Fracciones() {
  return (
    <svg viewBox="0 0 120 120" aria-hidden="true">
      {/* Carrito de chocolates */}
      <rect x="10" y="62" width="100" height="34" rx="6" fill="#1c7ed6" />
      <rect x="10" y="62" width="100" height="8" rx="4" fill="#4dabf7" />
      <circle cx="30" cy="102" r="10" fill="#343a40" />
      <circle cx="30" cy="102" r="4" fill="#adb5bd" />
      <circle cx="90" cy="102" r="10" fill="#343a40" />
      <circle cx="90" cy="102" r="4" fill="#adb5bd" />
      <g transform="rotate(-8 60 40)">
        <rect x="24" y="16" width="72" height="44" rx="5" fill="#5b3a1f" />
        {[0, 1, 2].map((f) =>
          [0, 1, 2, 3].map((c) => (
            <rect
              key={`${f}-${c}`}
              x={28 + c * 17}
              y={20 + f * 13}
              width="15"
              height="11"
              rx="2"
              fill={f === 0 && c < 3 ? '#f783ac' : '#8a5a33'}
            />
          )),
        )}
      </g>
    </svg>
  )
}

function Medidas() {
  return (
    <svg viewBox="0 0 120 120" aria-hidden="true">
      {/* El poste para medirse: el flamenco se para al lado */}
      <rect x="20" y="6" width="22" height="106" rx="3" fill="#f2b53a" />
      {Array.from({ length: 10 }, (_, i) => (
        <g key={i}>
          <rect x="20" y={12 + i * 10} width={i % 2 ? 7 : 12} height="2" fill="#5b3a1f" />
          {i % 2 ? null : (
            <text
              x="37"
              y={16 + i * 10}
              textAnchor="middle"
              fontSize="7"
              fontWeight="800"
              fill="#5b3a1f"
            >
              {10 - i}
            </text>
          )}
        </g>
      ))}
      <rect x="10" y="108" width="100" height="6" rx="3" fill="#7a5230" opacity="0.5" />
    </svg>
  )
}

function Encuesta() {
  const barras = [
    [34, '#e8590c'],
    [58, '#2f9e44'],
    [22, '#1c7ed6'],
    [46, '#f2b53a'],
  ]
  return (
    <svg viewBox="0 0 120 120" aria-hidden="true">
      <path
        d="M26 100 L38 22 M94 100 L82 22 M60 40 L60 112"
        stroke="#8a5a33"
        strokeWidth="5"
        strokeLinecap="round"
      />
      <rect
        x="14"
        y="24"
        width="92"
        height="64"
        rx="6"
        fill="#2b4a3a"
        stroke="#8a5a33"
        strokeWidth="5"
      />
      {barras.map(([h, c], i) => (
        <rect key={c} x={26 + i * 19} y={80 - h} width="13" height={h} rx="2" fill={c} />
      ))}
      <rect x="22" y="80" width="78" height="2" fill="#e9ecef" />
    </svg>
  )
}

function Termometro() {
  return (
    <svg viewBox="0 0 120 120" aria-hidden="true">
      <rect
        x="44"
        y="14"
        width="32"
        height="88"
        rx="16"
        fill="#fff"
        stroke="#adb5bd"
        strokeWidth="3"
      />
      <rect x="55" y="54" width="10" height="44" rx="5" fill="#e03131" />
      <circle cx="60" cy="100" r="13" fill="#e03131" stroke="#adb5bd" strokeWidth="3" />
      {Array.from({ length: 7 }, (_, i) => (
        <rect key={i} x="68" y={24 + i * 10} width={i === 4 ? 8 : 5} height="2" fill="#495057" />
      ))}
      <text x="84" y="67" fontSize="9" fontWeight="900" fill="#1c7ed6">
        0
      </text>
    </svg>
  )
}

function Radio() {
  return (
    <svg viewBox="0 0 120 120" aria-hidden="true">
      {/* Banquito con la radio encima */}
      <rect x="8" y="84" width="104" height="9" rx="3" fill="#8a5a33" />
      <rect x="16" y="93" width="7" height="20" fill="#5b3a1f" />
      <rect x="97" y="93" width="7" height="20" fill="#5b3a1f" />
      <path d="M78 46 L96 16" stroke="#495057" strokeWidth="3" strokeLinecap="round" />
      <rect x="20" y="44" width="80" height="40" rx="8" fill="#c4552f" />
      <circle cx="44" cy="64" r="13" fill="#5b3a1f" />
      <circle cx="44" cy="64" r="8" fill="#8a5a33" />
      <rect x="64" y="54" width="28" height="9" rx="2" fill="#fff4d6" />
      <circle cx="70" cy="74" r="4" fill="#f2b53a" />
      <circle cx="84" cy="74" r="4" fill="#f2b53a" />
      <text x="14" y="34" fontSize="16" fill="#7048e8">
        ♪
      </text>
      <text x="30" y="24" fontSize="12" fill="#d6336c">
        ♫
      </text>
    </svg>
  )
}

const DIBUJO = {
  tiendita: Tiendita,
  abaco: Abaco,
  balanza: Balanza,
  geoplano: Geoplano,
  fracciones: Fracciones,
  medidas: Medidas,
  encuesta: Encuesta,
  termometro: Termometro,
  radio: Radio,
}

/** El fondo: cielo, el Illimani, pasto y un caminito que une los juegos. */
function Fondo() {
  return (
    <svg
      className="pe-fondo"
      viewBox="0 0 360 520"
      preserveAspectRatio="xMidYMin slice"
      aria-hidden="true"
    >
      <defs>
        <linearGradient id="pe-cielo" x1="0" y1="0" x2="0" y2="1">
          <stop offset="0" stopColor="#8fd3ff" />
          <stop offset="1" stopColor="#d9f2ff" />
        </linearGradient>
        <linearGradient id="pe-pasto" x1="0" y1="0" x2="0" y2="1">
          <stop offset="0" stopColor="#9be07a" />
          <stop offset="1" stopColor="#6cc45a" />
        </linearGradient>
      </defs>
      <rect width="360" height="520" fill="url(#pe-cielo)" />
      <circle cx="304" cy="40" r="22" fill="#ffd43b" />
      <circle cx="304" cy="40" r="30" fill="#ffd43b" opacity="0.25" />
      <g fill="#fff" opacity="0.9">
        <ellipse cx="70" cy="34" rx="26" ry="10" />
        <ellipse cx="92" cy="28" rx="18" ry="10" />
        <ellipse cx="210" cy="22" rx="20" ry="8" />
      </g>
      {/* El Illimani, con sus tres picos nevados */}
      <path
        d="M0 120 L60 78 L100 96 L150 58 L184 74 L214 52 L262 92 L310 76 L360 104 L360 140 L0 140 z"
        fill="#8c9bb5"
      />
      <path
        d="M150 58 L171 68 L162 66 L156 70 L150 66 L144 70 L137 68 z M214 52 L226 62 L220 60 L214 64 L207 60 L200 62 z"
        fill="#fff"
      />
      <path d="M0 132 Q90 112 180 128 T360 124 L360 520 L0 520 z" fill="url(#pe-pasto)" />
      {/* Caminito de tierra que pasa por todos los juegos */}
      <path
        d="M30 520 C40 430 320 430 300 340 C280 260 40 300 60 210 C76 150 300 170 330 132"
        fill="none"
        stroke="#e9c891"
        strokeWidth="26"
        strokeLinecap="round"
      />
      <g fill="#f783ac">
        <circle cx="22" cy="300" r="4" />
        <circle cx="340" cy="250" r="4" />
        <circle cx="180" cy="470" r="4" />
        <circle cx="330" cy="470" r="4" />
      </g>
      <g fill="#ffd43b">
        <circle cx="30" cy="306" r="3" />
        <circle cx="186" cy="476" r="3" />
        <circle cx="345" cy="243" r="3" />
      </g>
    </svg>
  )
}

export default function PatioEscena({ juegos, buscar, conCandado, nivelDe, onJugar }) {
  return (
    <div className="patio-escena" role="group" aria-label="Patio de juegos">
      <Fondo />
      <p className="pe-titulo">¡Vamos a jugar!</p>
      <p className="pe-sub">Toca un juego para jugar</p>
      <div className="pe-juegos">
        {juegos
          .filter((j) => j.listo && DIBUJO[j.id])
          .map((j) => {
            const a = j.aprendizaje ? buscar(j.aprendizaje) : null
            const candado = Boolean(a && conCandado(a))
            const Dibujo = DIBUJO[j.id]
            const nivel = nivelDe?.(j)
            return (
              <button
                key={j.id}
                type="button"
                className={`pe-juego pe-${j.id}`}
                onClick={() => onJugar(j)}
                aria-label={`${j.nombre}${candado ? ' (con el Pase familia)' : ''}`}
              >
                <span className="pe-dibujo">
                  <Dibujo />
                  {j.animal ? (
                    <img className="pe-animal" src={img3d(j.animal)} alt="" loading="lazy" />
                  ) : null}
                  {/* El escalón de su aprendizaje, como en las paradas del camino. */}
                  {nivel ? (
                    <span className="pe-medalla">
                      <img src={img3d(ICONO_ESCALON[nivel])} alt="" />
                    </span>
                  ) : null}
                </span>
                <span className="pe-cartel">
                  {candado ? '🔒 ' : ''}
                  {j.corto ?? j.nombre}
                </span>
              </button>
            )
          })}
      </div>
    </div>
  )
}
