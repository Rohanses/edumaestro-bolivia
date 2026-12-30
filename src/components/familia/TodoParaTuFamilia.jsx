/**
 * «Todo para tu familia» y los talleres para niños (dueño, 24-11-2026).
 *
 * En la pantalla de papá y mamá, debajo de cómo va cada hijo: su pase, lo que
 * el niño juega en la app, lo de casa (gratis) y los talleres, que tienen la
 * teoría en la app y la práctica presencial un día a la semana. La pantalla
 * del niño sigue siendo sólo para jugar: aquí van los precios, no allá.
 * Maqueta aprobada: https://claude.ai/artifact/XoeK7FB6pzLfPSNfRTGA9K
 */
import { useEffect, useMemo, useState } from 'react'
import Icono3D from '../buho/Icono3D.jsx'
import { imgProducto, productosParaHijos } from '../../lib/familiaProductos.js'
import {
  avanceDelTaller,
  cupoDelTaller,
  cursoTexto,
  enlaceInvitar,
  practicaDe,
  tallerParaHijo,
  talleresDeLosHijos,
  enlaceInscripcion,
  esGratis,
  fechasTexto,
  idYoutube,
  precioTexto,
  talleresVigentes,
} from '../../lib/talleresFamilia.js'
import {
  NIVELES,
  arteDelTaller,
  delCatalogo,
  nivelDeLeccion,
  nivelDelGrado,
} from '../../lib/talleresCatalogo.js'
import {
  fetchConteoInscritos,
  fetchMiAvanceTalleres,
  fetchMisInscripciones,
  fetchTalleres,
  inscribir,
  marcarLeccion,
} from '../../lib/talleresQueries.js'
import {
  OFERTA_TALLERES,
  conPrimerTaller,
  nombres,
  primerTallerGratis,
} from '../../lib/talleresOferta.js'
import { useTalleres } from './useTalleres.js'
import MuroLogros from './MuroLogros.jsx'
import VotarTaller from './VotarTaller.jsx'
import BuhoDice from './BuhoDice.jsx'

const TONO = {
  gratis: 'bg-amber-200 text-amber-900',
  incluido: 'bg-success/10 text-success',
  pase: 'bg-primary/10 text-primary',
}

function Etiqueta({ etiqueta }) {
  return (
    <span
      className={`inline-block self-start rounded-md px-1.5 py-0.5 text-[11px] font-extrabold leading-tight ${TONO[etiqueta.tono]}`}
    >
      {etiqueta.texto}
    </span>
  )
}

/** Con un hijo se entra directo; con varios, el papá elige para quién. */
function ParaQuien({ producto, onAbrir }) {
  if (producto.hijos.length < 2) return null
  return (
    <div className="flex flex-wrap gap-1.5 px-2.5 pb-2.5">
      {producto.hijos.map((h) => (
        <button
          key={h.id}
          type="button"
          onClick={() => onAbrir(h, producto)}
          className="rounded-full border border-border px-2.5 py-1 text-xs font-bold text-primary"
        >
          {h.apodo}
        </button>
      ))}
    </div>
  )
}

function TarjetaProducto({ p, onAbrir }) {
  const uno = p.hijos.length === 1
  const Cuerpo = uno ? 'button' : 'div'
  return (
    <div className="flex flex-col overflow-hidden rounded-2xl bg-card shadow-sm">
      <Cuerpo
        {...(uno ? { type: 'button', onClick: () => onAbrir(p.hijos[0], p) } : {})}
        className="flex flex-1 flex-col text-left"
      >
        <img
          src={imgProducto(p.img)}
          alt=""
          loading="lazy"
          className="aspect-[3/2] w-full object-cover"
        />
        <span className="flex flex-col gap-1 p-2.5">
          <Etiqueta etiqueta={p.etiqueta} />
          <span className="font-display text-[15px] font-extrabold leading-tight text-slate-800">
            {p.titulo}
          </span>
          <span className="text-xs leading-snug text-slate-500">{p.detalle}</span>
          {p.nota && p.etiqueta.tono === 'pase' ? (
            <span className="text-[11px] leading-snug text-success">{p.nota}</span>
          ) : null}
        </span>
      </Cuerpo>
      <ParaQuien producto={p} onAbrir={onAbrir} />
    </div>
  )
}

function FilaProducto({ p, onAbrir }) {
  const uno = p.hijos.length === 1
  const Cuerpo = uno ? 'button' : 'div'
  return (
    <div className="rounded-2xl bg-card shadow-sm">
      <Cuerpo
        {...(uno ? { type: 'button', onClick: () => onAbrir(p.hijos[0], p) } : {})}
        className="flex w-full items-center gap-3 p-2.5 text-left"
      >
        <img
          src={imgProducto(p.img)}
          alt=""
          loading="lazy"
          className="h-14 w-20 shrink-0 rounded-xl object-cover"
        />
        <span className="min-w-0 flex-1">
          <span className="block font-display text-[15px] font-extrabold leading-tight text-slate-800">
            {p.titulo}
          </span>
          <span className="block text-xs leading-snug text-slate-500">{p.detalle}</span>
        </span>
        <Etiqueta etiqueta={p.etiqueta} />
      </Cuerpo>
      <ParaQuien producto={p} onAbrir={onAbrir} />
    </div>
  )
}

const dias = (n) => (n === 1 ? 'queda 1 día' : `quedan ${n} días`)

/** Qué dice el pase de un hijo, en palabras de papá. */
function textoPase(e) {
  if (e.estado === 'pase') return `Pase activo · ${dias(e.dias)}`
  if (e.estado === 'prueba') return `Prueba gratis · ${dias(e.dias)}`
  if (e.estado === 'abierto') return 'Todo incluido'
  return 'Sin pase: juega lo gratis'
}

