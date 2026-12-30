import { useEffect, useState } from 'react'
import { cuadrosMirame, saltosDeVuelto } from '../../lib/juegosFamilia/explicaDibujo.js'
import { decir, sonidoPrendido } from './chiquitoVoz.js'
import './explicaDibujo.css'

const BUHO = '/familia/3d/cosas/buho.webp'

// ── Los dibujos: sólo SVG en línea, animando transform y opacity ────────────

function Recta({ desde, hasta, paso }) {
  const saltos = saltosDeVuelto(desde, hasta)
  const ver = paso ?? saltos.length
  const W = 320
  const m = 22
  const x = (v) => m + ((v - desde) * (W - 2 * m)) / Math.max(1, hasta - desde)
  const puntos = [...new Set([desde, ...saltos.map(([, b]) => b)])]
  return (
    <svg
      className="ed-svg"
      viewBox={`0 0 ${W} 120`}
      role="img"
      aria-label={`Saltos de ${desde} a ${hasta}`}
    >
      <line x1={8} y1={84} x2={W - 8} y2={84} className="ed-eje" />
      {puntos.map((v) => (
        <g key={v}>
          <line x1={x(v)} y1={78} x2={x(v)} y2={90} className="ed-eje" />
          <text x={x(v)} y={108} textAnchor="middle" className="ed-num">
            {v}
          </text>
        </g>
      ))}
      {saltos.slice(0, ver).map(([a, b], k) => {
        const xm = (x(a) + x(b)) / 2
        const alto = b - a >= 10 ? 46 : 30
        return (
          <g key={k} className="ed-salto" style={{ animationDelay: `${k * 0.25}s` }}>
            <path
              d={`M${x(a)},80 Q${xm},${80 - alto} ${x(b)},80`}
              className={b - a >= 10 ? 'ed-arco diez' : 'ed-arco'}
            />
            <text x={xm} y={80 - alto / 2 - 6} textAnchor="middle" className="ed-mas">
              +{b - a}
            </text>
          </g>
        )
      })}
      <circle cx={x(desde)} cy={84} r={6} className="ed-desde" />
      <circle cx={x(hasta)} cy={84} r={6} className="ed-hasta" />
    </svg>
  )
}

const COLOR_BILLETE = {
  200: '#c9a227',
  100: '#d9534f',
  50: '#8e5bd6',
  20: '#e8913a',
  10: '#3f8fd6',
  5: '#7a6a55',
  2: '#9aa3ad',
  1: '#b9a37a',
}

function Billetes({ partes, precio }) {
  const suma = partes.reduce((s, b) => s + b, 0)
  return (
    <div
      className="ed-billetes"
      role="img"
      aria-label={`${partes.join(' más ')} es ${suma}, precio ${precio}`}
    >
      <div className="ed-fila">
        {partes.map((b, k) => (
          <span
            key={k}
            className={`ed-billete ${b < 10 ? 'moneda' : ''}`}
            style={{ '--c': COLOR_BILLETE[b] ?? '#8a8a8a', animationDelay: `${k * 0.2}s` }}
          >
            Bs {b}
          </span>
        ))}
        {!partes.length ? <span className="ed-vacio">Aquí van los billetes</span> : null}
      </div>
      <p className="ed-cuenta">
        {partes.length ? `${partes.join(' + ')} = ${suma}` : '¿Con qué pagas?'}
        <b className={suma === precio ? 'justo' : ''}>
          {suma === precio ? ` ✓ justo Bs ${precio}` : ` · cuesta Bs ${precio}`}
        </b>
      </p>
    </div>
  )
}

function Torta({ partes, pintadas, fraccion }) {
  const r = 52
  const c = 64
  const sector = (k) => {
    const a0 = (2 * Math.PI * k) / partes - Math.PI / 2
    const a1 = (2 * Math.PI * (k + 1)) / partes - Math.PI / 2
    const p = (a) => `${(c + r * Math.cos(a)).toFixed(1)},${(c + r * Math.sin(a)).toFixed(1)}`
    return `M${c},${c} L${p(a0)} A${r},${r} 0 ${partes === 1 ? 1 : 0} 1 ${p(a1)} Z`
  }
  return (
    <div className="ed-torta">
      <svg
        className="ed-svg chico"
        viewBox="0 0 128 128"
        role="img"
        aria-label={`${pintadas} de ${partes} partes`}
      >
        {Array.from({ length: partes }, (_, k) => (
          <path
            key={k}
            d={sector(k)}
            className={k < pintadas ? 'ed-pintada' : 'ed-blanca'}
            style={{ animationDelay: `${k * 0.15}s` }}
          />
        ))}
      </svg>
      {fraccion ? (
        <span className="ed-frac" aria-hidden="true">
          <span>{pintadas}</span>
          <span>{partes}</span>
        </span>
      ) : null}
      {fraccion ? (
        <p className="ed-nota">
          Arriba: las pintadas ({pintadas}). Abajo: todas las partes ({partes}).
        </p>
      ) : null}
    </div>
  )
}

