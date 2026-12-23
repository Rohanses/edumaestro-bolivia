import { useEffect, useMemo, useState } from 'react'
import { ICONO, img3d } from '../../lib/juegosFamilia/imagenes3d.js'
import {
  avanceTema,
  materiasDe,
  leerJugados,
  temasDe,
  tieneCartilla,
  trimestreDe,
} from '../../lib/juegosFamilia/cartilla.js'
import { sincronizarJugados } from '../../lib/juegosFamilia/progreso.js'

const Ic = ({ n, className = '' }) => (
  <img className={`ic3d ${className}`} src={img3d(n)} alt="" loading="lazy" />
)
const TRI = ['1.er trimestre', '2.º trimestre', '3.er trimestre']

/**
 * La cartilla (dueño, 19-12-2026): los juegos de 1.° a 3.° ordenados por
 * materia, trimestre y tema, como el texto de la escuela. Cada juego abre el
 * mismo juego de siempre: avance, chispas y escalera no cambian.
 *
 * `vista` ({ area, tri, abierto }) la guarda la pantalla de arriba: al volver
 * de un juego, la cartilla sigue en el mismo tema.
 */
export default function Cartilla({ hijo, hoy, vista, onVista, bloqueado, onJugar, onVolver }) {
  const grado = Number(hijo.grado)
  const nivel = hijo.nivel === 'Secundaria' ? 'Secundaria' : 'Primaria'
  const sec = nivel === 'Secundaria'
  const materias = materiasDe(grado, nivel)
  const ahora = trimestreDe(hoy)
  const area = vista?.area && materias[vista.area] ? vista.area : sec ? 'lyc' : 'mat'
  const tri = vista?.tri ?? ahora
  const [jugados, setJugados] = useState(() => leerJugados(hijo.id))
  // Lo de la cuenta se suma a lo de este celular (medallas jugadas en otro equipo).
  useEffect(() => {
    let vivo = true
    sincronizarJugados(hijo.id)
      .then((s) => {
        if (vivo && s) setJugados(s)
      })
      .catch(() => {})
    return () => {
      vivo = false
    }
  }, [hijo.id])
  const temas = useMemo(() => temasDe(grado, area, nivel), [grado, area, nivel])
  const delTri = temas[tri - 1] ?? []
  const avances = delTri.map((t) => avanceTema(t, jugados))
  // Abierto: el que eligió, o el primer tema del trimestre sin su medalla.
  const primeroSinMedalla = delTri[avances.findIndex((a) => !a.medalla)]?.n ?? delTri[0]?.n
  const abierto = vista?.abierto !== undefined ? vista.abierto : primeroSinMedalla
  const cambiar = (x) => onVista({ area, tri, abierto: vista?.abierto, ...x })
  if (!tieneCartilla(grado, nivel)) return null
  const medallas = temas.flat().filter((t) => avanceTema(t, jugados).medalla).length

  return (
    <section className="cartilla" aria-label="Mi cartilla">
      <button type="button" className="ca-volver" onClick={onVolver}>
        ← Volver
      </button>
      <header className="ca-cabeza">
        <Ic n={ICONO.libro} className="grande" />
        <div>
          <h2>Mi cartilla</h2>
          <p>
            {grado}.° de {nivel} · los temas {sec ? 'del colegio' : 'de la escuela'}, con sus juegos
          </p>
        </div>
        <span className="ca-medallas" title="Temas con medalla">
          <Ic n={ICONO.medalla} /> {medallas}
        </span>
      </header>

      <div className="ca-pestanas" role="tablist" aria-label="Materia">
        {Object.entries(materias).map(([k, m]) => (
          <button
            key={k}
            type="button"
            role="tab"
            aria-selected={area === k}
            className={`ca-materia ca-${k} ${area === k ? 'sel' : ''}`}
            onClick={() => cambiar({ area: k, abierto: undefined })}
          >
            {m.icono ? (
              <Ic n={m.icono} />
            ) : (
              <i className="ca-emoji-tab" aria-hidden="true">
                {m.emoji}
              </i>
            )}{' '}
            {m.nombre}
          </button>
        ))}
      </div>

      <div className="ca-tris" role="tablist" aria-label="Trimestre">
        {TRI.map((t, i) => (
          <button
            key={t}
            type="button"
            role="tab"
            aria-selected={tri === i + 1}
            className={tri === i + 1 ? 'sel' : ''}
            onClick={() => cambiar({ tri: i + 1, abierto: undefined })}
          >
            {t}
            {ahora === i + 1 ? <small>ahora</small> : null}
          </button>
        ))}
      </div>

      <ol className="ca-temas">
        {delTri.map((t, i) => {
          const av = avances[i]
          const abiertoEste = abierto === t.n
          const listos = t.juegos.filter((j) => !j.pronto)
          const pronto = t.juegos.filter((j) => j.pronto)
          return (
            <li key={t.n} className={`ca-tema ${av.medalla ? 'con-medalla' : ''}`}>
              <button
                type="button"
                className="ca-tema-cabeza"
                aria-expanded={abiertoEste}
                onClick={() => cambiar({ abierto: abiertoEste ? null : t.n })}
              >
                <span className="ca-num">{av.medalla ? <Ic n={ICONO.medalla} /> : t.n}</span>
                <span className="ca-tema-txt">
                  <small>Tema {t.n}</small>
                  <strong>{t.titulo}</strong>
                  <span>
                    {t.lectura
                      ? '📖 Lectura en familia'
                      : listos.length
                        ? `${av.hechos} de ${av.total} ${av.total === 1 ? 'juego' : 'juegos'}${av.medalla ? ' · ¡medalla!' : ''}`
                        : 'Juegos nuevos muy pronto'}
                  </span>
                </span>
                <span className="ca-flecha" aria-hidden="true">
                  {abiertoEste ? '▾' : '›'}
                </span>
              </button>
              {abiertoEste ? (
                <div className="ca-tema-cuerpo">
                  <p className="ca-sub">{t.sub}</p>
                  {t.lectura ? <p className="ca-lectura">{t.lectura}</p> : null}
                  {listos.length ? (
                    <div className="ca-juegos">
                      {listos.map((j) => {
                        const hecho = jugados.has(j.clave)
                        const candado = bloqueado(j)
                        return (
                          <button
                            key={j.clave}
                            type="button"
                            className={`ca-juego ${hecho ? 'hecho' : ''}`}
                            onClick={() => onJugar(j, t)}
                          >
                            {j.imagen ? (
                              <img src={j.imagen} alt="" loading="lazy" />
                            ) : j.emoji ? (
                              <i className="ca-emoji" aria-hidden="true">
                                {j.emoji}
                              </i>
                            ) : (
                              <Ic n={ICONO.jugar} />
                            )}
                            <span>{j.nombre}</span>
                            <b aria-label={hecho ? 'Ya jugado' : candado ? 'Con el Pase' : 'Jugar'}>
                              {hecho ? '✓' : candado ? '🔒' : '▶'}
                            </b>
                          </button>
                        )
                      })}
                    </div>
                  ) : null}
                  {pronto.length ? (
                    <details className="ca-pronto">
                      <summary>
                        ✨ {pronto.length} {pronto.length === 1 ? 'juego nuevo' : 'juegos nuevos'}{' '}
                        muy pronto
                      </summary>
                      <ul>
                        {pronto.map((j) => (
                          <li key={j.nombre}>
                            <b>{j.nombre}:</b> {j.que}
                          </li>
                        ))}
                      </ul>
                    </details>
                  ) : null}
                </div>
              ) : null}
            </li>
          )
        })}
      </ol>
      <p className="ca-nota">
        {sec
          ? `Los temas siguen los Planes y Programas de ${grado}.° de Secundaria. Cada juego suma a la medalla del tema; los de lectura y lógica, también a su camino.`
          : `Los temas siguen los textos del Ministerio de Educación para ${grado}.° de Primaria. ${
              area !== 'mat' && area !== 'cyl'
                ? 'Estos juegos suman a la medalla de cada tema.'
                : 'Cada juego suma al mismo camino de siempre.'
            }`}
      </p>
    </section>
  )
}

/** El botón de la pantalla de inicio que abre la cartilla. */
export function BotonCartilla({ hijo, hoy, onAbrir }) {
  const grado = Number(hijo.grado)
  const nivel = hijo.nivel === 'Secundaria' ? 'Secundaria' : 'Primaria'
  if (!tieneCartilla(grado, nivel)) return null
  const tri = trimestreDe(hoy)
  const n = Object.keys(materiasDe(grado, nivel)).reduce(
    (s, k) => s + (temasDe(grado, k, nivel)[tri - 1]?.length ?? 0),
    0,
  )
  return (
    <button type="button" className="cartilla-boton" onClick={onAbrir}>
      <span className="cb-dibujo" aria-hidden="true">
        <Ic n={ICONO.libro} className="grande" />
      </span>
      <span className="cb-cuerpo">
        <small>Nuevo</small>
        <strong>📚 Mi cartilla</strong>
        <span>
          {TRI[tri - 1]}: {n} temas {nivel === 'Secundaria' ? 'del colegio' : 'de la escuela'}, con
          sus juegos
        </span>
      </span>
      <span className="m-flecha" aria-hidden="true">
        ›
      </span>
    </button>
  )
}
