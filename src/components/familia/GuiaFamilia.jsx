import { useEffect, useMemo, useState } from 'react'
import { APRENDIZAJES } from '../../lib/familiaAprendizajesIndice.js'
import { actividadDeAprendizaje, cargarActividadesAprendizaje } from '../../lib/familiaHijos.js'
import {
  ESCALONES_GUIA,
  HABLAR_MAESTRA,
  IDEAS,
  PIE,
  QUE_ES,
  QUE_ES_SECUNDARIA,
  REGLAS,
  guiaPrimaria,
  guiaSecundaria,
  nombreArchivoGuia,
} from '../../lib/guiaFamilia.js'
import { ICONO, ICONO_ESCALON, img3d } from '../../lib/juegosFamilia/imagenes3d.js'
import { traducirError } from '../../lib/traducirError.js'
import './juegosFamilia.css'

/**
 * La guía para la familia (lib/guiaFamilia.js) dentro del Espacio familia: la
 * hoja general («Cómo ayudar») y la del grado, con el botón para bajarla en
 * PDF e imprimirla. Gratis, también sin Pase familia: es para las familias que
 * no quieren juegos o que ya los terminaron (dueño, 04-11-2026).
 */
const ic = (n) => <img className="ic3d" src={img3d(n)} alt="" loading="lazy" />

// La guía para seguir en casa (dueño, 04-11-2026): para las familias que no
// quieren juegos o ya los terminaron. Siempre gratis, también sin Pase.
export function TarjetaGuia({ hijo, fin = false, onAbrir }) {
  return (
    <button type="button" className="tarjeta-guia" onClick={onAbrir}>
      <img className="ic3d tg-ic" src={img3d(ICONO.libro)} alt="" loading="lazy" />
      <span>
        <strong>
          {fin ? '¡Terminaron! Sigan en casa con la guía' : 'Guía para seguir en casa, sin celular'}
        </strong>
        <small>
          {fin
            ? `Repasen cada semana con las actividades de ${hijo.grado}.°, en la app o en PDF.`
            : '¿No le gustan los juegos o ya los terminó? Una actividad por aprendizaje, en la app o en PDF.'}
        </small>
      </span>
      <span className="m-flecha" aria-hidden="true">
        ›
      </span>
    </button>
  )
}

