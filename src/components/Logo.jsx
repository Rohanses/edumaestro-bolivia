import { useId } from 'react'

/**
 * Logo PDCFast Bolivia: el rayo (velocidad) en los colores de la bandera, con
 * volumen real y un giro que SIGNIFICA algo.
 *
 * POR QUÉ ASÍ (23-09-2026). El usuario pidió «algo moderno, sofisticado, y si se
 * puede un render 3D que gire mientras estás dentro de la app». El volumen sí:
 * son capas apiladas en profundidad con CSS, cero librerías y cero kilobytes —
 * una librería 3D habría pesado más que el chunk de Excel, que ya es el más
 * gordo de la app. El giro PERPETUO no, y se acordó con él: sus maestros entran
 * desde celulares modestos, y una animación en bucle les gasta batería mientras
 * compite con el PDC que están llenando.
 *
 * Así que el logo gira sólo cuando eso dice algo:
 *   · UNA vuelta de bienvenida al entrar. La hace CSS sola —una animación de una
 *     iteración corre al montarse el elemento— y por eso no hay aquí ni estado
 *     ni efecto: el logo de la barra vive dentro del Layout, que no se desmonta
 *     al navegar, así que la vuelta ocurre al entrar a la app y no en cada
 *     pantalla;
 *   · al pasar el dedo o el cursor por encima;
 *   · mientras la app trabaja (`girando`), donde sustituye al disco de carga y
 *     de paso informa: armando el PDC, exportando el cuaderno.
 *
 * Con «reducir movimiento» activado conserva el relieve y no gira nunca: hay
 * gente a la que el movimiento le causa mareo, y eso no se negocia.
 *
 * El rayo lleva las bandas EN DIAGONAL, siguiendo su propio movimiento. Las tres
 * franjas horizontales de antes lo partían en bloques y a 22 px —el tamaño de la
 * pestaña del navegador— dejaba de leerse como un rayo.
 *
 * Los íconos PWA y el favicon son imágenes fijas del sistema y no pueden girar:
 * llevan esta misma cara, plana (ver scripts/generar-iconos.mjs — regenerarlos
 * si cambia este diseño).
 */
export const COLORES_BOLIVIA = { rojo: '#DA291C', amarillo: '#FFD100', verde: '#007A33' }

// El rayo. Mismo gesto de siempre, algo más estilizado.
export const RAYO = 'M8.5 26.5 28.8 4.6 24.4 20.6h15.9L20 43.2l4.4-16.7H8.5Z'

// El canto del rayo: las mismas capas, cada vez más oscuras cuanto más al
// fondo. Oscurecer el propio tricolor —y no poner un color suelto— es lo que
// hace que al girar parezca una pieza maciza y no tres láminas pegadas.
const CANTO = [0.62, 0.42, 0.22]

/**
 * La cara del rayo. `sombra` de 0 a 1 la oscurece para servir de canto.
 * `luz` sólo en la cara de delante: el brillo va donde pega la luz, no dentro.
 */
function Cara({ id, sombra = 0, luz = false }) {
  return (
    <svg viewBox="0 0 48 48" className="logo3d-svg" aria-hidden="true">
      <defs>
        <clipPath id={`${id}-rayo`}>
          <path d={RAYO} />
        </clipPath>
        {luz && (
          <linearGradient id={`${id}-luz`} x1="0" y1="0" x2="0.7" y2="1">
            <stop offset="0" stopColor="#fff" stopOpacity="0.45" />
            <stop offset="0.5" stopColor="#fff" stopOpacity="0" />
          </linearGradient>
        )}
      </defs>
      <g clipPath={`url(#${id}-rayo)`}>
        {/* Las bandas van giradas: siguen el eje del rayo en vez de cortarlo. */}
        <g transform="rotate(-28 24 24)">
          {/* Los cortes NO son a ojo: girado -28°, el rayo ocupa de 9.1 a 39.1 en
              este sistema, así que los tercios caen en 19.1 y 29.1. Repartirlo
              como si fuera un cuadrado dejaba el rojo casi fuera del rayo. */}
          <rect x="-14" y="-14" width="76" height="33.1" fill={COLORES_BOLIVIA.rojo} />
          <rect x="-14" y="19.1" width="76" height="10" fill={COLORES_BOLIVIA.amarillo} />
          <rect x="-14" y="29.1" width="76" height="33" fill={COLORES_BOLIVIA.verde} />
        </g>
        {sombra > 0 && <rect width="48" height="48" fill="#02102e" opacity={sombra} />}
        {luz && <rect width="48" height="48" fill={`url(#${id}-luz)`} />}
      </g>
    </svg>
  )
}

export default function Logo({
  size = 40,
  conNombre = false,
  girando = false,
  claro = false,
  className = '',
}) {
  // Un id propio por instancia: los <defs> de SVG son globales y dos logos en la
  // misma pantalla se pisarían el recorte y el degradado. Sin los dos puntos que
  // trae useId: viajan dentro de un url(#…) y no todos los navegadores lo tragan.
  const id = useId().replace(/:/g, '')
  const animacion = girando ? 'logo3d-trabajando' : 'logo3d-bienvenida'

  return (
    <div className={`flex items-center gap-2.5 ${className}`}>
      <div className="logo3d-escena shrink-0" style={{ width: size, height: size }}>
        <div className={`logo3d-placa ${animacion}`}>
          {/* El grosor de la placa: capas hacia atrás, cada vez más oscuras. */}
          <span
            className="logo3d-capa"
            style={{ transform: 'translateZ(-6px)', background: '#03173f' }}
          />
          <span
            className="logo3d-capa"
            style={{ transform: 'translateZ(-4px)', background: '#06235c' }}
          />
          <span
            className="logo3d-capa"
            style={{ transform: 'translateZ(-2px)', background: '#082a6b' }}
          />
          <span className="logo3d-capa logo3d-frente" />
          {/* El grosor del rayo, que es lo que se ve al girar. */}
          {CANTO.map((sombra, i) => (
            <span
              key={sombra}
              className="logo3d-cara"
              style={{ transform: `translateZ(${1.5 + i * 1.5}px)` }}
            >
              <Cara id={`${id}-c${i}`} sombra={sombra} />
            </span>
          ))}
          <span className="logo3d-cara" style={{ transform: 'translateZ(6px)' }}>
            <Cara id={id} luz />
          </span>
        </div>
      </div>
      {conNombre && (
        // El nombre acompaña al tamaño del rayo: con `text-lg` fijo, el logo de
        // 28 px de la cabecera del celular quedaba aplastado bajo su propio texto.
        <span
          className={`font-semibold leading-none ${claro ? 'text-white' : 'text-slate-900'} ${size < 34 ? 'text-sm' : 'text-lg'}`}
        >
          PDCFast <span className={claro ? 'text-white/60' : 'text-primary'}>Bolivia</span>
        </span>
      )}
    </div>
  )
}
