import { useState } from 'react'
import { frac } from '../../lib/juegosFamilia/generadores.js'
import './tortaFraccion.css'

/**
 * La torta (o pizza) de fracciones, redonda y para tocar (dueño, 15-11-2026:
 * «usa imágenes representativas… quizá una imagen interactiva dónde se muestre
 * y demuestre lo que está resolviendo»). Antes era una tira de rectángulos.
 *
 * Muestra: las porciones de cada uno salen de su color, una por una. Para
 * resolver, el niño puede tocar porciones y contarlas (no le da la fracción).
 * Demuestra: al responder, aparece la cuenta con sus fracciones debajo.
 *
 * `t`: { partes, comieron: [[nombre, n], …], pregunta: 'comieron' | 'queda', cosa }
 */
const COLORES = ['var(--sun)', 'var(--fam)']

export default function TortaFraccion({ t, resuelta = false }) {
  const [contadas, setContadas] = useState(() => new Set())
  const [vez, setVez] = useState(0)
  const { partes, comieron, pregunta } = t
  const pizza = t.cosa === 'pizza'
  const comidas = comieron.reduce((s, [, n]) => s + n, 0)
  const queda = partes - comidas
  // Quién comió cada porción (null = sigue en la torta).
  const duenoDe = []
  comieron.forEach(([, n], k) => {
    for (let i = 0; i < n; i++) duenoDe.push(k)
  })
  while (duenoDe.length < partes) duenoDe.push(null)

  const cx = 110,
    cy = 110,
    r = 92
  const punto = (ang, rad, dx = 0, dy = 0) =>
    `${(cx + dx + rad * Math.cos(ang)).toFixed(1)},${(cy + dy + rad * Math.sin(ang)).toFixed(1)}`
  const tocar = (i) =>
    setContadas((c) => {
      const n = new Set(c)
      if (n.has(i)) n.delete(i)
      else n.add(i)
      return n
    })

  let orden = 0
  const porciones = duenoDe.map((k, i) => {
    const a0 = -Math.PI / 2 + (i / partes) * 2 * Math.PI
    const a1 = a0 + (2 * Math.PI) / partes
    const am = (a0 + a1) / 2
    // En «¿cuánto queda?», lo que se comieron sale un poco hacia afuera y queda
    // borroso: así se ve qué se quita y qué queda.
    const fuera = pregunta === 'queda' && k !== null
    const dx = fuera ? 10 * Math.cos(am) : 0,
      dy = fuera ? 10 * Math.sin(am) : 0
    const d =
      partes === 1
        ? null
        : `M${cx + dx},${cy + dy} L${punto(a0, r, dx, dy)} A${r},${r} 0 0 1 ${punto(a1, r, dx, dy)} Z`
    const fill = k === null ? (pizza ? '#f6c86b' : '#fbe3bf') : COLORES[k % COLORES.length]
    const delay = k === null ? 0 : 0.25 + 0.35 * orden++
    return { i, k, d, am, dx, dy, fill, fuera, delay }
  })

  return (
    <div className="torta-fr" key={vez}>
      <svg
        viewBox="0 0 220 220"
        role="img"
        aria-label={`${pizza ? 'Pizza' : 'Torta'} cortada en ${partes} porciones iguales`}
      >
        <circle cx={cx} cy={cy} r={r + 8} className="tf-plato" />
        {porciones.map((p) => (
          <g
            key={p.i}
            className={`tf-porcion ${p.k !== null ? 'comida' : ''} ${p.fuera ? 'fuera' : ''}`}
            style={{ animationDelay: `${p.delay}s` }}
            onClick={() => tocar(p.i)}
            role="button"
            tabIndex={0}
            aria-label={`Porción ${p.i + 1}${p.k !== null ? `, de ${comieron[p.k][0]}` : ''}${contadas.has(p.i) ? ', contada' : ''}`}
            onKeyDown={(ev) => {
              if (ev.key === 'Enter' || ev.key === ' ') {
                ev.preventDefault()
                tocar(p.i)
              }
            }}
          >
            <path
              d={p.d}
              fill={p.fill}
              stroke={pizza ? '#b5651d' : '#a8642a'}
              strokeWidth="3"
              strokeLinejoin="round"
            />
            {/* Que parezca torta (una frutilla por porción) o pizza (salame). */}
            {pizza ? (
              <circle
                cx={cx + p.dx + r * 0.62 * Math.cos(p.am)}
                cy={cy + p.dy + r * 0.62 * Math.sin(p.am)}
                r={partes > 8 ? 6 : 8}
                fill="#c0392b"
                opacity={p.k === null ? 1 : 0.55}
              />
            ) : (
              <text
                x={cx + p.dx + r * 0.78 * Math.cos(p.am)}
                y={cy + p.dy + r * 0.78 * Math.sin(p.am) + 6}
                textAnchor="middle"
                fontSize={partes > 8 ? 13 : 16}
                aria-hidden="true"
              >
                🍓
              </text>
            )}
            {contadas.has(p.i) ? (
              <text
                x={cx + p.dx + r * 0.45 * Math.cos(p.am)}
                y={cy + p.dy + r * 0.45 * Math.sin(p.am) + 8}
                textAnchor="middle"
                className="tf-check"
              >
                ✓
              </text>
            ) : null}
          </g>
        ))}
        {!pizza ? (
          <>
            <circle cx={cx} cy={cy} r={r - 5} className="tf-crema" />
            <circle cx={cx} cy={cy} r={r * 0.16} className="tf-centro" />
          </>
        ) : null}
      </svg>
      <div className="tf-leyenda">
        {comieron.map(([nombre, n], k) => (
          <span key={nombre} className="tf-quien">
            <i style={{ background: COLORES[k % COLORES.length] }} /> {nombre}: {n}{' '}
            {n === 1 ? 'porción' : 'porciones'}
          </span>
        ))}
        <span className="tf-quien">
          <i className="tf-entera" /> {pregunta === 'queda' ? 'Lo que queda' : 'Nadie la comió'}
        </span>
      </div>
      <div className="tf-acciones">
        <span className="tf-cuenta">
          {contadas.size
            ? `Contaste ${contadas.size} ${contadas.size === 1 ? 'porción' : 'porciones'}`
            : 'Toca las porciones para contarlas'}
        </span>
        {contadas.size ? (
          <button type="button" className="enlace" onClick={() => setContadas(new Set())}>
            Borrar
          </button>
        ) : (
          <button type="button" className="enlace" onClick={() => setVez((v) => v + 1)}>
            ▶ Ver otra vez
          </button>
        )}
      </div>
      {resuelta ? (
        <div
          className="tf-demuestra"
          role="status"
          dangerouslySetInnerHTML={{
            __html:
              pregunta === 'queda'
                ? `Toda la ${pizza ? 'pizza' : 'torta'} ${frac(partes, partes)} − comieron ${frac(comidas, partes)} = queda ${frac(queda, partes)}`
                : `${comieron.map(([nombre, n]) => `${nombre} ${frac(n, partes)}`).join(' + ')} = ${frac(comidas, partes)}`,
          }}
        />
      ) : null}
    </div>
  )
}
