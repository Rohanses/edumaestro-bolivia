import { useEffect, useMemo, useRef, useState } from 'react'
import {
  geoArea,
  geoCentroid,
  geoContains,
  geoDistance,
  geoGraticule10,
  geoOrthographic,
  geoPath,
} from 'd3-geo'
import { feature } from 'topojson-client'
import { banderaDe } from '../../lib/juegosFamilia/explorador.js'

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

/**
 * La parte principal del país (Francia sin la Guayana, EE. UU. sin Alaska):
 * sobre ella se estira la bandera, para que no quede repartida en un recuadro
 * enorme que casi no se ve.
 */
const partes = (f) =>
  f.geometry.type === 'MultiPolygon'
    ? f.geometry.coordinates.map((coordinates) => ({ type: 'Polygon', coordinates }))
    : [f.geometry]

function partePrincipal(f) {
  let mejor = null
  let area = -1
  for (const g of partes(f)) {
    const a = geoArea(g)
    if (a > area) [mejor, area] = [g, a]
  }
  return mejor
}

/**
 * Cuánto acercar para que el país se vea grande y su bandera se reconozca:
 * Brasil casi no necesita, Bélgica mucho. El globo se ve por una ventana
 * redonda, así que aun de cerca se entiende que es un globo.
 */
function zoomPara(f) {
  const g = partePrincipal(f)
  const c = geoCentroid(g)
  const r = Math.max(...g.coordinates[0].map((v) => geoDistance(c, v)))
  return Math.max(1, Math.min(9, 0.3 / Math.sin(Math.max(r, 0.01))))
}

const ZOOM_MAX = 12

// La rotación que pone [lon, lat] al centro del globo.
const rotacionHacia = ([lon, lat]) => [-lon, -lat]

/**
 * `foco`: el país a mostrar (se pinta y el globo gira hacia él, con su capital).
 * `onTocar(iso, gradosACapital)`: si viene, el niño puede tocar países.
 * `marcado`: iso de un país tocado por error (se pinta de otro color).
 * `mostrarFoco`: false en el modo «ubícalo», para no regalar la respuesta.
 */