/**
 * «Tu pase»: una franja con el estado de cada hijo y un botón cuando hace
 * falta pagar. El admin no la ve (nunca paga); con la promo ilimitada, una
 * sola línea.
 */
export function FranjaPase({ hijos, estadoDe, ilimitado, admin, vence, onRenovar }) {
  if (admin || !hijos?.length) return null
  const estados = hijos.map((h) => ({ h, e: estadoDe(h) }))
  const todosAbiertos = estados.every(({ e }) => e.estado === 'abierto')
  const falta = estados.some(
    ({ e }) =>
      e.estado === 'cerrado' || e.estado === 'prueba' || (e.estado === 'pase' && e.dias <= 5),
  )
  return (
    <div className="flex items-center gap-3 rounded-2xl bg-gradient-to-br from-emerald-900 to-emerald-600 p-3.5 text-white shadow-sm">
      <span aria-hidden="true" className="text-2xl">
        🎟️
      </span>
      <div className="min-w-0 flex-1">
        <p className="font-display text-base font-black leading-tight">
          {ilimitado && todosAbiertos ? `Juegos ilimitados hasta el ${vence}` : 'Tu pase'}
        </p>
        {ilimitado && todosAbiertos ? null : (
          <ul className="mt-0.5 text-xs leading-snug text-white/90">
            {estados.map(({ h, e }) => (
              <li key={h.id}>
                {hijos.length > 1 ? <b>{h.apodo}: </b> : null}
                {textoPase(e)}
              </li>
            ))}
          </ul>
        )}
      </div>
      {falta && onRenovar ? (
        <button
          type="button"
          onClick={onRenovar}
          className="shrink-0 rounded-xl bg-amber-300 px-3 py-2 text-xs font-extrabold text-amber-950"
        >
          {estados.some(({ e }) => e.estado === 'pase') ? 'Renovar' : 'Activar pase'}
        </button>
      ) : null}
    </div>
  )
}

/** La ilustración del taller, o su emoji si no tiene (los que carga el dueño a mano). */
function Miniatura({ t, className = '' }) {
  const arte = arteDelTaller(t)
  if (arte)
    return (
      <img
        src={arte.portada}
        alt=""
        loading="lazy"
        className={`shrink-0 bg-success/10 object-cover ${className}`}
      />
    )
  return (
    <span
      aria-hidden="true"
      className={`grid shrink-0 place-items-center bg-success/10 ${className}`}
    >
      {t.emoji || '🎨'}
    </span>
  )
}

/** Un taller en una fila: dibujo, nombre, cuándo y precio. */
function FilaTaller({ t, onAbrir }) {
  return (
    <button
      type="button"
      onClick={() => onAbrir(t)}
      className={`flex w-full items-center gap-3 rounded-2xl bg-card p-2.5 text-left shadow-sm ${t.proximamente ? 'opacity-75' : ''}`}
    >
      <Miniatura t={t} className="h-14 w-20 rounded-xl text-3xl" />
      <span className="min-w-0 flex-1">
        <span className="block font-display text-[15px] font-extrabold leading-tight text-slate-800">
          {t.titulo}
        </span>
        <span className="block text-xs leading-snug text-slate-500">
          {['App + práctica', t.dia_practica || practicaDe(t).modo, cursoTexto(t)]
            .filter(Boolean)
            .join(' · ')}
        </span>
      </span>
      {t.proximamente ? (
        <Proximamente />
      ) : (
        <Etiqueta
          etiqueta={{ texto: precioTexto(t.precio_bs), tono: esGratis(t) ? 'gratis' : 'pase' }}
        />
      )}
    </button>
  )
}

function Proximamente() {
  return (
    <span className="shrink-0 rounded-full bg-violet-100 px-2 py-0.5 text-[11px] font-black text-violet-800">
      Próximamente
    </span>
  )
}

export default function TodoParaTuFamilia({ hijos, estadoDe, pase, onAbrir, onTalleres }) {
  const grupos = useMemo(() => productosParaHijos(hijos, estadoDe), [hijos, estadoDe])
  const todos = useTalleres()
  // Sólo los del curso de sus hijos: a un papá de 1.° no le sirve uno de 6.°.
  const talleres = todos && talleresDeLosHijos(todos, hijos)
  return (
    <section className="flex flex-col gap-3">
      <h2 className="px-1 pt-2 font-display text-2xl font-black text-slate-800">
        Todo para tu familia
      </h2>
      {pase}
      {grupos.map((g) => (
        <div key={g.id} className="flex flex-col gap-2">
          <h3 className="px-1 font-display text-base font-black text-slate-800">
            <span className="flex items-center gap-2">
              <Icono3D emoji={g.icono} tam={30} /> {g.titulo}
            </span>
          </h3>
          {g.id === 'jugar' ? (
            <div className="grid grid-cols-2 gap-2.5 md:grid-cols-4">
              {g.productos.map((p) => (
                <TarjetaProducto key={p.id} p={p} onAbrir={onAbrir} />
              ))}
            </div>
          ) : (
            <div className="grid gap-2 md:grid-cols-2">
              {g.productos.map((p) => (
                <FilaProducto key={p.id} p={p} onAbrir={onAbrir} />
              ))}
            </div>
          )}
        </div>
      ))}
      {talleres?.length ? (
        <div className="flex flex-col gap-2">
          <h3 className="flex items-center gap-1.5 px-1 font-display text-base font-black text-slate-800">
            <span aria-hidden="true">🎨</span> Talleres
            <span className="rounded bg-amber-200 px-1.5 text-[10.5px] font-extrabold text-amber-900">
              NUEVO
            </span>
          </h3>
          <p className="px-1 text-xs text-slate-500">
            La teoría en la app y la práctica en vivo, presencial o por clase virtual.
          </p>
          <div className="grid gap-2 md:grid-cols-2">
            {talleres.slice(0, 2).map((t) => (
              <FilaTaller
                key={t.id}
                t={t}
                onAbrir={(x) => onTalleres(x.proximamente ? '' : x.id)}
              />
            ))}
          </div>
          <button
            type="button"
            onClick={() => onTalleres('')}
            className="rounded-xl border-[1.5px] border-border bg-card py-2.5 text-sm font-bold text-primary"
          >
            {talleres.length > 2 ? `Ver los ${talleres.length} talleres` : 'Ver los talleres'}
          </button>
        </div>
      ) : null}
    </section>
  )
}

