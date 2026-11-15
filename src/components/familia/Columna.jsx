import { useMemo, useState } from 'react'
import {
  SIGNO,
  armar,
  armarDelCuaderno,
  casillaBien,
  comoEmpezar,
  lugar,
  porQue,
  primeraMal,
  signosDe,
  todoBien,
  totalColumna,
} from '../../lib/juegosFamilia/columna.js'
import './columna.css'

const NOMBRE_OP = { '+': '➕ Sumar', '-': '➖ Restar', '×': '✖️ Multiplicar' }

/**
 * La cuenta en columna, como en el cuaderno (maqueta aprobada por el dueño el
 * 15-11-2026). El niño toca una casilla y escribe con las teclas; la fila de
 * arriba es para lo que lleva y, en la resta, se toca una cifra para prestar.
 * Lo que lleva y lo que presta son ayudas suyas: sólo se revisa el resultado.
 *
 * porColumna: en los primeros escalones revisa cada columna al escribirla; en
 * el último sólo al final, como en una prueba.
 * Al terminar: onFin({ fallos, vio }) — vio = miró la respuesta.
 */
export default function Columna({ cuenta, porColumna = true, pistaOp, onFin }) {
  const c = useMemo(() => armar(cuenta.nums, cuenta.op), [cuenta.nums, cuenta.op])
  const [opOk, setOpOk] = useState(!cuenta.elegir)
  const [res, setRes] = useState(() => Array(c.n).fill(null))
  const [lleva, setLleva] = useState(() => Array(c.n).fill(null))
  const [arriba, setArriba] = useState(() => c.filas[0].slice())
  const [presto, setPresto] = useState(() => Array(c.n).fill(false))
  const [estado, setEstado] = useState(() => Array(c.n).fill(''))
  const [activa, setActiva] = useState({ fila: 'res', i: c.n - 1 })
  const [fallos, setFallos] = useState(0)
  const [fin, setFin] = useState(false)
  const [msg, setMsg] = useState(() => ({
    t: cuenta.elegir ? '¿Qué cuenta tienes que hacer? Elige el signo.' : comoEmpezar(c),
    tipo: '',
  }))
  const conLleva = c.op !== '-'

  const terminar = (vio, f = fallos) => {
    setFin(true)
    setActiva({ fila: '', i: -1 })
    setTimeout(() => onFin({ fallos: f, vio }), vio ? 0 : 700)
  }

  const elegirOp = (op) => {
    if (op === cuenta.op) {
      setOpOk(true)
      setMsg({ t: `¡Eso es! ${comoEmpezar(c)}`, tipo: 'bien' })
      return
    }
    setFallos((f) => f + 1)
    setMsg({ t: pistaOp || 'Lee otra vez el problema: ¿junta o quita?', tipo: 'mal' })
  }

  // Prestar: la cifra tocada baja 1 y la de su derecha recibe 10.
  const prestar = (i) => {
    if (fin || i >= c.n - 1 || !(arriba[i] > 0)) return
    setArriba((a) => Object.assign([...a], { [i]: a[i] - 1, [i + 1]: (a[i + 1] ?? 0) + 10 }))
    setPresto((p) => Object.assign([...p], { [i]: true }))
    setMsg({
      t: `Prestaste 1: arriba queda ${arriba[i] - 1} y al lado hay ${(arriba[i + 1] ?? 0) + 10}.`,
      tipo: '',
    })
  }

  const escribir = (d) => {
    if (fin || !opOk || activa.i < 0) return
    const { fila, i } = activa
    if (fila === 'lleva') {
      setLleva((l) => Object.assign([...l], { [i]: d }))
      setActiva({ fila: 'res', i })
      return
    }
    const nuevo = Object.assign([...res], { [i]: d })
    setRes(nuevo)
    if (!porColumna) {
      setEstado((s) => Object.assign([...s], { [i]: '' }))
      if (i > 0) setActiva({ fila: 'res', i: i - 1 })
      return
    }
    if (!casillaBien(c, i, d)) {
      setEstado((s) => Object.assign([...s], { [i]: 'mal' }))
      setFallos((f) => f + 1)
      setMsg({ t: porQue(c, i), tipo: 'mal' })
      return
    }
    setEstado((s) => Object.assign([...s], { [i]: 'bien' }))
    if (todoBien(c, nuevo)) {
      setMsg({
        t: `¡Muy bien! ${c.nums.join(` ${SIGNO[c.op]} `)} = ${c.r}. Lo resolviste tú.`,
        tipo: 'bien',
      })
      return terminar(false)
    }
    const sig = i - 1
    const t = totalColumna(c, i)
    if (conLleva && t >= 10 && sig >= 0) {
      setActiva({ fila: 'lleva', i: sig })
      setMsg({
        t: `¡Bien! ${t}: escribes ${t % 10} y llevas ${Math.floor(t / 10)}. Anótalo arriba.`,
        tipo: 'bien',
      })
    } else {
      setActiva({ fila: 'res', i: sig })
      setMsg({ t: `¡Bien! Ahora las ${lugar(c, sig)}.`, tipo: 'bien' })
    }
  }

  const borrar = () => {
    if (fin || activa.i < 0) return
    const { fila, i } = activa
    if (fila === 'lleva') return setLleva((l) => Object.assign([...l], { [i]: null }))
    setRes((r) => Object.assign([...r], { [i]: null }))
    setEstado((s) => Object.assign([...s], { [i]: '' }))
  }

  const revisar = () => {
    if (fin) return
    if (todoBien(c, res)) {
      setEstado(Array(c.n).fill('bien'))
      setMsg({
        t: `¡Muy bien! ${c.nums.join(` ${SIGNO[c.op]} `)} = ${c.r}.`,
        tipo: 'bien',
      })
      return terminar(false)
    }
    const i = primeraMal(c, res)
    setEstado(res.map((v, k) => (casillaBien(c, k, v) ? '' : 'mal')))
    setFallos((f) => f + 1)
    setActiva({ fila: 'res', i })
    setMsg({ t: porQue(c, i), tipo: 'mal' })
  }

  const verComo = () => {
    setRes(c.R.slice())
    setEstado(c.R.map(() => 'visto'))
    setMsg({
      t: `Así queda: ${c.nums.join(` ${SIGNO[c.op]} `)} = ${c.r}. Mira columna por columna y la próxima la haces tú.`,
      tipo: 'pista',
    })
    terminar(true)
  }

  if (!opOk)
    return (
      <div className="columna">
        <div className="co-signos" role="group" aria-label="¿Qué cuenta haces?">
          {signosDe(cuenta.op).map((op) => (
            <button key={op} type="button" className="co-signo" onClick={() => elegirOp(op)}>
              {NOMBRE_OP[op]}
            </button>
          ))}
        </div>
        <p className={`co-msg ${msg.tipo}`} aria-live="polite">
          {msg.t}
        </p>
      </div>
    )

  const fila = (cont, k) => (
    <div className="co-fila" key={k}>
      {cont}
    </div>
  )
  return (
    <div className="columna" style={{ '--n': c.n }}>
      <div className="co-cuenta" aria-label="Cuenta en columna">
        {conLleva
          ? fila(
              [
                <span key="s" className="co-signo-col" />,
                ...c.R.map((_, i) =>
                  i === c.n - 1 ? (
                    <span key={i} className="co-lleva vacio" />
                  ) : (
                    <button
                      key={i}
                      type="button"
                      className={`co-lleva ${activa.fila === 'lleva' && activa.i === i ? 'activa' : ''}`}
                      aria-label={`Lo que llevas a las ${lugar(c, i)}`}
                      disabled={fin}
                      onClick={() => setActiva({ fila: 'lleva', i })}
                    >
                      {lleva[i] ?? ''}
                    </button>
                  ),
                ),
              ],
              'll',
            )
          : null}
        {c.filas.map((f, k) =>
          fila(
            [
              <span key="s" className="co-signo-col">
                {k === c.filas.length - 1 ? SIGNO[c.op] : ''}
              </span>,
              ...f.map((d, i) => {
                if (c.op === '-' && k === 0 && d != null) {
                  const cambio = arriba[i] !== d
                  return i < c.n - 1 && arriba[i] > 0 && !fin ? (
                    <button
                      key={i}
                      type="button"
                      className={`co-dig toca ${presto[i] ? 'tachado' : ''}`}
                      aria-label={`Prestar de ${arriba[i]}`}
                      onClick={() => prestar(i)}
                    >
                      {d}
                      {cambio ? <span className="co-nuevo">{arriba[i]}</span> : null}
                    </button>
                  ) : (
                    <span key={i} className={`co-dig ${presto[i] ? 'tachado' : ''}`}>
                      {d}
                      {cambio ? <span className="co-nuevo">{arriba[i]}</span> : null}
                    </span>
                  )
                }
                return (
                  <span key={i} className="co-dig">
                    {d ?? ''}
                  </span>
                )
              }),
            ],
            k,
          ),
        )}
        <div className="co-raya" />
        {fila(
          [
            <span key="s" className="co-signo-col" />,
            ...res.map((v, i) => (
              <button
                key={i}
                type="button"
                className={`co-celda ${estado[i]} ${activa.fila === 'res' && activa.i === i ? 'activa' : ''}`}
                aria-label={`Resultado, ${lugar(c, i)}`}
                disabled={fin}
                onClick={() => setActiva({ fila: 'res', i })}
              >
                {v ?? ''}
              </button>
            )),
          ],
          'r',
        )}
      </div>
      {fin ? null : (
        <>
          <div className="co-teclado" role="group" aria-label="Teclado">
            {[1, 2, 3, 4, 5, 6, 7, 8, 9, 0].map((d) => (
              <button key={d} type="button" className="co-tecla" onClick={() => escribir(d)}>
                {d}
              </button>
            ))}
          </div>
          <div className="co-acciones">
            <button type="button" className="co-btn sec" onClick={borrar}>
              ⌫ Borrar
            </button>
            {fallos >= 3 ? (
              <button type="button" className="co-btn sec" onClick={verComo}>
                Ver cómo es
              </button>
            ) : null}
            {porColumna ? null : (
              <button type="button" className="co-btn prim" onClick={revisar}>
                Revisar
              </button>
            )}
          </div>
        </>
      )}
      <p className={`co-msg ${msg.tipo}`} aria-live="polite">
        {msg.t}
      </p>
    </div>
  )
}

