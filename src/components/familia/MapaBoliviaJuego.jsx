import { DEPARTAMENTOS, PROPORCION_BOLIVIA } from '../../lib/mapaBolivia.js'
import { banderaDe } from '../../lib/juegosFamilia/explorador.js'

/**
 * El mapa plano de Bolivia para «Mundo Bolivia» (14-12-2026). Recibe lo mismo
 * que el globo (`foco`, `onTocar`, `marcado`, `brilla`, `pintados`, `bordes`)
 * para que el juego de pintar, practicar y la prueba sirvan igual en los dos.
 *
 * Los contornos son los oficiales de lib/mapaBolivia.js (0 a 1 en la caja del
 * país); acá se estiran a 100 de ancho con la proporción de Bolivia.
 */
const AN = 100
const AL = AN * PROPORCION_BOLIVIA
const M = 4 // margen alrededor, para que el borde no se corte
const pts = (contorno) => contorno.map(([x, y]) => `${(x * AN).toFixed(2)},${(y * AL).toFixed(2)}`)
const ruta = (contorno) => `M${pts(contorno).join('L')}Z`
const caja = (contorno) => {
  const xs = contorno.map((p) => p[0] * AN)
  const ys = contorno.map((p) => p[1] * AL)
  return [Math.min(...xs), Math.min(...ys), Math.max(...xs), Math.max(...ys)]
}
const CLAVES = Object.keys(DEPARTAMENTOS)

export default function MapaBoliviaJuego({
  foco,
  mostrarFoco = true,
  onTocar,
  marcado = null,
  brilla = null,
  pintados = [],
  bordes = {},
}) {
  const pintado = (clave) => pintados.find((p) => p.iso === clave)
  const verFoco = foco && mostrarFoco
  const tocar = (clave) => (ev) => {
    if (!onTocar) return
    ev.stopPropagation()
    onTocar(clave, Infinity)
  }
  return (
    <div className="terraqueo mapa-bolivia">
      <svg
        viewBox={`${-M} ${-M} ${AN + 2 * M} ${AL + 2 * M}`}
        role="img"
        aria-label={verFoco ? `Mapa de Bolivia: ${foco.nombre}` : 'Mapa de Bolivia'}
        // Tocar fuera de los departamentos: «ahí ya no es Bolivia».
        onClick={() => onTocar?.(null, Infinity)}
      >
        {CLAVES.map((k) => {
          const d = DEPARTAMENTOS[k]
          const clase =
            verFoco && foco.iso === k
              ? 'foco'
              : marcado === k
                ? 'marcado'
                : brilla === k
                  ? 'brilla'
                  : ''
          return (
            <path
              key={k}
              d={ruta(d.contorno)}
              className={`terraqueo-pais ${clase}`}
              onClick={tocar(k)}
              style={onTocar ? { cursor: 'pointer' } : undefined}
            />
          )
        })}
        {CLAVES.map((k) => {
          const p = pintado(k) ?? (verFoco && foco.iso === k ? foco : null)
          if (!p) return null
          const [x0, y0, x1, y1] = caja(DEPARTAMENTOS[k].contorno)
          return (
            <g key={`b-${k}`} pointerEvents="none">
              <clipPath id={`mapa-bo-${k}`}>
                <path d={ruta(DEPARTAMENTOS[k].contorno)} />
              </clipPath>
              <image
                href={banderaDe(p.cod)}
                x={x0}
                y={y0}
                width={x1 - x0}
                height={y1 - y0}
                preserveAspectRatio="none"
                clipPath={`url(#mapa-bo-${k})`}
              />
              <path
                d={ruta(DEPARTAMENTOS[k].contorno)}
                className="terraqueo-borde"
                style={
                  bordes[p.cod]
                    ? { stroke: bordes[p.cod], strokeWidth: 0.7, strokeLinejoin: 'round' }
                    : undefined
                }
              />
            </g>
          )
        })}
        {verFoco && foco.capitalXY ? (
          <g
            className="terraqueo-capital"
            transform={`translate(${foco.capitalXY[0] * AN} ${foco.capitalXY[1] * AL})`}
            pointerEvents="none"
          >
            <circle r="2" />
            <text y="-3.5" textAnchor="middle">
              ★ {foco.capital}
            </text>
          </g>
        ) : null}
      </svg>
    </div>
  )
}
