import { useEffect, useMemo, useRef, useState } from 'react'
import { geoContains, geoDistance, geoGraticule10, geoOrthographic, geoPath } from 'd3-geo'
import { feature } from 'topojson-client'

/**
 * Globo terráqueo que se gira con el dedo (dueño, 19-11-2026: «un globo
 * terráqueo en 3D para que el estudiante pueda ubicar el país y su capital»).
 *
 * Es una proyección ortográfica en SVG (d3-geo): se ve como una esfera y gira
 * como una, pero no usa WebGL, así que anda en los celulares sencillos. El mapa
 * es el de 110m de world-atlas (Natural Earth, dominio público), ~40 KB, y se
 * baja recién al abrir el rincón del explorador.
 */

const T = 300
let mundoCache = null
function cargarMundo() {
  mundoCache ??= import('world-atlas/countries-110m.json').then((m) => {
    const topo = m.default ?? m
    return feature(topo, topo.objects.countries).features
  })
  return mundoCache
}

// La rotación que pone [lon, lat] al frente, un poco inclinada para que se vea esfera.
const rotacionHacia = ([lon, lat]) => [-lon, -lat * 0.85]

/**
 * `foco`: el país a mostrar (se pinta y el globo gira hacia él, con su capital).
 * `onTocar(iso, gradosACapital)`: si viene, el niño puede tocar países.
 * `marcado`: iso de un país tocado por error (se pinta de otro color).
 * `mostrarFoco`: false en el modo «ubícalo», para no regalar la respuesta.
 */
export default function Globo({ foco, mostrarFoco = true, onTocar, marcado = null }) {
  const [paises, setPaises] = useState(null)
  const [rot, setRot] = useState(() =>
    rotacionHacia(foco && mostrarFoco ? foco.capitalEn : [-64, -15]),
  )
  const rotRef = useRef(rot)
  useEffect(() => {
    rotRef.current = rot
  }, [rot])
  const arrastre = useRef(null)
  const anim = useRef(0)
  const svg = useRef(null)

  useEffect(() => {
    let vivo = true
    cargarMundo().then((f) => vivo && setPaises(f))
    return () => {
      vivo = false
    }
  }, [])

  // Gira suave hacia el país cuando cambia el foco (y se debe mostrar).
  const destino = foco && mostrarFoco ? foco.cod : null
  useEffect(() => {
    if (!destino) return undefined
    const [l1, p1] = rotacionHacia(foco.capitalEn)
    const [l0, p0] = rotRef.current
    const dl = ((((l1 - l0) % 360) + 540) % 360) - 180
    const t0 = performance.now()
    const paso = (t) => {
      const k = Math.min(1, (t - t0) / 900)
      const e = k < 0.5 ? 2 * k * k : 1 - (-2 * k + 2) ** 2 / 2
      setRot([l0 + dl * e, p0 + (p1 - p0) * e])
      if (k < 1) anim.current = requestAnimationFrame(paso)
    }
    cancelAnimationFrame(anim.current)
    anim.current = requestAnimationFrame(paso)
    return () => cancelAnimationFrame(anim.current)
    // Sólo cuando cambia el país; foco.capitalEn va con él.
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [destino])

  const proy = useMemo(
    () =>
      geoOrthographic()
        .scale(T / 2 - 6)
        .translate([T / 2, T / 2])
        .rotate(rot)
        .clipAngle(90),
    [rot],
  )
  const path = geoPath(proy)
  const centro = [-rot[0], -rot[1]]
  const capitalVisible =
    foco && mostrarFoco && geoDistance(centro, foco.capitalEn) < Math.PI / 2 - 0.05
  const capitalXY = capitalVisible ? proy(foco.capitalEn) : null

  const punto = (ev) => {
    const r = svg.current.getBoundingClientRect()
    return [((ev.clientX - r.left) * T) / r.width, ((ev.clientY - r.top) * T) / r.height]
  }
  const abajo = (ev) => {
    cancelAnimationFrame(anim.current)
    ev.currentTarget.setPointerCapture?.(ev.pointerId)
    arrastre.current = { x: ev.clientX, y: ev.clientY, rot: rotRef.current, movio: false }
  }
  const mover = (ev) => {
    const a = arrastre.current
    if (!a) return
    const dx = ev.clientX - a.x
    const dy = ev.clientY - a.y
    if (Math.abs(dx) + Math.abs(dy) > 6) a.movio = true
    const k = 180 / (svg.current.getBoundingClientRect().width || T)
    setRot([a.rot[0] + dx * k, Math.max(-80, Math.min(80, a.rot[1] - dy * k))])
  }
  const arriba = (ev) => {
    const a = arrastre.current
    arrastre.current = null
    if (!a || a.movio || !onTocar || !paises) return
    const lonlat = proy.invert(punto(ev))
    if (!lonlat || geoDistance(centro, lonlat) > Math.PI / 2) return
    const f = paises.find((p) => geoContains(p, lonlat))
    const grados = foco ? (geoDistance(lonlat, foco.capitalEn) * 180) / Math.PI : Infinity
    onTocar(f?.id ?? null, grados)
  }

  return (
    <div className="terraqueo">
      <svg
        ref={svg}
        viewBox={`0 0 ${T} ${T}`}
        role="img"
        aria-label={foco && mostrarFoco ? `Globo terráqueo: ${foco.nombre}` : 'Globo terráqueo'}
        onPointerDown={abajo}
        onPointerMove={mover}
        onPointerUp={arriba}
        onPointerCancel={() => (arrastre.current = null)}
      >
        <defs>
          <radialGradient id="terraqueo-mar" cx="38%" cy="32%" r="75%">
            <stop offset="0%" stopColor="#bfe3f5" />
            <stop offset="60%" stopColor="#5fa8d3" />
            <stop offset="100%" stopColor="#2d6f9e" />
          </radialGradient>
          <radialGradient id="terraqueo-luz" cx="35%" cy="30%" r="70%">
            <stop offset="0%" stopColor="#fff" stopOpacity="0.35" />
            <stop offset="55%" stopColor="#fff" stopOpacity="0" />
            <stop offset="100%" stopColor="#0b2740" stopOpacity="0.35" />
          </radialGradient>
        </defs>
        <path d={path({ type: 'Sphere' })} fill="url(#terraqueo-mar)" />
        <path d={path(geoGraticule10())} className="terraqueo-reticula" />
        {paises
          ? paises.map((p) => {
              const d = path(p)
              if (!d) return null
              const clase =
                foco && mostrarFoco && p.id === foco.iso
                  ? 'foco'
                  : p.id === marcado
                    ? 'marcado'
                    : ''
              return (
                <path
                  key={p.id + (p.properties?.name ?? '')}
                  d={d}
                  className={`terraqueo-pais ${clase}`}
                />
              )
            })
          : null}
        <path d={path({ type: 'Sphere' })} fill="url(#terraqueo-luz)" pointerEvents="none" />
        {capitalXY ? (
          <g className="terraqueo-capital" transform={`translate(${capitalXY[0]} ${capitalXY[1]})`}>
            <circle r="4.5" />
            <text y="-9" textAnchor="middle">
              ★ {foco.capital}
            </text>
          </g>
        ) : null}
      </svg>
      {!paises ? <span className="terraqueo-cargando">Cargando el globo…</span> : null}
    </div>
  )
}
