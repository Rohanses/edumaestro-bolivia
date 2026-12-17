import { useEffect, useState } from 'react'
import { useTalleres } from './useTalleres.js'
import { talleresDeLosHijos } from '../../lib/talleresFamilia.js'
import { fetchMisInscripciones } from '../../lib/talleresQueries.js'
import { arteDelTaller } from '../../lib/talleresCatalogo.js'
import {
  OFERTA_TALLERES,
  avisarAPapas,
  borrarAviso,
  burbujaEscondidaHoy,
  esconderBurbujaHoy,
  leerAvisos,
  nombres,
} from '../../lib/talleresOferta.js'

/**
 * La burbuja de los talleres de vacaciones (ver lib/talleresOferta.js). Flota
 * en la esquina, con un letrero que la rodea (dueño, 12-12-2026; desde el 17-12
 * dice «TALLER EN VIVO»), y al tocarla abre un globo con la oferta.
 *
 * modo 'papas': la oferta y «Ver e inscribir». modo 'nino': el video y «Avisar
 * a papá o mamá». `ocultar` la quita cuando ya no hace falta (niño inscrito).
 */
export default function BurbujaTalleres({ modo, hijos = [], onVer, ocultar = false }) {
  const todos = useTalleres()
  // Los que dicen «Próximamente» no se ofrecen todavía en la burbuja.
  const talleres = todos ? talleresDeLosHijos(todos, hijos).filter((t) => !t.proximamente) : []
  const conArte = talleres.filter((t) => arteDelTaller(t))
  const [cerrada, setCerrada] = useState(() => burbujaEscondidaHoy(modo))
  const [abierta, setAbierta] = useState(false)
  const [foto, setFoto] = useState(0)
  const [verVideo, setVerVideo] = useState(false)
  const [avisado, setAvisado] = useState(false)
  // Ya no hace falta cuando cada niño tiene su lugar en algún taller.
  const [yaInscritos, setYaInscritos] = useState(false)
  // Por los ids y no por el arreglo: Familia arma `[elegido]` nuevo en cada render.
  const ids = hijos.map((h) => h.id).join(',')
  useEffect(() => {
    let vivo = true
    const lista = ids ? ids.split(',') : []
    fetchMisInscripciones()
      .then((xs) => {
        if (vivo && xs && lista.length && lista.every((id) => xs.some((i) => i.hijo_id === id)))
          setYaInscritos(true)
      })
      .catch(() => {})
    return () => {
      vivo = false
    }
  }, [ids])
  const avisos =
    modo === 'papas' ? leerAvisos().filter((a) => hijos.some((h) => h.id === a.id)) : []

  // La foto de la burbuja pasa entre los talleres, para que se note que hay varios.
  // Con el globo abierto se queda quieta: antes seguía cambiando cada 3 s y el
  // video cambiaba de taller a medio reproducir, así que se cortaba al segundo
  // (dueño, 17-12-2026: «reproduce por un segundo y se corta»).
  useEffect(() => {
    if (conArte.length < 2 || abierta) return undefined
    const id = setInterval(() => setFoto((k) => (k + 1) % conArte.length), 3000)
    return () => clearInterval(id)
  }, [conArte.length, abierta])

  if (ocultar || yaInscritos || cerrada || !talleres.length) return null
  const t = conArte[foto % Math.max(1, conArte.length)] ?? talleres[0]
  const arte = arteDelTaller(t)
  const hijo = hijos.length === 1 ? hijos[0] : null
  const nombre = hijo?.apodo ?? ''

  const cerrar = (e) => {
    e.stopPropagation()
    esconderBurbujaHoy(modo)
    setCerrada(true)
  }
  const ver = () => {
    for (const a of avisos) borrarAviso(a.id)
    onVer?.()
  }

  return (
    <div className="pointer-events-none fixed bottom-[max(1rem,env(safe-area-inset-bottom))] right-3 z-40 flex flex-col items-end gap-3">
      {abierta ? (
        <div
          role="dialog"
          aria-label="Talleres"
          className="burbuja-globo pointer-events-auto relative w-[17rem] overflow-hidden rounded-3xl bg-card shadow-2xl"
        >
          {verVideo && arte?.video ? (
            <video
              key={arte.video}
              src={arte.video}
              poster={arte.portada}
              controls
              autoPlay
              playsInline
              className="aspect-video w-full bg-slate-900 object-cover"
            >
              <track kind="captions" src={arte.subtitulos} srcLang="es" label="Español" />
            </video>
          ) : arte ? (
            <img src={arte.portada} alt="" className="aspect-video w-full object-cover" />
          ) : null}
          <div className="flex flex-col gap-1.5 p-3 text-sm text-slate-700">
            {modo === 'nino' ? (
              <>
                <b className="font-display text-lg font-black leading-tight text-slate-800">
                  🎉 ¡{nombre ? `${nombre}, mira` : 'Mira'} esto!
                </b>
                <p className="text-[13px] leading-snug">
                  {talleres.length === 1
                    ? `Hay un taller en vivo para ti y tu familia: ${talleres[0].titulo}.`
                    : `Hay talleres para niños como tú: ${nombres(talleres.map((x) => x.titulo))}.`}
                </p>
                {arte?.video && !verVideo ? (
                  <button
                    type="button"
                    onClick={() => setVerVideo(true)}
                    className="boton-familia !py-2.5 !text-base"
                  >
                    ▶ Ver el video
                  </button>
                ) : null}
                <button
                  type="button"
                  disabled={avisado}
                  onClick={() => {
                    for (const h of hijos) avisarAPapas(h)
                    setAvisado(true)
                  }}
                  className="rounded-xl border-[1.5px] border-border bg-card py-2.5 text-sm font-bold text-primary disabled:text-success"
                >
                  {avisado ? '✓ Listo, ya les avisamos' : '📣 Avisar a papá o mamá'}
                </button>
              </>
            ) : (
              <>
                {avisos.length ? (
                  <p className="rounded-xl bg-amber-100 px-2.5 py-1.5 text-xs font-bold text-amber-900">
                    📣 {nombres(avisos.map((a) => a.apodo))}{' '}
                    {avisos.length === 1 ? 'quiere' : 'quieren'} entrar a un taller
                  </p>
                ) : null}
                <b className="font-display text-lg font-black leading-tight text-slate-800">
                  {talleres.length === 1
                    ? `${talleres[0].emoji || '🎁'} ¡${talleres[0].titulo}!`
                    : `🎁 ¡Talleres${nombre ? ` para ${nombre}` : ''}!`}
                </b>
                <p className="text-xs text-slate-500">
                  {talleres.length === 1
                    ? [talleres[0].dia_practica, 'gratis, por videollamada']
                        .filter(Boolean)
                        .join(' · ')
                    : `🎁 ${OFERTA_TALLERES.titulo}: el primero que elijas no cuesta nada.`}
                </p>
                <ul
                  className={`my-1 flex flex-col gap-0.5 text-[13px] ${talleres.length === 1 ? 'hidden' : ''}`}
                >
                  {talleres.slice(0, 4).map((x) => (
                    <li key={x.id}>
                      {x.emoji || '🎨'} {x.titulo}
                    </li>
                  ))}
                </ul>
                <button type="button" onClick={ver} className="boton-familia !py-2.5 !text-base">
                  ✋ Ver e inscribir
                </button>
              </>
            )}
          </div>
        </div>
      ) : null}
      <div className="burbuja-flota pointer-events-auto relative h-[6.5rem] w-[6.5rem]">
        {/* El letrero da la vuelta a la burbuja: un texto sobre un círculo. */}
        <svg viewBox="0 0 104 104" aria-hidden="true" className="burbuja-gira absolute inset-0">
          <defs>
            <path id="burbuja-aro" d="M52,52 m-44,0 a44,44 0 1,1 88,0 a44,44 0 1,1 -88,0" />
          </defs>
          <circle cx="52" cy="52" r="50" className="fill-amber-300" />
          <text fontSize="11" fontWeight="900" letterSpacing="1.6" className="burbuja-letrero">
            <textPath href="#burbuja-aro" startOffset="0">
              TALLER EN VIVO ★ GRATIS ★ EN VIVO ★
            </textPath>
          </text>
        </svg>
        <button
          type="button"
          onClick={() => setAbierta((x) => !x)}
          aria-expanded={abierta}
          aria-label={abierta ? 'Cerrar la oferta de talleres' : 'Ver los talleres'}
          className="absolute inset-[15%] overflow-hidden rounded-full border-[3px] border-white bg-primary shadow-lg"
        >
          {arte ? (
            <img src={arte.icono} alt="" className="h-full w-full object-cover" />
          ) : (
            <span className="text-3xl">{t.emoji || '🎨'}</span>
          )}
        </button>
        <span
          aria-hidden="true"
          className="burbuja-regalo pointer-events-none absolute -left-1 top-0 grid h-8 w-8 place-items-center rounded-full bg-white text-lg shadow"
        >
          🎁
        </span>
        {modo === 'papas' && avisos.length ? (
          <span className="pointer-events-none absolute -bottom-1 left-1/2 -translate-x-1/2 whitespace-nowrap rounded-full bg-danger px-2 py-0.5 text-[10px] font-black text-white">
            📣 {avisos.length === 1 ? avisos[0].apodo || 'Tu hijo' : `${avisos.length} niños`}
          </span>
        ) : null}
        <button
          type="button"
          onClick={cerrar}
          aria-label="Esconder la burbuja por hoy"
          className="absolute -right-1 top-0 grid h-7 w-7 place-items-center rounded-full bg-white text-xs font-bold text-slate-500 shadow"
        >
          ✕
        </button>
      </div>
    </div>
  )
}