// ── La página de talleres ────────────────────────────────────────────────────

function Leccion({ l, n, hecha, abierta, onAbrir, onMarcar }) {
  const yt = idYoutube(l.video_url)
  const practica = nivelDeLeccion(l).practica
  return (
    <li className="border-b border-border last:border-b-0">
      <button
        type="button"
        onClick={onAbrir}
        aria-expanded={abierta}
        className="flex w-full items-center gap-3 px-1 py-2.5 text-left"
      >
        <span
          className={`grid h-7 w-7 shrink-0 place-items-center rounded-full text-[13px] font-extrabold ${
            hecha ? 'bg-success text-white' : 'bg-slate-100 text-slate-500'
          }`}
        >
          {hecha ? '✓' : practica ? '👐' : n}
        </span>
        <span className="min-w-0 flex-1 text-sm font-semibold text-slate-800">
          {practica ? (
            <span className="mr-1.5 rounded-full bg-amber-100 px-2 py-0.5 text-[11px] font-bold text-amber-800">
              {l.video_url ? '🎥 Grabada' : 'Práctica en vivo'}
            </span>
          ) : null}
          {nivelDeLeccion(l).titulo}
        </span>
        <span aria-hidden="true" className="text-primary">
          {abierta ? '▴' : '▾'}
        </span>
      </button>
      {abierta ? (
        <div className="flex flex-col gap-2.5 px-1 pb-3">
          {practica && l.video_url ? (
            <p className="text-xs font-bold text-slate-600">
              🎥 La grabación de la clase, para quien faltó o quiere repasar:
            </p>
          ) : null}
          {yt ? (
            <div className="aspect-video w-full overflow-hidden rounded-xl bg-slate-900">
              <iframe
                title={l.titulo}
                src={`https://www.youtube-nocookie.com/embed/${yt}`}
                className="h-full w-full"
                allow="accelerometer; encrypted-media; gyroscope; picture-in-picture"
                allowFullScreen
              />
            </div>
          ) : l.video_url ? (
            <a
              href={l.video_url}
              target="_blank"
              rel="noreferrer"
              className="text-sm font-bold text-primary underline"
            >
              {practica ? '▶ Ver la grabación de la clase' : '▶ Ver el video'}
            </a>
          ) : null}
          {l.texto ? (
            <p className="whitespace-pre-line text-sm leading-relaxed text-slate-700">{l.texto}</p>
          ) : null}
          {l.actividad ? (
            <p className="rounded-xl bg-primary/5 p-2.5 text-sm leading-relaxed text-slate-700">
              <b>{practica ? '🎒 Para la práctica:' : '✏️ Para hacer:'}</b> {l.actividad}
            </p>
          ) : null}
          <button
            type="button"
            onClick={onMarcar}
            className={`rounded-xl py-2.5 text-sm font-bold ${
              hecha
                ? 'border-[1.5px] border-border bg-card text-slate-600'
                : 'bg-success text-white'
            }`}
          >
            {hecha ? 'Desmarcar' : '✓ Ya la hicimos'}
          </button>
        </div>
      ) : null}
    </li>
  )
}

/**
 * Las lecciones agrupadas por nivel («Nivel 2 · …» en el título). Un taller
 * sin niveles queda como un solo grupo sin encabezado.
 */
function porNiveles(orden) {
  const grupos = []
  for (const l of orden) {
    const { nivel } = nivelDeLeccion(l)
    const g = grupos.at(-1)
    if (g && g.nivel === nivel) g.lecciones.push(l)
    else grupos.push({ nivel, lecciones: [l] })
  }
  return grupos
}

/** El link de la clase virtual: se copia para pegarlo en WhatsApp o se abre directo. */
function ClaseVirtual({ link }) {
  const [copiado, setCopiado] = useState(false)
  const copiar = async () => {
    try {
      await navigator.clipboard.writeText(link)
    } catch {
      // Sin permiso de portapapeles (algunos celulares): se selecciona a mano.
      window.prompt('Copia el link de la clase:', link)
      return
    }
    setCopiado(true)
    setTimeout(() => setCopiado(false), 2500)
  }
  return (
    <div className="flex flex-col gap-1.5">
      <p className="text-sm text-slate-700">
        💻 <b>Clase virtual:</b>
      </p>
      <p className="break-all rounded-xl bg-card px-3 py-2 font-mono text-xs text-slate-700">
        {link}
      </p>
      <div className="grid grid-cols-2 gap-2">
        <button
          type="button"
          onClick={copiar}
          className="rounded-xl border-[1.5px] border-border bg-card py-2.5 text-sm font-bold text-primary"
        >
          {copiado ? '✓ Copiado' : '📋 Copiar link'}
        </button>
        <a
          href={link}
          target="_blank"
          rel="noreferrer"
          className="rounded-xl bg-primary py-2.5 text-center text-sm font-bold text-white"
        >
          Entrar a la clase
        </a>
      </div>
    </div>
  )
}

