import { tallerDelPatio } from '../../../lib/juegosFamilia/tallerPatio.js'

/**
 * El taller del patio: pintar, moverse, tocar y experimentar. Va en el patio
 * porque es lo que abre el niño sin la cartilla del colegio (dueño, 30-12-2026).
 */
export default function TallerPatio({ grado, cerrado, onPracticar }) {
  const areas = tallerDelPatio(grado)
  if (!areas.length) return null
  return (
    <section className="taller-patio" aria-labelledby="taller-patio-titulo">
      <header>
        <strong id="taller-patio-titulo">✋ El taller: aprende haciendo</strong>
        <span>Pinta, muévete, toca y experimenta. No necesitas la cartilla.</span>
      </header>
      {areas.map((a) => (
        <div key={a.area} className="tp-area">
          <h3>
            <span aria-hidden="true">{a.emoji}</span> {a.nombre}
          </h3>
          <div className="tp-lista">
            {a.juegos.map((j) => (
              <button
                key={j.ciencia}
                type="button"
                className="tp-juego"
                onClick={() => onPracticar(j)}
              >
                <span className="tp-emoji" aria-hidden="true">
                  {j.emoji}
                </span>
                <span className="tp-cuerpo">
                  <b>{j.nombre}</b>
                  <small>{j.tipo}</small>
                </span>
                <span className="tp-flecha" aria-hidden="true">
                  {cerrado(j) ? '🔒' : '›'}
                </span>
              </button>
            ))}
          </div>
        </div>
      ))}
    </section>
  )
}
