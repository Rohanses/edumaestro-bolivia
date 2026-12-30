/**
 * Piezas de los juegos que usan Primaria y Secundaria (estaban en
 * JuegosFamilia.jsx). Viven aparte para que el espacio de Secundaria no tenga
 * que bajar todos los juegos de Primaria sólo por la escalera o el informe.
 */
import { Fragment, useMemo, useState } from 'react'
import { faltaParaInforme } from '../../lib/informeFamiliaFalta.js'
import { cargarActividadesAprendizaje, cursoDelHijo } from '../../lib/familiaHijos.js'
import { SEP } from '../../lib/juegosFamilia/sep.js'
import { opcionParaOir, paraOir } from '../../lib/juegosFamilia/modoChiquito.js'
import {
  ESCALON,
  ORDEN,
  icono,
  minutosConMonedas,
  umbral,
} from '../../lib/juegosFamilia/escalera.js'
import { FIGURITA_3D, ICONO, ICONO_ESCALON, img3d } from '../../lib/juegosFamilia/imagenes3d.js'
import { BotonOir } from './chiquito.jsx'
import { useChico, useKusiDice } from './chiquitoVoz.js'
import BuhoDice from './BuhoDice.jsx'
// ── Íconos 3D (dueño, 04-11-2026): el mismo estilo de los Packs en todo ──────
/** Un ícono 3D del banco; `alt` vacío porque al lado siempre va el texto. */
export function Ic({ n, alt = '', className = '' }) {
  return <img className={`ic3d ${className}`} src={img3d(n)} alt={alt} loading="lazy" />
}

/** La figurita 3D del álbum; si un día falta la imagen, queda el emoji. */
export function Figurita({ f, className = '' }) {
  const n = FIGURITA_3D[f.n]
  return n ? (
    <img className={`fig3d ${className}`} src={img3d(n)} alt={f.n} loading="lazy" />
  ) : (
    <span className={className}>{f.e}</span>
  )
}

export const IcEscalon = ({ nivel, ...p }) => (
  <Ic n={ICONO_ESCALON[nivel] ?? ICONO_ESCALON.N} alt={ESCALON[nivel] ?? ''} {...p} />
)

// ── Escalera 🌱 › 🌿 › ⭐ › ✅ ─────────────────────────────────────────────────
export function Escalera({ nivel, compacta }) {
  const actual = ORDEN.indexOf(nivel)
  return (
    <div
      className={`escalera ${compacta ? 'compacta' : ''}`}
      aria-label={`Nivel: ${ESCALON[nivel]}`}
    >
      {ORDEN.map((k, i) => (
        <Fragment key={k}>
          <span className={i < actual ? 'hecho' : i === actual ? 'aqui' : ''} title={ESCALON[k]}>
            <IcEscalon nivel={k} />
          </span>
          {i < 3 ? <i aria-hidden="true">›</i> : null}
        </Fragment>
      ))}
    </div>
  )
}

/**
 * «Descargar informe» (dueño, 09-11-2026): el PDF de 3 hojas con todo lo que
 * hizo hasta hoy (lib/informeFamilia.js). Gratis y cuando quieran. jsPDF y los
 * dibujos se bajan recién al tocar, para no pesar al abrir el Espacio familia.
 */
