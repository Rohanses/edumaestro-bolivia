/**
 * Logo PDCFast Bolivia: el búho con el rayo tricolor de arcilla.
 *
 * POR QUÉ ASÍ (30-12-2026). El dueño pidió los íconos al estilo «Conversación con
 * el búho»: el búho ya es quien pregunta en el PDC y saluda en el Inicio, así que
 * es la cara de la app. El rayo en los colores de la bandera sigue: es la marca de
 * siempre, ahora de arcilla como el resto.
 *
 * EL LOGO Y EL ÍCONO DEL CELULAR SON EL MISMO DIBUJO: los dos salen de
 * scripts/iconos-buho/generar.py (logo-buho.webp y buho-*.png). Antes eran un
 * componente y un script que había que mantener a mano iguales.
 *
 * Gira sólo cuando eso dice algo, como antes:
 *   · UNA vuelta de bienvenida al entrar (CSS, una iteración al montarse);
 *   · mientras la app trabaja (`girando`): ahí va el rayo solo, que sustituye al
 *     disco de carga y de paso informa —armando el PDC, exportando el cuaderno—.
 *     El búho entero girando a 17 px dentro de un botón no se leería.
 * Con «reducir movimiento» no gira nunca. Son imágenes de 5 y 6 KB: nada de
 * librerías 3D ni capas, que en celulares modestos gastan batería.
 */
export const LOGO = '/icons/logo-buho.webp'
export const RAYO_ARCILLA = '/icons/rayo-arcilla.webp'

export default function Logo({
  size = 40,
  conNombre = false,
  girando = false,
  claro = false,
  className = '',
}) {
  return (
    <div className={`flex items-center gap-2.5 ${className}`}>
      <div className="logo3d-escena shrink-0" style={{ width: size, height: size }}>
        {girando ? (
          <img
            src={RAYO_ARCILLA}
            alt=""
            aria-hidden="true"
            draggable="false"
            className="logo3d-rayo logo3d-trabajando"
          />
        ) : (
          <img
            src={LOGO}
            alt=""
            aria-hidden="true"
            draggable="false"
            width={size}
            height={size}
            decoding="async"
            className="logo3d-buho logo3d-bienvenida"
          />
        )}
      </div>
      {conNombre && (
        // El nombre acompaña al tamaño del logo: con `text-lg` fijo, el de 28 px
        // de la cabecera del celular quedaba aplastado bajo su propio texto.
        <span
          className={`font-semibold leading-none ${claro ? 'text-white' : 'text-slate-900'} ${size < 34 ? 'text-sm' : 'text-lg'}`}
        >
          PDCFast <span className={claro ? 'text-white/60' : 'text-primary'}>Bolivia</span>
        </span>
      )}
    </div>
  )
}
