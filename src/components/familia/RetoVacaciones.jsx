import { useEffect, useMemo, useState } from 'react'
import { ICONO, img3d } from '../../lib/juegosFamilia/imagenes3d.js'
import { leerJugados } from '../../lib/juegosFamilia/cartilla.js'
import { sincronizarJugados } from '../../lib/juegosFamilia/progreso.js'
import {
  RETO_VACACIONES,
  cursoTerminado,
  diaDeHoy,
  diasHechos,
  empezarDiaReto,
  guardarCursoTerminado,
  planDelReto,
  retoEmpezo,
  retoVisible,
  salirDelReto,
} from '../../lib/juegosFamilia/retoVacaciones.js'
import {
  comparar,
  guardarResultado,
  mensajeParaElProfe,
  pruebaDelReto,
  pruebaQueToca,
  resultadosReto,
  semillaReto,
} from '../../lib/juegosFamilia/pruebaReto.js'
import PruebaTema from './PruebaTema.jsx'
import './retoVacaciones.css'

const BUHO = '/familia/3d/cosas/buho.webp'
const FONDO = '/familia/3d/esc-valle.webp'
const MES = [
  '',
  'enero',
  'febrero',
  'marzo',
  'abril',
  'mayo',
  'junio',
  'julio',
  'agosto',
  'septiembre',
  'octubre',
  'noviembre',
  'diciembre',
]

const Ic = ({ n, className = '' }) => (
  <img className={`ic3d ${className}`} src={img3d(n)} alt="" loading="lazy" />
)
function IconoMateria({ materia }) {
  if (materia?.icono) return <Ic n={materia.icono} className="rv-ic" />
  return (
    <i className="rv-emoji" aria-hidden="true">
      {materia?.emoji ?? '✨'}
    </i>
  )
}

/**
 * La pantalla del reto de vacaciones (lib/juegosFamilia/retoVacaciones.js).
 * Juega con los mismos juegos y la misma `onJugar` de la cartilla: al terminar
 * un juego, la app vuelve a la cartilla, y la pantalla de arriba muestra esta.
 */