export function TarjetaInforme({
  hijo,
  aprendizajes = [],
  prog,
  hoy,
  maestro = '',
  nivel = 'Primaria',
}) {
  const sec = nivel === 'Secundaria'
  const [estado, setEstado] = useState('')
  // Antes de bajarlo, cuánto le falta para que salga completo (dueño, 09-11-2026).
  const falta = useMemo(
    () => faltaParaInforme({ aprendizajes, prog, nivel }),
    [aprendizajes, prog, nivel],
  )
  const [avisar, setAvisar] = useState(false)
  const unidad = sec ? ['capacidad', 'capacidades'] : ['aprendizaje', 'aprendizajes']
  const cuantos = (n) => `${n} ${n === 1 ? unidad[0] : unidad[1]}`
  const descargar = async () => {
    if (estado === 'armando') return
    setAvisar(false)
    setEstado('armando')
    try {
      const [informe, pdf, { imagenesInforme }, { descargarPdf }, datosCasa] = await Promise.all([
        import('../../lib/informeFamilia.js'),
        import('../../lib/informeFamiliaPdf.js'),
        import('../../lib/informeFamiliaImagenes.js'),
        import('../../lib/descargarArchivo.js'),
        // Sin las actividades del curso, la columna «En casa» lleva un consejo
        // corto. Las de Secundaria ya vienen con el informe.
        sec ? null : cargarActividadesAprendizaje(aprendizajes[0]?.id).catch(() => null),
      ])
      const inf = informe.armarInformeFamilia({
        hijo: { ...hijo, curso: cursoDelHijo(hijo) },
        aprendizajes: sec ? informe.capacidadesComoAprendizajes() : aprendizajes,
        prog,
        hoy,
        maestro,
        datosCasa,
        nivel,
      })
      const imagenes = await imagenesInforme(inf.region, pdf.PROPORCION_BANDA)
      descargarPdf(pdf.crearInformeFamiliaPdf(inf, imagenes), pdf.nombreArchivoInforme(inf))
      setEstado('')
    } catch {
      setEstado('error')
    }
  }
  const lista = (l) =>
    l.length > 3 ? `${l.slice(0, 3).join(', ')} y ${l.length - 3} más` : l.join(', ')
  return (
    <div className="tarjeta-informe">
      <button
        type="button"
        className="tarjeta-guia"
        onClick={() => (falta.completo ? descargar() : setAvisar((v) => !v))}
        aria-busy={estado === 'armando'}
        aria-expanded={falta.completo ? undefined : avisar}
      >
        <img className="ic3d tg-ic" src={img3d(ICONO.trofeo)} alt="" loading="lazy" />
        <span>
          <strong>
            {estado === 'armando' ? 'Armando el informe…' : `Descargar el informe de ${hijo.apodo}`}
          </strong>
          <small>
            {estado === 'error'
              ? 'No se pudo armar el informe. Revisen la señal y vuelvan a tocar.'
              : 'PDF de 3 hojas: cuánto avanzó, sus días de práctica y cómo apoyarle en casa y en el aula. Gratis.'}
          </small>
          <span className={`ti-listo ${falta.completo ? 'ok' : ''}`}>
            {falta.completo
              ? `✅ Completo: ${falta.listos} de ${falta.total} ${unidad[1]} listos`
              : `Listos para el informe: ${falta.listos} de ${falta.total} ${unidad[1]}`}
          </span>
        </span>
        <span className="m-flecha" aria-hidden="true">
          ›
        </span>
      </button>
      {avisar && !falta.completo ? (
        <div className="ti-aviso" role="alert">
          <b>Para que el informe salga completo, le falta:</b>
          <ul>
            {falta.sinEmpezar.length ? (
              <li>
                Empezar {cuantos(falta.sinEmpezar.length)}: {lista(falta.sinEmpezar)}.
              </li>
            ) : null}
            {falta.sinCierre.length ? (
              <li>
                La prueba de cierre en {cuantos(falta.sinCierre.length)}: {lista(falta.sinCierre)}.
                Aparece al llegar a ⭐ «Ya lo hace» o a las dos semanas de la prueba de inicio.
              </li>
            ) : null}
          </ul>
          <p>Si lo descargan ahora, sale incompleto: sólo con lo que hizo hasta hoy.</p>
          <div className="ti-botones">
            <button type="button" className="ti-seguir" onClick={() => setAvisar(false)}>
              Seguir practicando
            </button>
            <button type="button" className="ti-igual" onClick={descargar}>
              Descargar igual
            </button>
          </div>
        </div>
      ) : null}
    </div>
  )
}

/** En vivo: cuántas lleva resueltas solo frente a las que necesita para subir. */
export function MetaEnVivo({ res, total, nivel, repaso, yaHoy = false }) {
  const solo = res.filter((r) => r === 'solo').length
  const meta = umbral(total)
  const sig = ORDEN[ORDEN.indexOf(nivel) + 1]
  // En ⭐ no sube con una ronda: necesita lograrlo dos días distintos.
  const titulo = repaso ? (
    '🔁 Repaso'
  ) : nivel === 'L' && yaHoy ? (
    // Hoy ya lo logró (dueño, 10-11-2026: «ayer trató de avanzar pero no pudo»):
    // la burbuja de ⭐ se llena recién otro día, y eso tiene que verse aquí.
    <>
      <IcEscalon nivel="L" /> Hoy ya lo logró · práctica
    </>
  ) : nivel === 'L' ? (
    <>
      <IcEscalon nivel="L" /> Meta de hoy
    </>
  ) : (
    <>
      {/* Dueño, 21-12-2026: «Camino a… 0 de 5 solo» no se entendía; dice qué
          cuenta (las que resuelve sin ayuda) y para qué (subir de escalón). */}
      Para subir a <IcEscalon nivel={sig} />
    </>
  )
  return (
    <div className="meta-vivo">
      <div className="mv-top">
        <span>{titulo}</span>
        <span className="mv-n">
          {Math.min(solo, meta)} de {meta} sin ayuda
        </span>
      </div>
      {nivel === 'L' && yaHoy && !repaso ? (
        <div className="mv-nota">
          La burbuja de <IcEscalon nivel="L" /> se llena cuando lo logra en OTRO día: vuelvan
          mañana.
        </div>
      ) : null}
      <div
        className="mv-pasos"
        style={{ gridTemplateColumns: `repeat(${total}, 1fr)` }}
        role="img"
        aria-label={`${solo} resueltas solo de ${meta} que necesita`}
      >
        {Array.from({ length: total }, (_, k) => (
          <i key={k} className={`${k < solo ? 'solo' : ''} ${k === meta - 1 ? 'meta' : ''}`} />
        ))}
      </div>
    </div>
  )
}

