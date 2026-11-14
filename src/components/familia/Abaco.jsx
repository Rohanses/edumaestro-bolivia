import { digitoDe } from '../../lib/juegosFamilia/abaco.js'
import './abaco.css'

const NOMBRES = ['U', 'D', 'C', 'UM', 'DM']
export const DEDOS = {
  formar: 'Pulgar: sube las cuentas de abajo. Índice: baja la cuenta de 5 y baja las de abajo.',
  sumar:
    'Amigos del 5: para sumar 4 sin cuentas libres, baja el 5 y quita 1. Amigos del 10: para sumar 9, sube 1 en la varilla de la izquierda y quita 1.',
  multiplicar: 'Suma el mismo número una vez tras otra. Toca «Revisar» después de cada vez.',
}

/** El soroban: tocar una cuenta la lleva a la viga o la aleja, con las que la empujan. */
export function Soroban({ estado, onMover, conDigitos = false }) {
  const n = estado.length
  return (
    <div className="ab-marco">
      <div className="ab-soroban" style={{ gridTemplateColumns: `repeat(${n}, minmax(0, 1fr))` }}>
        {estado.map((v, k) => {
          const nombre = NOMBRES[n - 1 - k]
          return (
            <div key={k} className="ab-varilla">
              <div className="ab-cielo">
                <button
                  type="button"
                  className={`ab-cuenta ${v.cinco ? 'on' : ''}`}
                  aria-label={`${nombre}: cuenta de 5, ${v.cinco ? 'cuenta' : 'no cuenta'}`}
                  onClick={() => onMover(k, { cinco: !v.cinco })}
                />
              </div>
              <div className="ab-viga" />
              <div className="ab-tierra">
                {[0, 1, 2, 3].map((b) => {
                  const on = b < v.unos
                  return (
                    <button
                      key={b}
                      type="button"
                      className={`ab-cuenta ${on ? 'on' : ''}`}
                      style={{ '--b': b }}
                      aria-label={`${nombre}: cuenta de 1, ${on ? 'cuenta' : 'no cuenta'}`}
                      onClick={() => onMover(k, { unos: on ? b : b + 1 })}
                    />
                  )
                })}
              </div>
              <div className="ab-nombre">
                {/* En 🌱 se ve cuánto vale cada varilla; después se lee el ábaco solo. */}
                {conDigitos ? <b>{digitoDe(v)}</b> : null}
                {nombre}
              </div>
            </div>
          )
        })}
      </div>
    </div>
  )
}