export default function RetoVacaciones({ hijo, hoy, bloqueado, onJugar, onVolver, cargarGrado }) {
  const nivel = hijo.nivel === 'Secundaria' ? 'Secundaria' : 'Primaria'
  const [terminado, setTerminado] = useState(() => cursoTerminado(hijo))
  const [jugados, setJugados] = useState(() => leerJugados(hijo.id))
  const [listo, setListo] = useState(0)
  const [elegido, setElegido] = useState(null)
  const [enPrueba, setEnPrueba] = useState(null)

  // Los juegos de ciencias y materias chicas de Primaria se bajan por grado:
  // el reto usa el curso que terminó y el siguiente.
  useEffect(() => {
    if (!cargarGrado) return
    let vivo = true
    Promise.all([cargarGrado(terminado), cargarGrado(terminado + 1)])
      .catch(() => {})
      .then(() => vivo && setListo((x) => x + 1))
    return () => {
      vivo = false
    }
  }, [cargarGrado, terminado])
  useEffect(() => {
    let vivo = true
    sincronizarJugados(hijo.id)
      .then((s) => vivo && s && setJugados(s))
      .catch(() => {})
    return () => {
      vivo = false
    }
  }, [hijo.id])

  // eslint-disable-next-line react-hooks/exhaustive-deps
  const plan = useMemo(() => planDelReto(terminado, nivel), [terminado, nivel, listo])
  const hechos = diasHechos(hijo.id, RETO_VACACIONES, jugados)
  const empezo = retoEmpezo(hoy)
  const conTema = plan.filter((d) => d.tema)
  const nHechos = conTema.filter((d) => hechos.has(d.fecha)).length
  const meta = RETO_VACACIONES.diploma
  const sugerido = diaDeHoy(plan, hoy, hechos)
  const dia = (elegido && plan.find((d) => d.fecha === elegido)) || sugerido
  const adelantoDe = plan.find((d) => d.adelanto)?.grado
  const apodo = hijo.apodo || 'Tu hijo'
  const curso = `${terminado}.° de ${nivel}`

  // La prueba de inicio y de cierre (pruebaReto.js): las mismas 10 preguntas.
  // Se espera a que bajen los juegos del curso, para que entren todas las materias.
  const semilla = semillaReto(hijo.id, terminado, nivel)
  const preguntasReto = useMemo(
    () => (cargarGrado && !listo ? null : pruebaDelReto(plan, nivel, semilla)),
    [plan, nivel, semilla, cargarGrado, listo],
  )
  const resultados = resultadosReto(jugados)
  const toca = preguntasReto
    ? pruebaQueToca({ hoy, resultados, diasHechos: nHechos, totalDias: conTema.length })
    : null
  const comparacion = comparar(resultados.inicio, resultados.cierre, preguntasReto ?? [])

  if (enPrueba && preguntasReto)
    return (
      <section className="reto-vac" aria-label="Prueba del reto de vacaciones">
        <PruebaTema
          tema={{ titulo: 'Reto de vacaciones' }}
          preguntas={preguntasReto}
          titulo={enPrueba === 'inicio' ? 'Prueba de inicio del reto' : 'Prueba de cierre del reto'}
          pie={
            enPrueba === 'inicio'
              ? 'Son 10 preguntas de los temas del mes. El 29 de enero haces las mismas y vemos cuánto aprendiste.'
              : 'Son las mismas 10 preguntas del 4 de enero.'
          }
          onTerminar={(_a, _t, bien) => {
            guardarResultado(hijo.id, enPrueba, bien)
            setJugados(leerJugados(hijo.id))
          }}
          onSalir={() => setEnPrueba(null)}
          renderFin={({ aciertos }) => (
            <FinPruebaReto
              momento={enPrueba}
              aciertos={aciertos}
              total={preguntasReto.length}
              apodo={apodo}
              curso={curso}
              resultados={resultadosReto(leerJugados(hijo.id))}
              preguntas={preguntasReto}
              onSalir={() => setEnPrueba(null)}
            />
          )}
        />
      </section>
    )

  const jugar = (j) => {
    if (!dia?.tema || !empezo || dia.fecha > hoy) return
    empezarDiaReto(hijo.id, dia)
    // Con el curso del día: el juego del patio abre en ese curso y tema, no en
    // el que la ficha tenga ahora (revisión del 30-12-2026).
    onJugar(j, { ...dia.tema, grado: dia.grado })
  }
  const volver = () => {
    salirDelReto()
    onVolver()
  }

  let dice
  if (!empezo)
    dice = `Empieza el lunes 4 de enero: 10 minutos al día, hasta el 29.${adelantoDe ? ` La última semana adelantamos ${adelantoDe}.°.` : ''}`
  else if (nHechos >= meta) dice = `¡Lo lograste! ${nHechos} días hechos: tu diploma ya está listo.`
  else if (dia && hechos.has(dia.fecha) && dia.fecha === hoy)
    dice = '¡Hoy ya está! Mañana te espera otro tema.'
  else
    dice = `10 minutos al día del 4 al 29 de enero.${adelantoDe ? ` La última semana adelantamos ${adelantoDe}.°.` : ''}`

  const principal = dia?.tema?.juegos[0]
  const otros = dia?.tema?.juegos.slice(1, 4) ?? []
  const futuro = dia && dia.fecha > hoy
  const yaHecho = dia && hechos.has(dia.fecha)

  return (
    <section className="reto-vac" aria-label="Reto de vacaciones">
      <button type="button" className="rv-volver" onClick={volver}>
        ← Volver
      </button>
      <header className="rv-cabeza" style={{ backgroundImage: `url(${FONDO})` }}>
        <div className="rv-cabeza-tarjeta">
          <small>
            {apodo} terminó {terminado}.° de {nivel}
          </small>
          <h2>Reto de vacaciones</h2>
          {Number(hijo.grado) > 1 ? (
            <button
              type="button"
              className="rv-curso"
              onClick={() => {
                const anterior = terminado === Number(hijo.grado)
                guardarCursoTerminado(hijo, anterior)
                setTerminado(cursoTerminado(hijo))
                setElegido(null)
              }}
            >
              {terminado === Number(hijo.grado)
                ? `¿Ya lo pasaste de curso? Repasar ${Number(hijo.grado) - 1}.°`
                : `Repasar ${hijo.grado}.° en vez de ${terminado}.°`}
            </button>
          ) : null}
        </div>
      </header>

      <div className="rv-buho">
        <img className="rv-buho-img" src={BUHO} alt="El búho" />
        <p className="rv-globo">{dice}</p>
      </div>

      {toca ? (
        <div className="rv-prueba">
          <div>
            <small>
              {toca === 'inicio' ? 'Antes del día 1 · 5 minutos' : '¡Llegaste al final!'}
            </small>
            <strong>
              {toca === 'inicio'
                ? '¿Cuánto sabes hoy? Prueba de 10 preguntas'
                : 'La misma prueba del 4 de enero: ¿cuánto aprendiste?'}
            </strong>
            <p>
              {toca === 'inicio'
                ? 'Sin reloj y sin pistas. El 29 de enero haces la misma y comparamos.'
                : `Al empezar tuviste ${resultados.inicio?.aciertos ?? '—'} de ${resultados.inicio?.total ?? 10}. ¡Vamos!`}
            </p>
          </div>
          <button type="button" className="rv-jugar" onClick={() => setEnPrueba(toca)}>
            {toca === 'inicio' ? 'Empezar la prueba' : 'Hacer la prueba de cierre'}
          </button>
        </div>
      ) : null}

      {resultados.inicio || resultados.cierre ? (
        <ResultadosReto
          resultados={resultados}
          comparacion={comparacion}
          apodo={apodo}
          curso={curso}
        />
      ) : null}

      <div className="rv-calendario">
        <div className="rv-semana rv-dias-nombre" aria-hidden="true">
          {['Lun', 'Mar', 'Mié', 'Jue', 'Vie'].map((d) => (
            <span key={d}>{d}</span>
          ))}
        </div>
        <ol className="rv-semana">
          {plan.map((d) => {
            const hecho = hechos.has(d.fecha)
            const esHoy = d.fecha === hoy
            const sel = dia?.fecha === d.fecha
            const clase = [
              'rv-dia',
              hecho ? 'hecho' : '',
              esHoy ? 'hoy' : '',
              sel ? 'sel' : '',
              d.adelanto ? 'adelanto' : '',
              !d.tema ? 'vacio' : '',
            ].join(' ')
            return (
              <li key={d.fecha}>
                <button
                  type="button"
                  className={clase}
                  disabled={!d.tema}
                  aria-pressed={sel}
                  aria-label={`${d.largo} ${d.dia}: ${d.materia?.nombre ?? 'sin juego'}${hecho ? ', hecho' : ''}`}
                  onClick={() => setElegido(d.fecha)}
                >
                  <b>{d.dia}</b>
                  {hecho ? (
                    <Ic n="ic-check" className="rv-ic" />
                  ) : (
                    <IconoMateria materia={d.materia} />
                  )}
                  <small>{d.materia?.nombre ?? '—'}</small>
                </button>
              </li>
            )
          })}
        </ol>
      </div>

      {dia?.tema ? (
        <div className={`rv-hoy ${yaHecho ? 'hecho' : ''}`}>
          <div className="rv-hoy-cabeza">
            <IconoMateria materia={dia.materia} />
            <div>
              <small>
                {dia.fecha === hoy ? 'Hoy, ' : ''}
                {dia.largo} {dia.dia} · día {dia.n} de {plan.length}
                {dia.adelanto ? ` · adelanto de ${dia.grado}.°` : ''}
              </small>
              <strong>
                {dia.materia?.nombre}: {dia.tema.titulo}
              </strong>
            </div>
          </div>
          {!empezo || futuro ? (
            <p className="rv-espera">
              Se abre el {dia.largo} {dia.dia} de {MES[Number(dia.fecha.slice(5, 7))]}.
            </p>
          ) : (
            <>
              <button type="button" className="rv-jugar" onClick={() => jugar(principal)}>
                <Ic n={ICONO.jugar} className="rv-ic" />
                {yaHecho ? 'Jugar otra vez' : 'Jugar'} «{principal.nombre}»
                {!RETO_VACACIONES.gratis && bloqueado(principal) ? ' 🔒' : ''}
              </button>
              {otros.length ? (
                <div className="rv-otros">
                  <small>U otro juego del tema:</small>
                  {otros.map((j) => (
                    <button key={j.clave} type="button" onClick={() => jugar(j)}>
                      {j.nombre}
                      {!RETO_VACACIONES.gratis && bloqueado(j) ? ' 🔒' : ''}
                    </button>
                  ))}
                </div>
              ) : null}
            </>
          )}
        </div>
      ) : null}

      <div className="rv-pie">
        <Ic n={ICONO.trofeo} className="rv-trofeo" />
        <div>
          <strong>
            {nHechos} de {conTema.length} días
          </strong>
          <p>
            Con {meta} días hechos gana su diploma de vacaciones. Nada se bloquea: un día que faltó
            se juega después.
            {RETO_VACACIONES.gratis ? ' Gratis para todas las familias.' : ''}
          </p>
          <div className="rv-barra" aria-hidden="true">
            <i style={{ width: `${Math.min(100, (nHechos / meta) * 100)}%` }} />
          </div>
          {nHechos >= meta ? (
            <BotonDiploma hijo={hijo} dias={nHechos} grado={terminado} nivel={nivel} />
          ) : null}
        </div>
      </div>
    </section>
  )
}

