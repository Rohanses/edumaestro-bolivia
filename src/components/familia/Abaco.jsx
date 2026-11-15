import { useState } from 'react'
import {
  dedoHacia,
  digitoDe,
  formaDe,
  ponerNumero,
  valorDe,
} from '../../lib/juegosFamilia/abaco.js'
import './abaco.css'

const NOMBRES = ['U', 'D', 'C', 'UM', 'DM']

/** El soroban: tocar una cuenta la lleva a la viga o la aleja, con las que la empujan. */
export function Soroban({
  estado,
  onMover,
  conDigitos = false,
  resaltar = null,
  verViga = false,
  dedo = null,
  explicar = false,
}) {
  const n = estado.length
  return (
    <div className={`ab-marco ${verViga ? 'ver-viga' : ''}`}>
      <div className="ab-soroban" style={{ gridTemplateColumns: `repeat(${n}, minmax(0, 1fr))` }}>
        {estado.map((v, k) => {
          const nombre = NOMBRES[n - 1 - k]
          return (
            <div key={k} className={`ab-varilla ${resaltar === k ? 'resaltada' : ''}`}>
              <div className="ab-cielo">
                <button
                  type="button"
                  className={`ab-cuenta ${v.cinco ? 'on' : ''}`}
                  aria-label={`${nombre}: cuenta de 5, ${v.cinco ? 'cuenta' : 'no cuenta'}`}
                  onClick={() => onMover(k, { cinco: !v.cinco })}
                >
                  5
                </button>
                {dedo && dedo.k === k && dedo.cielo ? (
                  <Dedo top={v.cinco ? 50 : 6} sube={dedo.sube} />
                ) : null}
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
                    >
                      1
                    </button>
                  )
                })}
                {dedo && dedo.k === k && !dedo.cielo ? (
                  <Dedo top={(dedo.b < v.unos ? 6 : 46) + dedo.b * 34} sube={dedo.sube} />
                ) : null}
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
      {explicar ? (
        <p className="ab-forma" aria-live="polite">
          {formaDe(estado)}
        </p>
      ) : null}
    </div>
  )
}

/**
 * La mano fantasma de las apps de soroban: se posa sobre la cuenta que hay que
 * tocar y hace el gesto hacia donde va (arriba o abajo, hacia la viga o lejos).
 */
function Dedo({ top, sube }) {
  return (
    <span
      className={`ab-dedo ${sube ? 'sube' : 'baja'}`}
      style={{ top: `${top + 8}px` }}
      aria-hidden="true"
    >
      👆
    </span>
  )
}

/**
 * El tutorial del soroban (dueño, 15-11-2026: «el ábaco japonés necesita un
 * tutorial»). Se aprende haciendo: cada paso pide formar un número en un ábaco
 * de dos varillas y sólo avanza cuando el ábaco lo muestra.
 */
const PASOS_TUTORIAL = [
  {
    t: 'Este es el soroban, el ábaco japonés. La barra del medio se llama viga: sólo cuentan las cuentas que la tocan. Ahora el ábaco marca 0.',
    viga: true,
  },
  {
    t: 'Las 4 cuentas de abajo valen 1 cada una. Sube una a la viga con el pulgar.',
    meta: 1,
    varilla: 1,
  },
  { t: 'Sube tres más: forma el 4.', meta: 4, varilla: 1 },
  {
    t: 'La cuenta de arriba vale 5. Bájala a la viga con el dedo índice y baja las de abajo: forma el 5.',
    meta: 5,
    varilla: 1,
  },
  { t: '7 es 5 + 2: la de arriba y dos de abajo. Forma el 7.', meta: 7, varilla: 1 },
  {
    t: 'Cada varilla es un lugar: la de la derecha son las unidades (U) y la de su izquierda las decenas (D). Forma el 12: 1 en las decenas y 2 en las unidades.',
    meta: 12,
    varilla: 0,
  },
  {
    t: '¡Ya sabes usar el soroban! Para leerlo, mira varilla por varilla, de izquierda a derecha.',
    fin: true,
  },
]

export function TutorialAbaco({ onListo, hablar }) {
  const [paso, setPaso] = useState(0)
  const [estado, setEstado] = useState(() => ponerNumero(0, 2))
  const p = PASOS_TUTORIAL[paso]
  const valor = valorDe(estado)
  const logrado = p.meta === undefined || valor === p.meta
  const siguiente = () => {
    if (p.fin) return onListo()
    setPaso(paso + 1)
  }
  return (
    <section className="ab-tutorial" aria-label="Cómo se usa el ábaco">
      <div className="ab-tut-cabeza">
        <b>¿Cómo se usa el ábaco?</b>
        <span>
          Paso {paso + 1} de {PASOS_TUTORIAL.length}
        </span>
      </div>
      <div className="ab-tut-puntos" aria-hidden="true">
        {PASOS_TUTORIAL.map((_, k) => (
          <i key={k} className={k < paso ? 'hecho' : k === paso ? 'ahora' : ''} />
        ))}
      </div>
      <p className="ab-tut-texto">
        {p.t}{' '}
        {hablar ? (
          <button type="button" className="enlace" onClick={() => hablar(p.t)}>
            🔊 Escuchar
          </button>
        ) : null}
      </p>
      <Soroban
        estado={estado}
        conDigitos
        verViga={Boolean(p.viga)}
        resaltar={p.meta !== undefined && !logrado ? p.varilla : null}
        dedo={p.meta !== undefined && !logrado ? dedoHacia(estado, p.meta) : null}
        explicar
        onMover={(k, cambio) =>
          setEstado((e) => e.map((x, j) => (j === k ? { ...x, ...cambio } : x)))
        }
      />
      <div className={`ab-tut-estado ${p.meta !== undefined ? (logrado ? 'ok' : '') : ''}`}>
        {p.meta === undefined
          ? null
          : logrado
            ? `¡Eso es! El ábaco marca ${valor}.`
            : `El ábaco marca ${valor}. Tienes que formar el ${p.meta}.`}
      </div>
      <div className="ab-tut-botones">
        {paso > 0 && !p.fin ? (
          <button type="button" className="enlace" onClick={() => setPaso(paso - 1)}>
            ‹ Atrás
          </button>
        ) : (
          <button type="button" className="enlace" onClick={onListo}>
            Saltar
          </button>
        )}
        <button type="button" className="jugar" disabled={!logrado} onClick={siguiente}>
          {p.fin ? '¡A jugar!' : 'Siguiente ›'}
        </button>
      </div>
    </section>
  )
}
