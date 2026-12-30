import './buhoDice.css'

export const BUHO_3D = '/familia/3d/cosas/buho.webp'

/**
 * El búho 3D que explica (maqueta «Error vivo» del 30-12-2026): flota a la
 * izquierda y habla en un globo blanco. Es el guía de CHISPAS en las pistas,
 * los errores, los avisos y las esperas; la mascota que eligió el niño sigue
 * acompañando el juego, porque esa la eligió él.
 *
 * `tam`: 'chico' (pistas, 56 px), 'medio' (errores, 72 px) o 'grande' (avisos).
 */
export default function BuhoDice({ titulo, children, tam = 'medio', tono = '', className = '' }) {
  return (
    <div className={`buho-dice bd-${tam} ${tono ? `bd-${tono}` : ''} ${className}`}>
      <img className="bd-buho" src={BUHO_3D} alt="" aria-hidden="true" />
      <div className="bd-globo">
        {titulo ? <b className="bd-titulo">{titulo}</b> : null}
        <div className="bd-texto">{children}</div>
      </div>
    </div>
  )
}