/** Las dos pruebas lado a lado y, al terminar, lo que aprendió. */
function ResultadosReto({ resultados, comparacion, apodo, curso }) {
  const { inicio, cierre } = resultados
  return (
    <div className="rv-resultados" aria-label="Lo que aprendió en el reto">
      <div className="rv-res-fila">
        <span>
          <small>4 de enero</small>
          <b>{inicio ? `${inicio.aciertos}/${inicio.total}` : '—'}</b>
        </span>
        <i aria-hidden="true">→</i>
        <span className={cierre ? 'fin' : 'pendiente'}>
          <small>29 de enero</small>
          <b>{cierre ? `${cierre.aciertos}/${cierre.total}` : '¿?'}</b>
        </span>
      </div>
      {comparacion ? (
        <>
          <p className="rv-res-dif">
            {comparacion.dif > 0
              ? `¡${comparacion.dif} ${comparacion.dif === 1 ? 'respuesta' : 'respuestas'} más que al empezar!`
              : comparacion.dif === 0
                ? 'Igual que al empezar: el repaso lo mantuvo.'
                : 'Esta vez salió más bajo: repasen juntos los temas de abajo.'}
          </p>
          {comparacion.aprendio.length ? (
            <p className="rv-res-lista">
              <b>Ya lo sabe:</b> {comparacion.aprendio.join(' · ')}
            </p>
          ) : null}
          {comparacion.sigue.length ? (
            <p className="rv-res-lista">
              <b>Le sigue costando:</b> {comparacion.sigue.join(' · ')}
            </p>
          ) : null}
        </>
      ) : (
        <p className="rv-res-dif">
          El 29 de enero hace la misma prueba y aquí ven cuánto aprendió.
        </p>
      )}
      <a
        className="rv-res-profe"
        href={`https://wa.me/?text=${encodeURIComponent(
          mensajeParaElProfe({ apodo, curso, resultados, comparacion }),
        )}`}
        target="_blank"
        rel="noreferrer"
      >
        Mandar el resultado al profe por WhatsApp
      </a>
    </div>
  )
}

