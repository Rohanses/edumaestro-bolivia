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
import {
  armarPruebaTema,
  claveTema,
  contarMedallas,
  guardarMedalla,
  medallaDe,
  medallaDelTema,
} from '../../lib/juegosFamilia/pruebaTema.js'
import PruebaTema, { SelloMedalla } from './PruebaTema.jsx'
import { anotarPrueba } from '../../lib/juegosFamilia/semanaFamilia.js'
import {
  DIFICULTADES,
  dificultadPosible,
  nivelConDificultad,
  ESCALON,
} from '../../lib/juegosFamilia/escalera.js'

// Que el niño elija (31-12-2026): la dificultad se recuerda en este celular.
const claveDif = (hijoId) => `familia-dificultad:${hijoId}`
function leerDificultad(hijoId) {
  try {
    const d = localStorage.getItem(claveDif(hijoId))
    return DIFICULTADES[d] ? d : 'normal'
  } catch {
    return 'normal'
  }
}
// Los juegos del camino (Matemática y Lenguaje) tienen escalones; los del
// patio, de hablar o de ciencias se juegan igual en cualquier dificultad.
const conEscalones = (j) => j.aprendizaje && !j.patio && !j.voz && !j.ciencia && !j.explorador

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
export default function Cartilla({
  hijo,
  hoy,
  vista,
  onVista,
  bloqueado,
  onJugar,
  onVolver,
  conDificultad = false,
  nivelDe = null,
}) {
  const [dificultad, setDificultadEstado] = useState(() => leerDificultad(hijo.id))
  const elegirDificultad = (d) => {
    setDificultadEstado(d)
    try {
      localStorage.setItem(claveDif(hijo.id), d)
    } catch {
      /* sin almacenamiento: vale para esta vez */
    }
  }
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
  // La prueba del tema (medalla por saber, 30-12-2026): sólo se arma la del
  // tema abierto, para saber si junta preguntas.
  const [prueba, setPrueba] = useState(null)
  const temaAbierto = delTri.find((t) => t.n === abierto) ?? null
  const hayPrueba = useMemo(
    () => (temaAbierto ? Boolean(armarPruebaTema(temaAbierto, grado, nivel)) : false),
    // eslint-disable-next-line react-hooks/exhaustive-deps
    [temaAbierto?.n, area, grado, nivel],
  )
  if (!tieneCartilla(grado, nivel)) return null
  const claveDe = (t) => claveTema(nivel, grado, area, t)
  // La cartilla suele estar bajada hasta el tema: sin esto la prueba abre a media pantalla.
  const empezarPrueba = (t) => {
    setPrueba({ tema: t, preguntas: armarPruebaTema(t, grado, nivel), vez: Date.now() })
    window.scrollTo?.(0, 0)
  }

  if (prueba?.preguntas)
    return (
      <PruebaTema
        key={prueba.vez}
        tema={prueba.tema}
        preguntas={prueba.preguntas}
        mejor={medallaDelTema(jugados, claveDe(prueba.tema))}
        onTerminar={(aciertos, total) => {
          const medalla = medallaDe(aciertos, total)
          guardarMedalla(hijo.id, claveDe(prueba.tema), medalla)
          // Para «La semana de…»: el puntaje y dónde está el tema, para volver a él.
          anotarPrueba(hijo.id, {
            clave: claveDe(prueba.tema),
            tema: prueba.tema.titulo,
            aciertos,
            total,
            medalla: medalla?.id,
            vista: { area, tri, abierto: prueba.tema.n },
          })
          setJugados(leerJugados(hijo.id))
        }}
        onOtra={() => empezarPrueba(prueba.tema)}
        onSalir={() => setPrueba(null)}
      />
    )
  const saber = contarMedallas(hijo.id, jugados)
  const conSaber = saber.oro + saber.plata + saber.bronce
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

      {conSaber ? (
        <p className="ca-saber-resumen" aria-label="Medallas por saber">
          <span>🥇 {saber.oro}</span>
          <span>🥈 {saber.plata}</span>
          <span>🥉 {saber.bronce}</span>
        </p>
      ) : null}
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
          const sabe = medallaDelTema(jugados, claveDe(t))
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
                    {sabe ? (
                      <i
                        className="ca-saber"
                        aria-label={`Medalla de ${sabe.nombre.toLowerCase()}`}
                      >
                        {' '}
                        · {sabe.id === 'oro' ? '🥇' : sabe.id === 'plata' ? '🥈' : '🥉'}
                      </i>
                    ) : null}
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
                  {conDificultad && listos.some(conEscalones) ? (
                    <div className="ca-dificultad" role="group" aria-label="¿Cómo lo quieres hoy?">
                      <small>¿Cómo lo quieres hoy?</small>
                      <div>
                        {Object.entries(DIFICULTADES).map(([k, d]) => (
                          <button
                            key={k}
                            type="button"
                            aria-pressed={dificultad === k}
                            className={dificultad === k ? 'sel' : ''}
                            onClick={() => elegirDificultad(k)}
                          >
                            {d.emoji} {d.nombre}
                          </button>
                        ))}
                      </div>
                      <p>
                        {dificultad === 'normal'
                          ? 'En su escalón: es la que lo hace subir.'
                          : dificultad === 'facil'
                            ? 'Un escalón más abajo, para practicar sin presión. No cambia su escalera.'
                            : 'Un escalón más arriba. Si gana 5 de 6 solo, ¡sube a ese escalón!'}
                      </p>
                    </div>
                  ) : null}
                  {listos.length ? (
                    <>
                      {' '}
                      <small className="ca-elige">
                        Elige tu reto:{' '}
                        {listos.length === 1
                          ? 'este juego'
                          : `cualquiera de los ${listos.length}, en el orden que quieras`}
                      </small>
                      <div className="ca-juegos">
                        {listos.map((j) => {
                          const hecho = jugados.has(j.clave)
                          const candado = bloqueado(j)
                          return (
                            <button
                              key={j.clave}
                              type="button"
                              className={`ca-juego ${hecho ? 'hecho' : ''}`}
                              onClick={() =>
                                onJugar(
                                  j,
                                  t,
                                  conDificultad && conEscalones(j) && dificultad !== 'normal'
                                    ? dificultad
                                    : null,
                                )
                              }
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
                              <span>
                                {j.nombre}
                                {conDificultad && conEscalones(j) && nivelDe ? (
                                  <DificultadDe
                                    nivel={nivelDe(j.aprendizaje)}
                                    dificultad={dificultad}
                                  />
                                ) : null}
                              </span>
                              <b
                                aria-label={hecho ? 'Ya jugado' : candado ? 'Con el Pase' : 'Jugar'}
                              >
                                {hecho ? '✓' : candado ? '🔒' : '▶'}
                              </b>
                            </button>
                          )
                        })}
                      </div>
                    </>
                  ) : null}
                  {abiertoEste && hayPrueba && !t.lectura ? (
                    <div className="ca-prueba-caja">
                      <div className="ca-prueba">
                        {sabe ? (
                          <SelloMedalla id={sabe.id} />
                        ) : (
                          <Ic n={ICONO.medalla} className="grande" />
                        )}
                        <div>
                          <strong>Prueba del tema</strong>
                          <small>
                            {sabe
                              ? `Ya tienes ${sabe.nombre.toLowerCase()}. ${sabe.id === 'oro' ? '¡Lo sabes todo!' : '¿Vas por más?'}`
                              : '10 preguntas: bronce con 6, plata con 8, oro con 10.'}
                          </small>
                        </div>
                      </div>
                      <button
                        type="button"
                        className="ca-prueba-boton"
                        disabled={!av.medalla}
                        onClick={() => empezarPrueba(t)}
                      >
                        {av.medalla
                          ? sabe
                            ? 'Hacer la prueba otra vez'
                            : 'Hacer la prueba'
                          : `Se abre al jugar los ${av.total} juegos`}
                      </button>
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

/** En qué escalón se juega con la dificultad elegida (o por qué no cambia). */
function DificultadDe({ nivel, dificultad }) {
  if (dificultad === 'normal') return null
  if (!dificultadPosible(nivel, dificultad))
    return (
      <small className="ca-dif-nota">
        {dificultad === 'facil' ? 'Ya es lo más fácil' : 'Ya está en lo más alto'}
      </small>
    )
  return <small className="ca-dif-nota">{ESCALON[nivelConDificultad(nivel, dificultad)]}</small>
}