export default function GuiaFamilia({ hijo, nivel = 'Primaria', onVolver, onActividad }) {
  const sec = nivel === 'Secundaria'
  const [listas, setListas] = useState(sec)
  const [tab, setTab] = useState('general')
  const [estado, setEstado] = useState('')

  useEffect(() => {
    if (sec) return undefined
    let vivo = true
    const primero = APRENDIZAJES.find(
      (a) => a.nivel === 'Primaria' && a.grado === Number(hijo.grado),
    )
    cargarActividadesAprendizaje(primero?.id)
      .catch(() => {})
      .finally(() => vivo && setListas(true))
    return () => {
      vivo = false
    }
  }, [sec, hijo.grado])

  const guia = useMemo(
    () => (sec ? guiaSecundaria(hijo.grado) : guiaPrimaria(hijo.grado, actividadDeAprendizaje)),
    // `listas` cambia cuando llegan las actividades del curso.
    // eslint-disable-next-line react-hooks/exhaustive-deps
    [sec, hijo.grado, listas],
  )
  const area = guia.areas.find((x) => x.area === tab)

  const bajar = async () => {
    setEstado('Armando el PDF…')
    try {
      const [{ guiaFamiliaPdf }, { descargarPdf }] = await Promise.all([
        import('../../lib/guiaFamiliaPdf.js'),
        import('../../lib/descargarArchivo.js'),
      ])
      descargarPdf(guiaFamiliaPdf(guia, { apodo: hijo.apodo }), nombreArchivoGuia(guia, hijo.apodo))
      setEstado('')
    } catch (err) {
      setEstado(traducirError(err))
    }
  }

  return (
    <section className="guia-familia">
      <div className="barra-camino">
        <button type="button" className="salir" onClick={onVolver}>
          ‹ Volver
        </button>
        <div className="bc-tit">{ic(ICONO.libro)} Guía para la familia</div>
      </div>
      <img
        className="g-portada"
        src={img3d('guia-familia')}
        alt="Una mamá ayuda a su hijo con la tarea en la cocina"
        loading="lazy"
      />
      <div className="g-cab">
        <h2>Para seguir en casa, sin celular</h2>
        <p>
          {hijo.apodo} · {guia.titulo}. Una actividad por aprendizaje, de 10 a 15 minutos, con cosas
          de la casa.
        </p>
        <button type="button" className="jugar" onClick={bajar} disabled={Boolean(estado)}>
          ⬇ Descargar PDF para imprimir
        </button>
        {estado ? <p className="g-estado">{estado}</p> : null}
      </div>

      <div className="g-tabs" role="tablist" aria-label="Partes de la guía">
        <button
          type="button"
          role="tab"
          aria-selected={tab === 'general'}
          onClick={() => setTab('general')}
        >
          Cómo ayudar
        </button>
        {guia.areas.map((x) => (
          <button
            key={x.area}
            type="button"
            role="tab"
            aria-selected={tab === x.area}
            onClick={() => setTab(x.area)}
          >
            {x.area === 'mat' ? 'Matemática' : x.area === 'cyl' ? 'Lenguaje' : 'Capacidades'}
          </button>
        ))}
      </div>

      {tab === 'general' ? (
        <div className="g-hoja">
          <h3>¿Qué es y cómo ayudo en casa?</h3>
          <p>{sec ? QUE_ES_SECUNDARIA : QUE_ES}</p>
          <h3>5 reglas de oro</h3>
          <ol>
            {REGLAS.map((r) => (
              <li key={r}>{r}</li>
            ))}
          </ol>
          <h3>¿En qué escalón está?</h3>
          <ul className="g-escalones">
            {ESCALONES_GUIA.map((e) => (
              <li key={e.nivel}>
                {ic(ICONO_ESCALON[e.nivel])}
                <span>
                  <b>
                    {e.nombre} ({e.estrategia}):
                  </b>{' '}
                  {e.que}
                </span>
              </li>
            ))}
          </ul>
          {sec ? null : (
            <>
              <h3>Sin celular, todos los días</h3>
              <ul className="g-ideas">
                {IDEAS.map((i) => (
                  <li key={i.texto}>
                    <span aria-hidden="true">{i.area === 'mat' ? '🔢' : '📖'}</span> {i.texto}
                  </li>
                ))}
              </ul>
            </>
          )}
          <p className="g-maestra">
            {ic(ICONO.corazon)} {HABLAR_MAESTRA}
          </p>
        </div>
      ) : area ? (
        <div className="g-hoja">
          <p className="g-intro">
            {sec
              ? 'Una actividad en casa por capacidad.'
              : `Los ${area.aprendizajes.length} aprendizajes que no pueden faltar este año (Anexo 1).`}{' '}
            Empiecen por la primera actividad; cuando ya lo haga solo, pasen a la siguiente.
          </p>
          <ol className="g-aprendizajes">
            {area.aprendizajes.map((a) => (
              <li key={a.id}>
                <b>
                  {a.n}. {a.texto}
                </b>
                {a.enCasa ? (
                  <span className="g-casa">
                    En casa: «{a.enCasa.titulo}» · {a.enCasa.minutos} min
                    {a.enCasa.materiales.length ? (
                      <small> · Necesitan: {a.enCasa.materiales.join('; ')}</small>
                    ) : null}
                  </span>
                ) : listas ? null : (
                  <span className="g-casa">Cargando la actividad…</span>
                )}
                {a.logro ? (
                  <span className="g-logro">
                    {ic(ICONO_ESCALON.OK)} Ya lo logra cuando: {a.logro}
                  </span>
                ) : null}
                {onActividad && a.enCasa ? (
                  <button type="button" className="enlace" onClick={() => onActividad(a.id)}>
                    Ver la actividad paso a paso ›
                  </button>
                ) : null}
              </li>
            ))}
          </ol>
          <p className="g-maestra">{guia.base}</p>
        </div>
      ) : null}
      <p className="g-pie">{PIE}</p>
    </section>
  )
}