/**
 * La ruta para seguir mejorando (dueño, 12-12-2026): etapas más grandes después
 * del nivel 3, cada una con su insignia. Nada está bloqueado (regla del Espacio
 * familia); sólo se recomienda empezarla al terminar el taller.
 */
function RutaTaller({ lecciones, hechas, onMarcar, nombreHijo, siguiente, terminoTaller }) {
  const [abierta, setAbierta] = useState('')
  const ganadas = lecciones.filter((l) => hechas.has(l.id)).length
  const aqui = lecciones.find((l) => !hechas.has(l.id))
  return (
    <section className="rounded-2xl bg-card p-3.5 shadow-sm">
      <h3 className="font-display text-lg font-black text-slate-800">
        🧭 La ruta para seguir mejorando
      </h3>
      <p className="text-xs text-slate-500">
        {terminoTaller
          ? `¡Terminaron el taller! Ahora ${nombreHijo || 'tu hijo'} puede seguir con retos más grandes.`
          : 'Cuando terminen los niveles, el taller sigue con retos más grandes.'}{' '}
        🏅 {ganadas} de {lecciones.length} insignias.
      </p>
      <ol className="relative mt-2 flex flex-col gap-1 before:absolute before:bottom-5 before:left-[19px] before:top-5 before:w-1 before:rounded before:bg-slate-100">
        {lecciones.map((l) => {
          const hecha = hechas.has(l.id)
          const [icono, ...resto] = nivelDeLeccion(l).titulo.split(' ')
          const abierto = abierta === l.id
          return (
            <li key={l.id} className="relative">
              <button
                type="button"
                onClick={() => setAbierta(abierto ? '' : l.id)}
                aria-expanded={abierto}
                className="flex w-full items-center gap-2.5 py-1.5 text-left"
              >
                <span
                  className={`relative grid h-10 w-10 shrink-0 place-items-center rounded-full border-[3px] border-white text-lg shadow ${
                    hecha ? 'bg-success text-white' : l === aqui ? 'bg-amber-300' : 'bg-slate-100'
                  }`}
                >
                  {hecha ? '✓' : icono}
                </span>
                <span className="min-w-0 flex-1">
                  <b className="block text-sm text-slate-800">{resto.join(' ')}</b>
                  {l === aqui && terminoTaller ? (
                    <span className="rounded-full bg-amber-100 px-2 py-0.5 text-[11px] font-bold text-amber-800">
                      Aquí va {nombreHijo || 'tu hijo'}
                    </span>
                  ) : hecha ? (
                    <span className="text-[11px] font-bold text-success">{l.actividad}</span>
                  ) : null}
                </span>
                <span aria-hidden="true" className="text-primary">
                  {abierto ? '▴' : '▾'}
                </span>
              </button>
              {abierto ? (
                <div className="mb-2 ml-12 flex flex-col gap-2 text-sm text-slate-700">
                  <p className="whitespace-pre-line leading-relaxed">{l.texto}</p>
                  <p className="rounded-xl bg-amber-50 p-2 text-xs font-bold">🏅 {l.actividad}</p>
                  <button
                    type="button"
                    onClick={() => onMarcar(l.id, !hecha)}
                    className={`rounded-xl py-2.5 text-sm font-bold ${
                      hecha ? 'bg-slate-100 text-slate-600' : 'bg-success text-white'
                    }`}
                  >
                    {hecha ? 'Desmarcar' : '✓ ¡Lo logramos! Ganar la insignia'}
                  </button>
                </div>
              ) : null}
            </li>
          )
        })}
      </ol>
      {siguiente ? (
        <p className="mt-2 rounded-xl bg-primary/5 p-2.5 text-xs text-slate-700">
          ➡️ Al terminar la ruta, el taller que recomendamos: <b>{siguiente}</b>. Vota por él abajo,
          en «¿Qué taller quieres?».
        </p>
      ) : null}
    </section>
  )
}

/** Al terminar un nivel (práctica incluida), su diploma para imprimir. */
function BotonDiploma({ t, nivel, apodo, insignias, portada }) {
  const [estado, setEstado] = useState('')
  const bajar = async () => {
    setEstado('Armando el diploma…')
    try {
      const [{ diplomaTallerPdf, nombreArchivoDiplomaTaller, portadaJpeg }, { descargarPdf }] =
        await Promise.all([
          import('../../lib/diplomaTallerPdf.js'),
          import('../../lib/descargarArchivo.js'),
        ])
      const imagen = portada ? await portadaJpeg(portada) : null
      descargarPdf(
        diplomaTallerPdf({
          apodo,
          taller: t.titulo,
          nivel: nivel.nombre,
          cursos: nivel.cursos,
          insignias,
          imagen,
        }),
        nombreArchivoDiplomaTaller(apodo, t.titulo, nivel.n),
      )
      setEstado('¡Listo! Revisa tus descargas.')
    } catch {
      setEstado('No se pudo armar el diploma. Vuelve a intentar.')
    }
  }
  return (
    <div className="mx-1 my-1.5">
      <button
        type="button"
        onClick={bajar}
        disabled={estado === 'Armando el diploma…'}
        className="w-full rounded-xl bg-amber-100 py-2.5 text-sm font-bold text-amber-900"
      >
        🎓 ¡Nivel terminado! Descargar el diploma
      </button>
      {estado ? <p className="mt-1 text-center text-xs text-slate-500">{estado}</p> : null}
    </div>
  )
}

/**
 * Inscribirse con un toque (dueño, 12-12-2026): la app ya sabe quién es el niño y
 * su curso, el papá no llena nada. Con mínimo de inscritos, muestra cuántos
 * faltan para empezar la práctica y deja invitar a otra familia.
 */