/**
 * El cuaderno de cuentas (dueño, 15-11-2026: la columna «en todo el espacio
 * familiar»). En cualquier pregunta de matemática el niño puede abrirlo,
 * escribir él mismo los dos números y el signo, y resolver la cuenta en
 * columna con la revisión de siempre. No responde la pregunta ni cuenta como
 * ayuda: es su hoja de cálculo, como el cuaderno al lado del celular.
 */
export function CuadernoCuentas({ titulo = '✏️ Hacer una cuenta en columna' }) {
  const [abierto, setAbierto] = useState(false)
  const [a, setA] = useState('')
  const [b, setB] = useState('')
  const [op, setOp] = useState('+')
  const [cuenta, setCuenta] = useState(null)
  const [error, setError] = useState('')
  const [vez, setVez] = useState(0)
  if (!abierto)
    return (
      <button type="button" className="cuaderno-abrir" onClick={() => setAbierto(true)}>
        {titulo}
      </button>
    )
  const empezar = () => {
    const r = armarDelCuaderno(a.trim(), op, b.trim())
    if (r.error) return setError(r.error)
    setError('')
    setCuenta(r.cuenta)
    setVez((v) => v + 1)
  }
  const otra = () => {
    setCuenta(null)
    setA('')
    setB('')
  }
  return (
    <div className="cuaderno-cuentas" role="group" aria-label="Cuaderno de cuentas">
      <div className="cc-cabeza">
        <b>✏️ Mi cuaderno de cuentas</b>
        <button
          type="button"
          className="cc-cerrar"
          aria-label="Cerrar el cuaderno"
          onClick={() => setAbierto(false)}
        >
          ✕
        </button>
      </div>
      {cuenta ? (
        <>
          <Columna key={vez} cuenta={cuenta} onFin={() => {}} />
          <button type="button" className="cc-otra" onClick={otra}>
            Hacer otra cuenta
          </button>
        </>
      ) : (
        <>
          <p className="cc-ayuda">Escribe los números de tu cuenta y elige el signo.</p>
          <div className="cc-armar">
            <input
              inputMode="numeric"
              aria-label="Número de arriba"
              value={a}
              maxLength={6}
              onChange={(ev) => setA(ev.target.value.replace(/\D/g, ''))}
            />
            <div className="cc-signos" role="group" aria-label="Signo">
              {['+', '-', '×'].map((s) => (
                <button key={s} type="button" aria-pressed={op === s} onClick={() => setOp(s)}>
                  {SIGNO[s]}
                </button>
              ))}
            </div>
            <input
              inputMode="numeric"
              aria-label="Número de abajo"
              value={b}
              maxLength={6}
              onChange={(ev) => setB(ev.target.value.replace(/\D/g, ''))}
            />
          </div>
          {error ? <p className="cc-error">{error}</p> : null}
          <button type="button" className="cc-hacer" onClick={empezar}>
            Ponerla en columna ›
          </button>
        </>
      )}
    </div>
  )
}
