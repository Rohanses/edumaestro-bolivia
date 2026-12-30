import { useEffect, useMemo, useState } from 'react'
import { ICONO, img3d } from '../../lib/juegosFamilia/imagenes3d.js'
import { MATERIAS_CARTILLA, leerJugados, tieneCartilla } from '../../lib/juegosFamilia/cartilla.js'
import {
  marcarSaludo,
  materiasDelBuho,
  medallasDelTrimestre,
  preguntaDelBuho,
  saludoDeHora,
  sigueDondeQuedaste,
  yaSaludoHoy,
} from '../../lib/juegosFamilia/buhoSaluda.js'
import { decir, sonidoPrendido } from './chiquitoVoz.js'
import './buhoSaluda.css'

const BUHO = '/familia/3d/cosas/buho.webp'
const Ic = ({ n, className = '' }) => (
  <img className={`ic3d ${className}`} src={img3d(n)} alt="" loading="lazy" />
)
const Icono = ({ m }) =>
  m.icono ? (
    <Ic n={m.icono} className="bs-ic" />
  ) : (
    <i className="bs-emoji" aria-hidden="true">
      {m.emoji}
    </i>
  )

/**
 * El búho saluda (maqueta «Main» del 30-12-2026): flota arriba de la pantalla
 * del niño, lo saluda por su nombre en voz alta y le pregunta qué materia vio
 * hoy. Cada materia abre la cartilla en el tema que toca.
 */
export default function BuhoSaluda({ hijo, hoy, onMateria, onCartilla, onSeguir }) {
  const grado = Number(hijo.grado)
  const nivel = hijo.nivel === 'Secundaria' ? 'Secundaria' : 'Primaria'
  const [jugados] = useState(() => leerJugados(hijo.id))
  const [noSe, setNoSe] = useState(false)
  const hola = `¡${saludoDeHora(new Date().getHours())}${hijo.apodo ? `, ${hijo.apodo}` : ''}!`
  const pregunta = preguntaDelBuho(hoy, nivel)
  const { primero, otras } = useMemo(() => materiasDelBuho(grado, nivel), [grado, nivel])
  const sigue = useMemo(
    () => sigueDondeQuedaste(grado, nivel, hoy, jugados),
    [grado, nivel, hoy, jugados],
  )
  const med = useMemo(
    () => medallasDelTrimestre(grado, nivel, hoy, jugados),
    [grado, nivel, hoy, jugados],
  )
  const respuesta = sigue
    ? `No pasa nada. Sigamos con «${sigue.tema.titulo}», que lo dejaste a medias.`
    : 'No pasa nada. Pregúntale mañana a tu profe, y hoy elige la que más te guste.'

  useEffect(() => {
    if (yaSaludoHoy(hijo.id, hoy) || !sonidoPrendido()) return
    const t = setTimeout(() => {
      decir(`${hola} ${pregunta}`)
      marcarSaludo(hijo.id, hoy)
    }, 600)
    return () => clearTimeout(t)
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [hijo.id, hoy])

  if (!tieneCartilla(grado, nivel) || !primero.length) return null
  const marcas = Math.min(med.ganadas, 6)
  return (
    <section className="buho-saluda" aria-label="El búho te saluda">
      {sigue ? (
        <button type="button" className="bs-sigue" onClick={() => onSeguir(sigue)}>
          <Ic n={ICONO.libro} className="bs-ic" />
          <span>
            <small>Sigue donde quedaste</small>
            <b>
              {sigue.tema.titulo} · {sigue.hechos} de {sigue.total}
            </b>
          </span>
          <i aria-hidden="true">›</i>
        </button>
      ) : null}

      <div className="bs-buho">
        <img src={BUHO} alt="El búho de CHISPAS" className="bs-flota" />
        <div className="bs-globos">
          <p className="bs-globo">{hola}</p>
          <p className="bs-globo bs-tarde">
            {noSe ? respuesta : pregunta}
            <button
              type="button"
              className="bs-oir"
              aria-label="Oír al búho"
              onClick={() => decir(noSe ? respuesta : `${hola} ${pregunta}`)}
            >
              🔊
            </button>
          </p>
        </div>
      </div>

      <div className="bs-materias">
        {primero.map((k) => (
          <button
            key={k}
            type="button"
            className={`bs-materia bs-${k}`}
            onClick={() => onMateria(k)}
          >
            <Icono m={MATERIAS_CARTILLA[k]} />
            {MATERIAS_CARTILLA[k].nombre}
          </button>
        ))}
        {otras.length ? (
          <button type="button" className="bs-materia bs-otra" onClick={() => onCartilla()}>
            <Ic n={ICONO.libro} className="bs-ic" />
            Otra materia
          </button>
        ) : null}
      </div>
      <button
        type="button"
        className="bs-nose"
        onClick={() => {
          if (noSe && sigue) return onSeguir(sigue)
          setNoSe(true)
          if (sonidoPrendido()) decir(respuesta)
        }}
      >
        {noSe && sigue ? `Seguir con «${sigue.tema.titulo}»` : 'No me acuerdo'}
      </button>

      {med.total ? (
        <button type="button" className="bs-medallas" onClick={() => onCartilla()}>
          <span className="bs-med-cab">
            <b>Mis medallas del trimestre</b>
            <small>
              {med.ganadas} de {med.total}
            </small>
          </span>
          <span className="bs-med-fila" aria-hidden="true">
            {Array.from({ length: 6 }, (_, i) => (
              <span key={i} className={`bs-med ${i < marcas ? 'si' : ''}`}>
                <Ic n={ICONO.medalla} />
              </span>
            ))}
          </span>
        </button>
      ) : null}
    </section>
  )
}