function Inscripcion({ t, hijos, inscritos, todas, cupo, onInscribir }) {
  const [ocupado, setOcupado] = useState('')
  const [error, setError] = useState('')
  // «Primer taller gratuito» (dueño, 12-12-2026): gratis el primero de cada niño;
  // desde el segundo, el precio del taller (si tiene).
  const gratis = (h) => primerTallerGratis(h.id, t.id, todas)
  const precio = (h) => (gratis(h) || esGratis(t) ? '' : ` · ${precioTexto(t.precio_bs)}`)
  const toca = async (h, si) => {
    setOcupado(h.id)
    setError('')
    try {
      await onInscribir(t.id, h.id, si)
    } catch {
      setError('No se pudo guardar. Revisa tu internet y vuelve a intentar.')
    } finally {
      setOcupado('')
    }
  }
  const faltan = hijos.filter((h) => !inscritos.includes(h))
  return (
    <section className="flex flex-col gap-2">
      {cupo.minimo ? (
        <div className="rounded-2xl bg-card p-3 shadow-sm">
          <div className="h-3 overflow-hidden rounded-full bg-slate-100">
            <i
              className="block h-full rounded-full bg-success"
              style={{ width: `${cupo.porcentaje}%` }}
            />
          </div>
          <p className="mt-1.5 text-sm text-slate-700">
            <b>
              {cupo.inscritos} de {cupo.minimo} inscritos
            </b>
            {cupo.listo
              ? ' · ¡ya somos suficientes! La práctica en vivo va a empezar.'
              : ` · ${cupo.faltan === 1 ? 'falta 1' : `faltan ${cupo.faltan}`} para empezar la práctica en vivo`}
          </p>
          {!cupo.listo ? (
            <p className="text-xs text-slate-500">
              Mientras, la teoría ya está abierta en la app. Cuando lleguemos, avisamos el día y la
              hora.
            </p>
          ) : null}
        </div>
      ) : null}
      {faltan.length ? (
        <div className="flex flex-col gap-2 rounded-2xl bg-success p-3 text-center text-white">
          {faltan.some(gratis) ? (
            <p className="font-display text-base font-black">
              🎁 {OFERTA_TALLERES.titulo}
              <span className="block text-xs font-semibold opacity-90">
                {faltan.every(gratis)
                  ? `Es el primer taller de ${nombres(faltan.map((h) => h.apodo))}: no cuesta nada.`
                  : `Gratis para ${nombres(faltan.filter(gratis).map((h) => h.apodo))}, que todavía no está en otro taller.`}
              </span>
            </p>
          ) : null}
          {faltan.map((h) => (
            <button
              key={h.id}
              type="button"
              disabled={Boolean(ocupado)}
              onClick={() => toca(h, true)}
              className="rounded-xl bg-amber-300 py-3 font-display text-base font-black text-slate-900 disabled:opacity-60"
            >
              {ocupado === h.id ? 'Inscribiendo…' : `✋ Inscribir a ${h.apodo}${precio(h)}`}
            </button>
          ))}
        </div>
      ) : null}
      {inscritos.map((h) => (
        <div
          key={h.id}
          className="flex items-center gap-2 rounded-2xl border-2 border-success/40 bg-success/10 px-3 py-2.5 text-sm"
        >
          <span className="min-w-0 flex-1">
            <b>✅ {h.apodo} ya tiene su lugar</b>
          </span>
          <button
            type="button"
            disabled={Boolean(ocupado)}
            onClick={() => toca(h, false)}
            className="text-xs font-bold text-slate-500 underline"
          >
            Quitar
          </button>
        </div>
      ))}
      {error ? <p className="text-center text-sm font-bold text-danger">{error}</p> : null}
      {cupo.minimo && !cupo.listo ? (
        <a
          href={enlaceInvitar(t)}
          target="_blank"
          rel="noreferrer"
          className="rounded-xl bg-[#25a35a] py-2.5 text-center text-sm font-bold text-white"
        >
          💬 Invitar a otra familia
        </a>
      ) : null}
    </section>
  )
}
function DetalleTaller({
  t,
  nombreHijo,
  hijo,
  hijos = [],
  hechas,
  onMarcar,
  insc,
  inscritos,
  onInscribir,
  lista = [],
}) {
  // La ruta para seguir mejorando va aparte, después de los niveles.
  const delTaller = (t.lecciones ?? []).filter((l) => !nivelDeLeccion(l).ruta)
  const ruta = (t.lecciones ?? []).filter((l) => nivelDeLeccion(l).ruta)
  const av = avanceDelTaller(delTaller, hechas)
  const grupos = porNiveles(av.orden)
  // Un niño de Primaria empieza en el nivel de su curso: a uno de 5.° no se
  // le abre la lección de 1.°. Con varios hijos, la primera sin hacer.
  const suNivel = hijo?.nivel === 'Primaria' && hijo.grado ? nivelDelGrado(hijo.grado) : 0
  const sigueEnSuNivel = suNivel
    ? av.orden.find((l) => nivelDeLeccion(l).nivel === suNivel && !hechas.has(l.id))
    : null
  // Lo que el niño lee en la app antes de la práctica: las lecciones de su nivel.
  const teoria = av.orden.filter((l) => {
    const x = nivelDeLeccion(l)
    return !x.practica && !x.ruta && (!suNivel || !x.nivel || x.nivel === suNivel)
  }).length
  const [abierta, setAbierta] = useState((sigueEnSuNivel ?? av.sigue)?.id ?? '')
  const wa = enlaceInscripcion(t, nombreHijo)
  const pr = practicaDe(t)
  // Sin la tabla de inscripciones (insc null) todo queda como antes: link a la vista.
  const paraEste = hijos.filter((h) => tallerParaHijo(t, h))
  const inscritosAqui = insc
    ? paraEste.filter((h) => insc.some((i) => i.taller_id === t.id && i.hijo_id === h.id))
    : []
  const veLink = !insc || inscritosAqui.length > 0
  const cupo = cupoDelTaller(t, inscritos)
  const arte = arteDelTaller(t)
  return (
    <div className="flex flex-col gap-3">
      {arte?.video ? (
        // preload="none": el video (~4 MB) sólo baja si el papá le da play.
        // Lleva voz en off; los subtítulos quedan a mano para ver el video sin sonido.
        <video
          src={arte.video}
          poster={arte.portada}
          controls
          playsInline
          preload="none"
          className="aspect-video w-full rounded-2xl bg-slate-900 object-cover shadow-sm"
        >
          <track kind="captions" src={arte.subtitulos} srcLang="es" label="Español" />
        </video>
      ) : arte ? (
        <img
          src={arte.portada}
          alt=""
          className="aspect-video w-full rounded-2xl bg-slate-900 object-cover shadow-sm"
        />
      ) : null}
      <div className="flex items-center gap-3 rounded-2xl bg-card p-3.5 shadow-sm">
        <span aria-hidden="true" className="text-4xl">
          {t.emoji || '🎨'}
        </span>
        <div className="min-w-0 flex-1">
          <h2 className="font-display text-xl font-black leading-tight text-slate-800">
            {t.titulo}
          </h2>
          <p className="text-xs text-slate-500">
            {[cursoTexto(t), fechasTexto(t)].filter(Boolean).join(' · ')}
          </p>
        </div>
        <Etiqueta
          etiqueta={{ texto: precioTexto(t.precio_bs), tono: esGratis(t) ? 'gratis' : 'pase' }}
        />
      </div>
      {t.descripcion ? (
        <p className="whitespace-pre-line px-1 text-sm leading-relaxed text-slate-700">
          {t.descripcion}
        </p>
      ) : null}
      <div className="grid grid-cols-2 gap-2">
        <div className="rounded-2xl bg-primary/5 p-3 text-xs leading-snug text-slate-700">
          <b className="block font-display text-sm text-slate-800">📱 1.ª parte · Teoría</b>
          {av.total
            ? `En la app: ${teoria} ${teoria === 1 ? 'lección corta' : 'lecciones cortas'} para leer juntos, a su ritmo.`
            : 'En la app. Las lecciones se publican pronto.'}
        </div>
        <div className="rounded-2xl bg-amber-50 p-3 text-xs leading-snug text-slate-700">
          <b className="block font-display text-sm text-slate-800">👐 2.ª parte · Práctica</b>
          {pr.pendiente
            ? 'Presencial o por clase virtual. Pronto avisamos día y hora.'
            : `${pr.modo}${t.dia_practica ? `, ${t.dia_practica}` : ''}.`}
        </div>
      </div>
      {insc ? (
        <Inscripcion
          t={t}
          hijos={paraEste}
          inscritos={inscritosAqui}
          todas={insc}
          cupo={cupo}
          onInscribir={onInscribir}
        />
      ) : null}
      {av.total ? (
        <section className="rounded-2xl bg-card px-3 py-2.5 shadow-sm">
          <p className="px-1 font-display text-base font-black text-slate-800">
            Lecciones · {av.hechas} de {av.total}
          </p>
          <div className="mx-1 mt-1.5 h-2.5 overflow-hidden rounded-full bg-slate-100">
            <i
              className="block h-full rounded-full bg-success"
              style={{ width: `${Math.round((av.hechas / av.total) * 100)}%` }}
            />
          </div>
          {grupos.map((g) => {
            const info = NIVELES.find((x) => x.n === g.nivel)
            return (
              <div key={g.nivel} className="mt-2">
                {info && arte ? (
                  <img
                    src={arte.niveles[g.nivel - 1]}
                    alt=""
                    loading="lazy"
                    className="mb-1.5 aspect-[4/3] max-h-48 w-full rounded-xl object-cover"
                  />
                ) : null}
                {info ? (
                  <p className="flex flex-wrap items-center gap-1.5 px-1 pt-1 text-xs font-bold text-slate-600">
                    <span className="text-sm font-black text-slate-800">{info.nombre}</span>·{' '}
                    {info.cursos}
                    {g.nivel === suNivel ? (
                      <span className="rounded-full bg-amber-100 px-2 py-0.5 text-[11px] text-amber-800">
                        Aquí empieza {nombreHijo || 'tu hijo'}
                      </span>
                    ) : null}
                  </p>
                ) : null}
                {info && g.lecciones.every((l) => hechas.has(l.id)) ? (
                  <BotonDiploma
                    t={t}
                    nivel={info}
                    apodo={g.nivel === suNivel || !suNivel ? nombreHijo : ''}
                    insignias={ruta.filter((l) => hechas.has(l.id)).length}
                    portada={arte?.portada}
                  />
                ) : null}
                <ol>
                  {g.lecciones.map((l, i) => (
                    <Leccion
                      key={l.id}
                      l={l}
                      n={i + 1}
                      hecha={hechas.has(l.id)}
                      abierta={abierta === l.id}
                      onAbrir={() => setAbierta((x) => (x === l.id ? '' : l.id))}
                      onMarcar={() => onMarcar(l.id, !hechas.has(l.id))}
                    />
                  ))}
                </ol>
              </div>
            )
          })}
        </section>
      ) : null}
      {ruta.length ? (
        <RutaTaller
          lecciones={ruta}
          hechas={hechas}
          onMarcar={onMarcar}
          nombreHijo={nombreHijo}
          siguiente={delCatalogo(t)?.siguiente ?? ''}
          terminoTaller={av.total > 0 && av.hechas === av.total}
        />
      ) : null}
      {inscritosAqui.length ? <MuroLogros t={t} inscritos={inscritosAqui} /> : null}
      <section className="flex flex-col gap-1.5 rounded-2xl bg-amber-50 p-3.5">
        <h3 className="font-display text-base font-black text-slate-800">👐 La práctica en vivo</h3>
        {pr.pendiente ? (
          <p className="text-sm text-slate-700">
            Será presencial o por clase virtual. Pronto avisamos el día, la hora y el lugar o el
            link.
          </p>
        ) : null}
        {t.dia_practica ? (
          <p className="text-sm text-slate-700">
            🗓️ <b>{t.dia_practica}</b>
            {fechasTexto(t) ? ` · ${fechasTexto(t)}` : ''}
          </p>
        ) : null}
        {pr.presencial ? (
          <p className="text-sm text-slate-700">
            📍 <b>Presencial:</b> {t.lugar}
          </p>
        ) : null}
        {pr.presencial && t.mapa_url ? (
          <a
            href={t.mapa_url}
            target="_blank"
            rel="noreferrer"
            className="rounded-xl border-[1.5px] border-border bg-card py-2.5 text-center text-sm font-bold text-primary"
          >
            📍 Ver en el mapa
          </a>
        ) : null}
        {pr.virtual ? (
          veLink ? (
            <ClaseVirtual link={pr.link} />
          ) : (
            <p className="text-sm text-slate-700">
              💻 <b>Clase virtual:</b> el link aparece aquí cuando inscribas a tu hijo.
            </p>
          )
        ) : null}
        {t.llevar ? <p className="text-sm text-slate-700">🎒 Qué necesitan: {t.llevar}</p> : null}
        {t.cupos ? <p className="text-xs text-slate-500">{t.cupos} cupos</p> : null}
      </section>
      {wa && !insc ? (
        <a
          href={wa}
          target="_blank"
          rel="noreferrer"
          className="rounded-xl bg-[#25a35a] py-3 text-center text-[15px] font-bold text-white"
        >
          Inscribir por WhatsApp
        </a>
      ) : null}
      <VotarTaller talleres={lista} />
    </div>
  )
}

