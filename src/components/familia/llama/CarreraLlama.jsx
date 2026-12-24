import { useEffect, useRef, useState } from 'react'
import { armarRonda } from '../../../lib/juegosFamilia/generadores.js'
import {
  META,
  carreraNueva,
  mensajeFinal,
  responder,
  unSegundo,
} from '../../../lib/juegosFamilia/carreraLlama.js'

/**
 * «Carrera de la llama»: la prueba de Phaser en UN juego de CHISPA. Las
 * preguntas y los botones son HTML de siempre (se leen bien, funcionan con
 * lector de pantalla y con dedos grandes); Phaser sólo dibuja la carrera.
 *
 * Phaser se baja recién al abrir esta pantalla. Si el celular está sin señal
 * y nunca lo bajó, se dice así y se ofrece la carrera de siempre.
 */
export default function CarreraLlama({ onVolver, onCarreraDeSiempre, cargarEscena = cargar }) {
  const lienzo = useRef(null)
  const escena = useRef(null)
  const [estado, setEstado] = useState('cargando')
  const [vez, setVez] = useState(0)
  const [c, setC] = useState(carreraNueva)
  const [preguntas, setPreguntas] = useState(() => armarRonda('mat-3-n-f0', 'L', true))
  const [ultima, setUltima] = useState(null)

  useEffect(() => {
    let vivo = true
    cargarEscena()
      .then(({ crearCarrera }) => {
        if (!vivo || !lienzo.current) return
        escena.current = crearCarrera(lienzo.current)
        setEstado('listo')
      })
      .catch(() => vivo && setEstado('sinSenal'))
    return () => {
      vivo = false
      escena.current?.destruir()
      escena.current = null
    }
  }, [cargarEscena, vez])

  // El reloj corre sólo mientras se juega.
  const jugando = estado === 'listo' && !c.fin
  useEffect(() => {
    if (!jugando) return
    const t = setInterval(() => setC(unSegundo), 1000)
    return () => clearInterval(t)
  }, [jugando])

  const e = preguntas[c.i % preguntas.length]
  const elegir = (o) => {
    if (!jugando) return
    const bien = String(o) === String(e.correcta)
    if (bien) escena.current?.avanzar()
    else escena.current?.tropezar()
    setUltima(bien ? null : `${e.pregunta} → ${e.correcta}`)
    setC((x) => responder(x, bien))
  }
  const otraVez = () => {
    setPreguntas(armarRonda('mat-3-n-f0', 'L', true))
    setC(carreraNueva())
    setUltima(null)
    setEstado('cargando')
    setVez((v) => v + 1)
  }

  if (estado === 'sinSenal')
    return (
      <section className="resultado mx-auto max-w-md px-4 pb-10 pt-6 text-center">
        <h2>La carrera de la llama necesita internet la primera vez</h2>
        <p className="sub">
          Cuando tengas señal se baja una sola vez y después funciona sin internet.
        </p>
        <div className="botones">
          <button type="button" className="jugar" onClick={onCarreraDeSiempre}>
            Jugar la carrera de siempre
          </button>
          <button type="button" className="sec" onClick={onVolver}>
            Volver
          </button>
        </div>
      </section>
    )

  return (
    <section className="juego mx-auto max-w-md px-4 pb-10 pt-4">
      <div className="barra-juego">
        <button type="button" className="salir" onClick={onVolver}>
          ✕ Salir
        </button>
        <span className="reloj" aria-label={`Quedan ${c.restante} segundos`}>
          ⏱ {c.restante} s
        </span>
        <span aria-label={`${c.pasos} de ${META} pasos`}>
          🦙 {c.pasos}/{META}
        </span>
      </div>
      <div
        ref={lienzo}
        className="lienzo-llama"
        style={{ width: '100%', aspectRatio: '360 / 200' }}
      >
        {estado === 'cargando' ? <p className="sub text-center">Preparando la carrera…</p> : null}
      </div>
      {c.fin ? (
        <div className="resultado text-center">
          <h2>{mensajeFinal(c)}</h2>
          <div className="botones">
            <button type="button" className="jugar" onClick={otraVez}>
              Otra carrera
            </button>
            <button type="button" className="sec" onClick={onVolver}>
              Volver
            </button>
          </div>
        </div>
      ) : (
        <>
          <div className="pregunta">{e.pregunta}</div>
          <div className="opciones">
            {e.ops.map((o) => (
              <button
                key={o}
                type="button"
                className="op"
                disabled={!jugando}
                onClick={() => elegir(o)}
              >
                {o}
              </button>
            ))}
          </div>
          {ultima ? <p className="sub text-center">La anterior: {ultima}</p> : null}
        </>
      )}
    </section>
  )
}

const cargar = () => import('./escenaLlama.js')