export default function Globo({ foco, mostrarFoco = true, onTocar, marcado = null }) {
  const [paises, setPaises] = useState(null)
  const [vista, setVista] = useState(() => ({
    rot: rotacionHacia(foco && mostrarFoco ? foco.capitalEn : [-64, -15]),
    z: 1,
  }))
  const { rot, z } = vista
  const setRot = (r) => setVista((v) => ({ ...v, rot: r }))
  const vistaRef = useRef(vista)
  useEffect(() => {
    vistaRef.current = vista
  }, [vista])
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

  const animarA = (rot1, z1) => {
    const {
      rot: [l0, p0],
      z: z0,
    } = vistaRef.current
    const [l1, p1] = rot1
    const dl = ((((l1 - l0) % 360) + 540) % 360) - 180
    const t0 = performance.now()
    const paso = (t) => {
      const k = Math.min(1, (t - t0) / 1100)
      const e = k < 0.5 ? 2 * k * k : 1 - (-2 * k + 2) ** 2 / 2
      setVista({ rot: [l0 + dl * e, p0 + (p1 - p0) * e], z: z0 + (z1 - z0) * e })
      if (k < 1) anim.current = requestAnimationFrame(paso)
    }
    cancelAnimationFrame(anim.current)
    anim.current = requestAnimationFrame(paso)
  }

  // Gira y se acerca al país cuando hay que mostrarlo; si no (nueva pregunta
  // del modo «ubícalo»), se aleja para que vuelva a buscar en el globo entero.
  const destino = `${foco?.cod}-${Boolean(foco && mostrarFoco)}-${Boolean(paises)}`
  useEffect(() => {
    const f = foco && mostrarFoco && paises?.find((p) => p.id === foco.iso)
    if (f) animarA(rotacionHacia(geoCentroid(partePrincipal(f))), zoomPara(f))
    else if (vistaRef.current.z !== 1) animarA(vistaRef.current.rot, 1)
    return () => cancelAnimationFrame(anim.current)
    // Sólo cuando cambia lo que se muestra (`destino` lo resume).
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [destino])

  const proy = useMemo(
    () =>
      geoOrthographic()
        .scale((T / 2 - 6) * z)
        .translate([T / 2, T / 2])
        .rotate(rot)
        .clipAngle(90),
    [rot, z],
  )
  const path = geoPath(proy)
  const centro = [-rot[0], -rot[1]]
  const capitalVisible =
    foco && mostrarFoco && geoDistance(centro, foco.capitalEn) < Math.PI / 2 - 0.05
  const capitalXY = capitalVisible ? proy(foco.capitalEn) : null
  // El nombre de la capital va arriba del país, para no tapar su bandera.
  const fFoco = capitalXY && paises?.find((p) => p.id === foco.iso)
  const arribaDelPais = fFoco ? path.bounds(partePrincipal(fFoco))[0][1] : null
  const textoY =
    capitalXY && Number.isFinite(arribaDelPais)
      ? Math.max(14, Math.min(capitalXY[1] - 9, arribaDelPais - 5)) - capitalXY[1]
      : -9

  // Dueño, 19-11-2026: «que lo pinte de los colores de su bandera para que
  // ayude más a recordar». La bandera, recortada con la forma del país.
  const banderaEnPais = () => {
    if (!paises || !foco || !mostrarFoco) return null
    const f = paises.find((p) => p.id === foco.iso)
    const d = f && path(f)
    if (!d) return null
    // Una bandera por cada parte del país (islas, Alaska…), cada una
    // estirada sobre su propio recuadro.
    return (
      <g pointerEvents="none">
        {partes(f).map((g, i) => {
          const dg = path(g)
          if (!dg) return null
          const [[x0, y0], [x1, y1]] = path.bounds(g)
          if (!(x1 - x0 > 0.5 && y1 - y0 > 0.5)) return null
          return (
            <g key={i}>
              <clipPath id={`terraqueo-forma-${i}`}>
                <path d={dg} />
              </clipPath>
              <image
                href={banderaDe(foco.cod)}
                x={x0}
                y={y0}
                width={x1 - x0}
                height={y1 - y0}
                preserveAspectRatio="none"
                clipPath={`url(#terraqueo-forma-${i})`}
              />
            </g>
          )
        })}
        <path d={d} className="terraqueo-borde" />
      </g>
    )
  }

  const punto = (ev) => {
    const r = svg.current.getBoundingClientRect()
    return [((ev.clientX - r.left) * T) / r.width, ((ev.clientY - r.top) * T) / r.height]
  }
  const abajo = (ev) => {
    cancelAnimationFrame(anim.current)
    ev.currentTarget.setPointerCapture?.(ev.pointerId)
    arrastre.current = { x: ev.clientX, y: ev.clientY, rot: vistaRef.current.rot, movio: false }
  }
  const mover = (ev) => {
    const a = arrastre.current
    if (!a) return
    const dx = ev.clientX - a.x
    const dy = ev.clientY - a.y
    if (Math.abs(dx) + Math.abs(dy) > 6) a.movio = true
    const k = 180 / (svg.current.getBoundingClientRect().width || T) / z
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
        {banderaEnPais()}
        <path d={path({ type: 'Sphere' })} fill="url(#terraqueo-luz)" pointerEvents="none" />
        {capitalXY ? (
          <g className="terraqueo-capital" transform={`translate(${capitalXY[0]} ${capitalXY[1]})`}>
            <circle r="4.5" />
            <text y={textoY} textAnchor="middle">
              ★ {foco.capital}
            </text>
          </g>
        ) : null}
      </svg>
      <div className="terraqueo-zoom">
        <button
          type="button"
          aria-label="Acercar"
          onClick={() => animarA(rot, Math.min(ZOOM_MAX, z * 1.6))}
        >
          ＋
        </button>
        <button
          type="button"
          aria-label="Alejar"
          onClick={() => animarA(rot, Math.max(1, z / 1.6))}
        >
          −
        </button>
      </div>
      {!paises ? <span className="terraqueo-cargando">Cargando el globo…</span> : null}
    </div>
  )
}