/** La lista de talleres y, al tocar uno, su página. */
/** Un taller que todavía no se abre: portada, nombre y «Próximamente», sin lecciones. */
function TallerProximamente({ x }) {
  const arte = arteDelTaller(x)
  return (
    <article className="flex flex-col gap-2 rounded-2xl bg-card p-3.5 opacity-80 shadow-sm">
      {arte ? (
        <div className="relative -mx-3.5 -mt-3.5">
          <img
            src={arte.portada}
            alt=""
            loading="lazy"
            className="aspect-video w-full rounded-t-2xl object-cover grayscale-[40%]"
          />
          <span className="absolute left-2.5 top-2.5 rounded-full bg-violet-700 px-3 py-1 text-xs font-black text-white shadow">
            ⏳ Próximamente
          </span>
        </div>
      ) : null}
      <div className="flex items-start gap-3">
        <span
          aria-hidden="true"
          className="grid h-12 w-12 shrink-0 place-items-center rounded-2xl bg-violet-100 text-3xl"
        >
          {x.emoji || '🎨'}
        </span>
        <span className="min-w-0 flex-1">
          <span className="block font-display text-base font-black leading-tight text-slate-800">
            {x.titulo}
          </span>
          <span className="block text-xs text-slate-500">
            {[cursoTexto(x), 'Pronto abrimos las inscripciones.'].filter(Boolean).join(' · ')}
          </span>
        </span>
        {arte ? null : <Proximamente />}
      </div>
    </article>
  )
}