function FinPruebaReto({ momento, aciertos, total, apodo, curso, resultados, preguntas, onSalir }) {
  const comparacion = comparar(resultados.inicio, resultados.cierre, preguntas)
  return (
    <div className="rv-fin-prueba">
      <div className="rv-buho">
        <img className="rv-buho-img" src={BUHO} alt="El búho" />
        <p className="rv-globo">
          {momento === 'inicio'
            ? `¡Listo! ${aciertos} de ${total}. Ahora a jugar 10 minutos al día: el 29 de enero haces la misma prueba y vemos cuánto aprendiste.`
            : comparacion && comparacion.dif > 0
              ? `¡${aciertos} de ${total}! Al empezar tuviste ${resultados.inicio.aciertos}. ¡Aprendiste un montón!`
              : `${aciertos} de ${total}. ¡Gracias por terminar el reto!`}
        </p>
      </div>
      <ResultadosReto
        resultados={resultados}
        comparacion={comparacion}
        apodo={apodo}
        curso={curso}
      />
      <button type="button" className="rv-jugar" onClick={onSalir}>
        {momento === 'inicio' ? 'Ir al día 1' : 'Volver al reto'}
      </button>
    </div>
  )
}

function BotonDiploma({ hijo, dias, grado, nivel }) {
  const [estado, setEstado] = useState('')
  const bajar = async () => {
    setEstado('Armando el diploma…')
    try {
      const [{ diplomaVacacionesPdf, nombreDiplomaVacaciones }, { descargarPdf }] =
        await Promise.all([
          import('../../lib/diplomaVacacionesPdf.js'),
          import('../../lib/descargarArchivo.js'),
        ])
      descargarPdf(
        diplomaVacacionesPdf({ apodo: hijo.apodo, dias, curso: `${grado}.° de ${nivel}` }),
        nombreDiplomaVacaciones(hijo.apodo),
      )
      setEstado('¡Listo! Revisa tus descargas.')
    } catch {
      setEstado('No se pudo armar el diploma. Prueba otra vez.')
    }
  }
  return (
    <>
      <button
        type="button"
        className="rv-diploma"
        onClick={bajar}
        disabled={estado === 'Armando el diploma…'}
      >
        🎓 Descargar el diploma de vacaciones
      </button>
      {estado ? <small className="rv-estado">{estado}</small> : null}
    </>
  )
}

/** La tarjeta de la pantalla de inicio que abre el reto (sólo entre el 28-12 y el 7-2). */
export function TarjetaRetoVacaciones({ hijo, hoy, onAbrir }) {
  if (!retoVisible(hoy)) return null
  const hechos = diasHechos(hijo.id).size
  const empezo = retoEmpezo(hoy)
  return (
    <button type="button" className="rv-tarjeta" onClick={onAbrir}>
      <img className="rv-tarjeta-buho" src={BUHO} alt="" />
      <span className="rv-tarjeta-txt">
        <small>{RETO_VACACIONES.gratis ? 'Nuevo · gratis' : 'Nuevo'}</small>
        <strong>Reto de vacaciones</strong>
        <span>
          {empezo
            ? `${hechos} de 20 días · 10 minutos al día`
            : 'Empieza el lunes 4 de enero · 10 minutos al día'}
        </span>
      </span>
      <span className="m-flecha" aria-hidden="true">
        ›
      </span>
    </button>
  )
}