function Canasta({ tarjeta, grupo, grupos, ejemplos = {}, fase, elegido }) {
  // En el error se muestra sólo la canasta que eligió: por qué ahí no va.
  const filas = elegido ? [elegido] : grupos.slice(0, 4)
  return (
    <div className="ed-canasta">
      <div className="ed-tarjeta">{tarjeta}</div>
      {fase === 'tarjeta' ? null : (
        <table className="ed-tabla">
          <tbody>
            {filas.map((g) => {
              const si = g === grupo
              return (
                <tr key={g} className={fase === 'pregunta' ? '' : si ? 'si' : 'no'}>
                  <th>¿Va en «{g}»?</th>
                  <td>{fase === 'pregunta' ? '🤔' : si ? '✓ Sí' : '✗ No'}</td>
                  {ejemplos[g]?.length && fase !== 'pregunta' ? (
                    <td className="ed-ej">Ahí van: {ejemplos[g].join(', ')}</td>
                  ) : null}
                </tr>
              )
            })}
          </tbody>
        </table>
      )}
    </div>
  )
}

export function Dibujo({ d }) {
  if (!d) return null
  if (d.tipo === 'recta') return <Recta {...d} />
  if (d.tipo === 'billetes') return <Billetes {...d} />
  if (d.tipo === 'torta') return <Torta {...d} />
  if (d.tipo === 'canasta') return <Canasta {...d} />
  return null
}

/** El desarrollo (al acertar) o el error explicado (al fallar), con el búho. */
export function ExplicaDibujo({ d, ok, texto }) {
  if (!d) return null
  return (
    <div className={`explica-dibujo ${ok ? 'ok' : 'mal'}`} role="status">
      <div className="ed-cabeza">
        <img src={BUHO} alt="" aria-hidden="true" />
        <p>{texto ?? (ok ? 'Así se hace:' : 'Mira por qué:')}</p>
      </div>
      <Dibujo d={d} />
    </div>
  )
}

const DURA = 3400

/**
 * «Mírame primero»: tres cuadros, unos 10 segundos. Avanza solo; «Saltar»
 * va directo al juego y al final se puede volver a ver.
 */
export function Mirame({ d, onListo }) {
  const cuadros = cuadrosMirame(d)
  const [k, setK] = useState(0)
  const [vez, setVez] = useState(0)
  const fin = k >= cuadros.length - 1
  useEffect(() => {
    if (sonidoPrendido() && cuadros[k]) decir(cuadros[k].texto)
    if (fin) return undefined
    const t = setTimeout(() => setK((x) => x + 1), DURA)
    return () => clearTimeout(t)
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [k, vez])
  if (!cuadros.length) return null
  const c = cuadros[k]
  return (
    <section className="mirame" aria-label="Mírame primero">
      <div className="ed-cabeza">
        <img src={BUHO} alt="El búho" className="ed-flota" />
        <div>
          <small>Mírame primero</small>
          <p>{c.texto}</p>
        </div>
      </div>
      <div className="mi-cuadro" key={`${vez}-${k}`}>
        <Dibujo d={c.dibujo} />
      </div>
      <div className="mi-puntos" aria-label={`Cuadro ${k + 1} de ${cuadros.length}`}>
        {cuadros.map((_, n) => (
          <span key={n} className={n <= k ? 'hecho' : ''} />
        ))}
      </div>
      <div className="mi-botones">
        {fin ? (
          <button
            type="button"
            className="mi-sec"
            onClick={() => {
              setK(0)
              setVez((v) => v + 1)
            }}
          >
            Ver otra vez
          </button>
        ) : null}
        <button type="button" className="mi-ir" onClick={onListo}>
          {fin ? '¡A jugar!' : 'Saltar'}
        </button>
      </div>
    </section>
  )
}