/** La carita sube del escalón anterior al nuevo. */
export function Subida({ nivel }) {
  const actual = ORDEN.indexOf(nivel)
  return (
    <div className="subida" aria-label={`Ahora: ${ESCALON[nivel]}`}>
      {ORDEN.map((k, i) => (
        <div key={k} className={`s-p ${i < actual ? 'hecho' : i === actual ? 'aqui' : ''}`}>
          {i === actual ? <span className="carita">{icono(k)}</span> : i > actual ? icono(k) : ''}
        </div>
      ))}
    </div>
  )
}

/** La ronda de hoy frente a la anterior del mismo nivel. */
export function Comparacion({ c }) {
  if (!c) return null
  const pct = (n) => `${Math.round((n / c.total) * 100)}%`
  return (
    <div className="compara">
      <div className="eti">Resueltas solo</div>
      <div className="c-f">
        <span>La vez pasada</span>
        <span className="c-b">
          <i style={{ width: pct(c.antes) }} />
        </span>
        <span className="c-n">
          {c.antes} de {c.total}
        </span>
      </div>
      <div className="c-f hoy">
        <span>Hoy</span>
        <span className="c-b">
          <i style={{ width: pct(c.hoy) }} />
        </span>
        <span className="c-n">
          {c.hoy} de {c.total}
        </span>
      </div>
      <div className={`c-msg ${c.dif > 0 ? 'mejoro' : ''}`}>{c.msg}</div>
    </div>
  )
}

/**
 * La barra de «Hoy»: los primeros 10 minutos como siempre. En la temporada navideña
 * (dueño, 18-11-2026), si el niño quiere seguir, un tiempo extra hasta 30 minutos con
 * monedas para la aldea. Se usa también en Secundaria.
 */
export function BarraTiempo({ min, base = 10, casa = 'la actividad en casa' }) {
  const tope = minutosConMonedas()
  const extra = min >= base && tope > base
  return (
    <div className={`tiempo${extra ? ' tiempo-extra' : ''}`}>
      <span>{extra ? '🎄' : 'Hoy'}</span>
      <div className="barra">
        <i style={{ width: `${Math.min(1, min / (extra ? tope : base)) * 100}%` }} />
      </div>
      <span>
        {!extra
          ? min >= base
            ? `¡${base} min! Ahora, ${casa}`
            : `${Math.floor(min)} de ${base} min`
          : min >= tope
            ? `¡${tope} min! Mañana gana más chispas`
            : `Tiempo extra navideño: ${Math.floor(min)} de ${tope} min con chispas`}
      </span>
    </div>
  )
}

/**
 * Lo que aprende de un error (dueño, 07-11-2026): qué eligió, cuál era y por
 * qué, en la prueba de inicio, en los juegos y en el repaso. Se queda en
 * pantalla hasta que toca «Entendí»: así el error enseña en vez de pasar.
 */
export function Explica({ elegida, correcta, porque, ordenar, ultima, onSeguir }) {
  const ver = (v) => (ordenar ? String(v).split(SEP).join(' → ') : String(v))
  const chico = useChico()
  const dicho = `Elegiste ${opcionParaOir(ver(elegida))}. Lo correcto es ${opcionParaOir(ver(correcta))}.${porque ? ' ' + paraOir(porque) : ''}`
  useKusiDice(dicho)
  return (
    <div className={`explica ${chico ? 'chiquito' : ''}`} role="status">
      <div className="ex-fila mal">
        <span aria-hidden="true">✗</span> Elegiste: <b>{ver(elegida)}</b>
      </div>
      <div className="ex-fila bien">
        <span aria-hidden="true">✓</span> Lo correcto es: <b>{ver(correcta)}</b>
      </div>
      <BuhoDice titulo={porque ? 'Casi. Mira por qué' : 'Casi'} tono="mal">
        {porque || 'Mira cuál era la correcta y seguimos.'}
      </BuhoDice>
      <BotonOir texto={dicho} />
      <button type="button" className="jugar ex-seguir" onClick={onSeguir}>
        {ultima ? 'Entendí, ver cómo me fue ›' : 'Entendí, sigamos ›'}
      </button>
    </div>
  )
}