export function Talleres({ inicial = '', nombreHijo = '', hijos = [] }) {
  const [lista, setLista] = useState(null)
  const [hechas, setHechas] = useState(() => new Set())
  const [abierto, setAbierto] = useState(inicial)
  const [filtro, setFiltro] = useState(hijos.length ? 'curso' : 'todos')
  const [insc, setInsc] = useState(null)
  const [conteo, setConteo] = useState({})
  useEffect(() => {
    let vivo = true
    Promise.all([
      fetchTalleres(),
      fetchMiAvanceTalleres().catch(() => []),
      fetchMisInscripciones().catch(() => null),
      fetchConteoInscritos().catch(() => ({})),
    ])
      .then(([l, a, i, c]) => {
        if (!vivo) return
        setLista(conPrimerTaller(talleresVigentes(l)))
        setHechas(new Set(a))
        setInsc(i)
        setConteo(c)
      })
      .catch(() => vivo && setLista([]))
    return () => {
      vivo = false
    }
  }, [])

  const marcar = (id, hecha) => {
    // Se marca al toque; si la red falla, se vuelve atrás.
    const antes = hechas
    const nuevo = new Set(hechas)
    if (hecha) nuevo.add(id)
    else nuevo.delete(id)
    setHechas(nuevo)
    marcarLeccion(id, hecha).catch(() => setHechas(antes))
  }

  const alInscribir = async (tallerId, hijoId, si) => {
    await inscribir(tallerId, hijoId, si)
    setInsc((xs) =>
      si
        ? [...(xs ?? []), { taller_id: tallerId, hijo_id: hijoId }]
        : (xs ?? []).filter((x) => !(x.taller_id === tallerId && x.hijo_id === hijoId)),
    )
    setConteo((c) => ({ ...c, [tallerId]: Math.max(0, (c[tallerId] ?? 0) + (si ? 1 : -1)) }))
  }

  if (!lista)
    return (
      <BuhoDice titulo="Un momentito" tam="grande">
        Estoy buscando todo para tu familia…
      </BuhoDice>
    )
  // Uno «Próximamente» todavía no se abre: se queda en la lista.
  const t = abierto ? lista.find((x) => x.id === abierto && !x.proximamente) : null
  if (t)
    return (
      <div className="flex flex-col gap-3">
        <button
          type="button"
          onClick={() => setAbierto('')}
          className="self-start rounded-full bg-card px-3 py-1.5 text-sm font-semibold text-primary shadow-sm"
        >
          ← Todos los talleres
        </button>
        <DetalleTaller
          t={t}
          nombreHijo={nombreHijo}
          hijo={hijos.length === 1 ? hijos[0] : null}
          hijos={hijos}
          hechas={hechas}
          onMarcar={marcar}
          insc={insc}
          inscritos={conteo[t.id] ?? 0}
          onInscribir={alInscribir}
          lista={lista}
        />
      </div>
    )
  const visibles =
    filtro === 'gratis'
      ? lista.filter(esGratis)
      : filtro === 'curso'
        ? talleresDeLosHijos(lista, hijos)
        : lista
  if (!lista.length)
    return (
      <div className="flex flex-col gap-3">
        <p className="rounded-2xl bg-card p-5 text-center text-sm text-slate-600 shadow-sm">
          Todavía no hay talleres abiertos. Pronto vas a ver aquí los nuevos.
        </p>
        <VotarTaller talleres={lista} />
      </div>
    )
  return (
    <div className="flex flex-col gap-3">
      <div className="flex gap-1.5">
        {[
          ...(hijos.length
            ? [['curso', hijos.length === 1 ? 'De su curso' : 'De sus cursos']]
            : []),
          ['todos', 'Todos'],
          ['gratis', 'Gratis'],
        ].map(([v, txt]) => (
          <button
            key={v}
            type="button"
            onClick={() => setFiltro(v)}
            className={`rounded-full px-3 py-1.5 text-xs font-bold ${
              filtro === v ? 'bg-slate-800 text-white' : 'bg-card text-slate-600 shadow-sm'
            }`}
          >
            {txt}
          </button>
        ))}
      </div>
      {!visibles.length ? (
        <p className="rounded-2xl bg-card p-4 text-center text-sm text-slate-600 shadow-sm">
          Todavía no hay talleres de este curso. Toca «Todos» para ver los demás.
        </p>
      ) : null}
      <div className="grid items-start gap-3 md:grid-cols-2">
        {visibles.map((x) => {
          if (x.proximamente) return <TallerProximamente key={x.id} x={x} />
          const wa = enlaceInscripcion(x, nombreHijo)
          const n = (x.lecciones ?? []).filter((l) => {
            const y = nivelDeLeccion(l)
            return !y.practica && !y.ruta
          }).length
          return (
            <article key={x.id} className="flex flex-col gap-2 rounded-2xl bg-card p-3.5 shadow-sm">
              {arteDelTaller(x) ? (
                <button type="button" onClick={() => setAbierto(x.id)} className="-mx-3.5 -mt-3.5">
                  <img
                    src={arteDelTaller(x).portada}
                    alt=""
                    loading="lazy"
                    className="aspect-video w-full rounded-t-2xl object-cover"
                  />
                </button>
              ) : null}
              <button
                type="button"
                onClick={() => setAbierto(x.id)}
                className="flex items-start gap-3 text-left"
              >
                <span
                  aria-hidden="true"
                  className="grid h-12 w-12 shrink-0 place-items-center rounded-2xl bg-success/10 text-3xl"
                >
                  {x.emoji || '🎨'}
                </span>
                <span className="min-w-0 flex-1">
                  <span className="block font-display text-base font-black leading-tight text-slate-800">
                    {x.titulo}
                  </span>
                  <Etiqueta
                    etiqueta={{
                      texto: precioTexto(x.precio_bs),
                      tono: esGratis(x) ? 'gratis' : 'pase',
                    }}
                  />
                </span>
              </button>
              <ul className="flex flex-col gap-0.5 text-[13px] leading-snug text-slate-700">
                {cursoTexto(x) || x.cupos ? (
                  <li>
                    👧{' '}
                    {[cursoTexto(x), x.cupos ? `${x.cupos} cupos` : ''].filter(Boolean).join(' · ')}
                  </li>
                ) : null}
                {n ? (
                  <li>📱 1.ª parte: {n === 1 ? '1 lección' : `${n} lecciones`} en la app</li>
                ) : null}
                <li>
                  👐 2.ª parte:{' '}
                  {[
                    practicaDe(x).modo || 'práctica presencial o virtual, por anunciar',
                    x.dia_practica,
                  ]
                    .filter(Boolean)
                    .join(' · ')}
                </li>
                {fechasTexto(x) ? <li>🗓️ {fechasTexto(x)}</li> : null}
              </ul>
              <div className="grid grid-cols-2 gap-2">
                <button
                  type="button"
                  onClick={() => setAbierto(x.id)}
                  className={`rounded-xl border-[1.5px] border-border py-2.5 text-sm font-bold text-primary ${wa ? '' : 'col-span-2'}`}
                >
                  Ver lecciones
                </button>
                {wa ? (
                  <a
                    href={wa}
                    target="_blank"
                    rel="noreferrer"
                    className="rounded-xl bg-[#25a35a] py-2.5 text-center text-sm font-bold text-white"
                  >
                    Inscribir
                  </a>
                ) : null}
              </div>
            </article>
          )
        })}
      </div>
      <VotarTaller talleres={lista} />
    </div>
  )
}
