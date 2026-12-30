import { useSearchParams } from 'react-router-dom'
import { useEffect, useState } from 'react'
import Card from '../components/ui/Card.jsx'
import { CabeceraAzul } from '../components/DisenoH.jsx'
import { useAuth } from '../hooks/useAuth.js'
import { useRecarga } from '../hooks/recargaContext.js'
import { useToast } from '../components/ui/Toast.jsx'
import { creditosDe, esIlimitado } from '../lib/planes.js'
import {
  COSTO_PACK,
  ESCENAS,
  FOTOS,
  GUIAS,
  MEJORAS,
  PACKS,
  PRONTO,
  accionDescarga,
  hojasDe,
  miniaturaDe,
  motivoPack,
  packComprado,
  pdfDe,
} from '../lib/packsDidacticos.js'
import { comprarPack, fetchComprasPacks } from '../lib/packsQueries.js'
import { descargarEnlace } from '../lib/descargarArchivo.js'

/**
 * «Packs didácticos»: estrategias listas para el aula de Inicial y Primaria.
 * Se ven gratis; el PDF (guía + hojas) se baja gratis o con créditos, en blanco
 * y negro para colorear o a colores. Los datos están en lib/packsDidacticos.js.
 */

// La versión que eligió la maestra se recuerda en este navegador: es solo una comodidad,
// si no se puede leer se ofrece la de colorear.
const CLAVE_VERSION = 'packs-version'
function versionGuardada() {
  try {
    return localStorage.getItem(CLAVE_VERSION) === 'color'
  } catch {
    return false
  }
}
function guardarVersion(color) {
  try {
    localStorage.setItem(CLAVE_VERSION, color ? 'color' : 'bn')
  } catch {
    /* sin almacenamiento: la elección vale solo para esta visita */
  }
}
// Colores del aguayo: dan identidad boliviana a la sección en pantalla. Las hojas
// impresas van en blanco y negro (estilo «Para colorear»), porque casi todo se fotocopia.
const AGUAYO = ['#c2185b', '#f08a24', '#23845a', '#f5c13d', '#26408b']
const COLORES = ['bg-[#c2185b]', 'bg-[#f08a24]', 'bg-[#23845a]', 'bg-[#26408b]']

function Aguayo({ className = '' }) {
  const franjas = [AGUAYO[0], AGUAYO[3], AGUAYO[2], '#ffffff', AGUAYO[1], AGUAYO[4], AGUAYO[0]]
  return (
    <div className={`flex h-2.5 flex-col ${className}`} aria-hidden="true">
      {franjas.map((c, i) => (
        <div key={i} className="flex-1" style={{ background: c }} />
      ))}
    </div>
  )
}
const TONOS_GRUPO = [
  'border-danger/40 bg-danger/5',
  'border-accent/50 bg-accent-soft',
  'border-success/40 bg-success/5',
  'border-primary/30 bg-primary/5',
]
const EMOJIS_GRUPO = ['🟥', '🟨', '🟩', '🟦']

/* ---------- Ilustraciones de muestra (SVG propio) ---------- */

function Nino({ x, y, piel = '#c98b5e', ropa = '#1e5bb8', pelo = '#2a2622', s = 1 }) {
  return (
    <g transform={`translate(${x} ${y}) scale(${s})`}>
      <rect x="-11" y="14" width="22" height="26" rx="9" fill={ropa} />
      <circle cx="0" cy="4" r="12" fill={piel} />
      <path d="M-12 2 Q-11 -10 0 -10 Q11 -10 12 2 Q6 -4 0 -4 Q-6 -4 -12 2Z" fill={pelo} />
      <circle cx="-4" cy="5" r="1.4" fill="#2a2622" />
      <circle cx="4" cy="5" r="1.4" fill="#2a2622" />
      <path
        d="M-3.5 9.5 Q0 12 3.5 9.5"
        stroke="#2a2622"
        strokeWidth="1.3"
        fill="none"
        strokeLinecap="round"
      />
    </g>
  )
}

function Billete({ x, y, v, c = '#7cc49a', r = 0 }) {
  return (
    <g transform={`translate(${x} ${y}) rotate(${r})`}>
      <rect width="34" height="18" rx="3" fill={c} stroke="#2a2622" strokeOpacity=".25" />
      <circle cx="9" cy="9" r="5" fill="#fff" fillOpacity=".55" />
      <text x="24" y="13" fontSize="9" fontWeight="800" textAnchor="middle" fill="#1f3d2c">
        {v}
      </text>
    </g>
  )
}

// Ilustraciones del banco de imágenes (public/packs). Los dibujos SVG quedan de respaldo
// para los packs que todavía no tienen la suya.

function Dibujo({ tipo, className = '' }) {
  if (FOTOS[tipo])
    return (
      <img
        src={`/packs/${tipo}.jpg`}
        alt={FOTOS[tipo]}
        className={`${className} rounded-2xl object-cover`}
      />
    )
  const comun = { viewBox: '0 0 320 180', className, role: 'img' }
  if (tipo === 'tiendita')
    return (
      <svg {...comun} aria-label="Niños comprando en la tiendita del curso">
        <rect x="70" y="40" width="180" height="16" rx="4" fill="#c0392f" />
        {[0, 1, 2, 3, 4, 5].map((i) => (
          <path
            key={i}
            d={`M${70 + i * 30} 56 h30 v10 q-15 10 -30 0z`}
            fill={i % 2 ? '#fff' : '#e0873f'}
          />
        ))}
        <rect x="80" y="66" width="160" height="70" rx="6" fill="#fff8ee" stroke="#d6c9b8" />
        <rect x="70" y="128" width="180" height="22" rx="5" fill="#a0673a" />
        {[
          [92, 82, '#f4d35e', 'Bs 12'],
          [132, 76, '#7cc49a', 'Bs 35'],
          [172, 84, '#e07a5f', 'Bs 8'],
          [206, 78, '#4a83d8', 'Bs 120'],
        ].map(([x, y, c, p]) => (
          <g key={p}>
            <rect x={x} y={y} width="26" height="40" rx="5" fill={c} />
            <rect x={x + 2} y={y + 44} width="24" height="10" rx="2" fill="#fff" stroke="#d6c9b8" />
            <text
              x={x + 14}
              y={y + 52}
              fontSize="7"
              textAnchor="middle"
              fontWeight="700"
              fill="#3d372f"
            >
              {p}
            </text>
          </g>
        ))}
        <Nino x={40} y={112} ropa="#286b48" />
        <Nino x={282} y={112} ropa="#1e5bb8" pelo="#5a3b22" piel="#b97a4f" />
        <Billete x={8} y={150} v="10" r={-12} />
        <Billete x={270} y={152} v="50" c="#f4a261" r={10} />
      </svg>
    )
  if (tipo === 'teatro')
    return (
      <svg {...comun} aria-label="Niños leyendo un guion en voz alta">
        <path d="M30 20 h260 v18 q-130 24 -260 0z" fill="#1e5bb8" />
        <path d="M30 20 v140 q30 -60 18 -122z M290 20 v140 q-30 -60 -18 -122z" fill="#003da5" />
        <rect x="40" y="150" width="240" height="14" rx="4" fill="#a0673a" />
        {[100, 160, 220].map((x, i) => (
          <g key={x}>
            <Nino
              x={x}
              y={104}
              ropa={['#e0873f', '#286b48', '#c0392f'][i]}
              pelo={i === 1 ? '#5a3b22' : '#2a2622'}
            />
            <rect x={x - 12} y={122} width="24" height="17" rx="2" fill="#fff" stroke="#d6c9b8" />
            <path
              d={`M${x - 8} 127 h16 M${x - 8} 131 h12 M${x - 8} 135 h14`}
              stroke="#9a8e7e"
              strokeWidth="1.2"
            />
          </g>
        ))}
        <path
          d="M120 60 q10 -14 22 -4"
          stroke="#e0873f"
          strokeWidth="3"
          fill="none"
          strokeLinecap="round"
        />
        <text x="162" y="64" fontSize="18" textAnchor="middle">
          🎭
        </text>
      </svg>
    )
  if (tipo === 'rincones')
    return (
      <svg {...comun} aria-label="Aula de Inicial organizada en rincones">
        <rect x="20" y="120" width="280" height="44" rx="8" fill="#f3ede4" />
        {[
          [36, '#4a83d8', '🧱'],
          [106, '#e0873f', '🎨'],
          [176, '#286b48', '📚'],
          [246, '#c0392f', '🏠'],
        ].map(([x, c, e]) => (
          <g key={x}>
            <rect
              x={x}
              y="44"
              width="58"
              height="66"
              rx="10"
              fill="#fff"
              stroke={c}
              strokeWidth="3"
            />
            <rect x={x} y="44" width="58" height="16" rx="8" fill={c} />
            <text x={x + 29} y="94" fontSize="26" textAnchor="middle">
              {e}
            </text>
          </g>
        ))}
        <Nino x={70} y={128} s={0.8} ropa="#e0873f" />
        <Nino x={160} y={130} s={0.8} ropa="#4a83d8" pelo="#5a3b22" />
        <Nino x={250} y={128} s={0.8} ropa="#286b48" />
      </svg>
    )
  return (
    <svg {...comun} aria-label="Niños aplaudiendo sílabas">
      {[
        [70, 'MA'],
        [160, 'RI'],
        [250, 'PO'],
      ].map(([x, s], i) => (
        <g key={s}>
          <circle cx={x} cy="48" r="24" fill={['#dcb2e3', '#f4d35e', '#a6dbb3'][i]} />
          <text x={x} y="56" fontSize="20" fontWeight="900" textAnchor="middle" fill="#3d372f">
            {s}
          </text>
          <Nino x={x} y={110} ropa={['#8e44ad', '#e0873f', '#286b48'][i]} />
          <text x={x + 20} y={104} fontSize="16">
            👏
          </text>
        </g>
      ))}
      <text x="160" y="172" fontSize="12" fontWeight="800" textAnchor="middle" fill="#7a3b95">
        ma · ri · po · sa
      </text>
    </svg>
  )
}

/* Paso a paso de la tiendita: billetes → dibujo → números. */
function PasoToco() {
  return (
    <svg viewBox="0 0 160 110" className="h-full w-full" aria-label="Contar con billetes">
      <Billete x={14} y={20} v="100" c="#4a83d8" />
      <Billete x={54} y={20} v="10" />
      <Billete x={54} y={44} v="10" />
      <Billete x={94} y={20} v="1" c="#f4d35e" />
      <Billete x={94} y={44} v="1" c="#f4d35e" />
      <Billete x={94} y={68} v="1" c="#f4d35e" />
      <text x="80" y="104" fontSize="10" textAnchor="middle" fontWeight="700" fill="#5f564b">
        Bs 123
      </text>
    </svg>
  )
}
function PasoDibujo() {
  return (
    <svg
      viewBox="0 0 160 110"
      className="h-full w-full"
      aria-label="Dibujar centenas, decenas y unidades"
    >
      <rect
        x="18"
        y="18"
        width="40"
        height="40"
        fill="#cfe0fb"
        stroke="#1e5bb8"
        strokeWidth="1.5"
      />
      {[0, 1].map((i) => (
        <rect
          key={i}
          x={72 + i * 12}
          y="18"
          width="7"
          height="40"
          fill="#bfe5cc"
          stroke="#286b48"
          strokeWidth="1.5"
        />
      ))}
      {[0, 1, 2].map((i) => (
        <rect
          key={i}
          x={110 + i * 12}
          y="50"
          width="8"
          height="8"
          fill="#fbe7a1"
          stroke="#a85a1c"
          strokeWidth="1.5"
        />
      ))}
      <text x="80" y="90" fontSize="10" textAnchor="middle" fontWeight="700" fill="#5f564b">
        1 cuadrado · 2 barras · 3 puntos
      </text>
    </svg>
  )
}
function PasoEscribo() {
  return (
    <svg
      viewBox="0 0 160 110"
      className="h-full w-full"
      aria-label="Escribir la operación en columnas"
    >
      <rect x="30" y="8" width="100" height="92" rx="6" fill="#fff" stroke="#d6c9b8" />
      {[0, 1, 2, 3].map((i) => (
        <path key={i} d={`M38 ${30 + i * 18} h84`} stroke="#e8ded1" />
      ))}
      <g
        fontFamily="'Patrick Hand', 'Comic Sans MS', cursive"
        fontSize="17"
        fill="#1e5bb8"
        textAnchor="end"
      >
        <text x="112" y="34">
          123
        </text>
        <text x="112" y="52">
          + 48
        </text>
        <path d="M70 58 h44" stroke="#1e5bb8" strokeWidth="1.6" />
        <text x="112" y="76" fill="#286b48">
          171
        </text>
      </g>
      <text x="62" y="22" fontSize="9" fill="#e0873f" fontWeight="800">
        1
      </text>
    </svg>
  )
}

/* Miniatura de una hoja para imprimir. */
function Hoja({ titulo, children, bloqueada, src }) {
  return (
    <figure className="relative">
      <div
        className={`aspect-[3/4] overflow-hidden rounded-lg border border-border bg-white shadow-sm ${
          src ? '' : 'p-2'
        } ${bloqueada ? 'blur-[2px]' : ''}`}
      >
        {src ? (
          <img src={src} alt="" loading="lazy" className="h-full w-full object-cover object-top" />
        ) : (
          <>
            <div className="mb-1 h-1.5 w-1/2 rounded bg-slate-300" />
            {children}
          </>
        )}
      </div>
      {bloqueada && (
        <span
          className="absolute inset-0 flex items-center justify-center text-xl"
          aria-hidden="true"
        >
          🔒
        </span>
      )}
      <figcaption className="mt-1 text-center text-[11px] font-semibold leading-tight text-slate-600">
        {titulo}
      </figcaption>
    </figure>
  )
}

const lineas = (n) => (
  <div className="space-y-1">
    {Array.from({ length: n }).map((_, i) => (
      <div
        key={i}
        className="h-1 rounded bg-slate-200"
        style={{ width: `${90 - ((i * 17) % 40)}%` }}
      />
    ))}
  </div>
)

function Precio({ pack, comprado = false }) {
  if (!pack.listo)
    return (
      <span className="rounded-full bg-surface px-2.5 py-1 text-[11px] font-extrabold text-slate-500">
        Próximamente
      </span>
    )
  if (comprado && !pack.gratis)
    return (
      <span className="rounded-full bg-success/15 px-2.5 py-1 text-[11px] font-extrabold text-success">
        ✓ Ya es tuyo
      </span>
    )
  return pack.gratis ? (
    <span className="rounded-full bg-success/15 px-2.5 py-1 text-[11px] font-extrabold text-success">
      Gratis para probar
    </span>
  ) : (
    <span className="rounded-full bg-accent-soft px-2.5 py-1 text-[11px] font-extrabold text-accent-strong">
      ⚡ {COSTO_PACK} créditos
    </span>
  )
}

/* ---------------- Catálogo ---------------- */

function Catalogo({ abrir, comprado }) {
  const [nivel, setNivel] = useState('')
  const [mejora, setMejora] = useState('')
  const lista = PACKS.filter(
    (p) => (!nivel || `${p.nivel} ${p.grado}`.includes(nivel)) && (!mejora || p.mejora === mejora),
  )
  const destacado = PACKS[0]
  return (
    <div className="chat-buho -mx-4 -mt-6 min-h-[calc(100vh-3rem)] space-y-5 px-4 pb-8 pt-4 md:mx-0 md:mt-0 md:rounded-3xl md:px-6">
      <CabeceraAzul
        buho
        titulo="Packs didácticos"
        subtitulo="Estrategias listas para tu aula: guía, hojas para imprimir e ilustraciones."
      />

      <Card className="relative space-y-3 p-4">
        <div className="flex gap-1.5">
          {[
            ['', 'Todos'],
            ['Inicial', 'Inicial'],
            ['Primaria', 'Primaria'],
          ].map(([v, t]) => (
            <button
              key={t}
              type="button"
              onClick={() => setNivel(v)}
              className={`flex-1 rounded-xl px-3 py-2 text-sm font-bold ${
                nivel === v ? 'bg-primary text-white shadow-sm' : 'bg-surface text-slate-600'
              }`}
            >
              {t}
            </button>
          ))}
        </div>
        <div>
          <p className="mb-1.5 text-xs font-semibold text-slate-500">¿Qué quieres mejorar?</p>
          <div className="flex gap-1.5 overflow-x-auto pb-1">
            {MEJORAS.map(([v, t]) => (
              <button
                key={t}
                type="button"
                onClick={() => setMejora(v)}
                className={`shrink-0 rounded-full px-3.5 py-1.5 text-xs font-semibold ${
                  mejora === v ? 'bg-primary text-white' : 'bg-surface text-slate-600'
                }`}
              >
                {t}
              </button>
            ))}
          </div>
        </div>
      </Card>

      {/* Destacado de la semana */}
      {!nivel && !mejora && (
        <button
          type="button"
          onClick={() => abrir(destacado.id)}
          className="block w-full text-left"
        >
          <Card className="overflow-hidden p-0">
            <div className={`relative bg-gradient-to-br ${destacado.tono} px-4 pt-4`}>
              <span className="absolute left-4 top-4 rounded-full bg-white/90 px-2.5 py-1 text-[11px] font-extrabold text-primary">
                ★ Pack de la semana
              </span>
              <Dibujo tipo={destacado.dibujo} className="mx-auto mt-4 h-44 w-full max-w-sm" />
            </div>
            <Aguayo className="h-3" />
            <div className="space-y-2 p-4">
              <div className="flex items-start justify-between gap-3">
                <div>
                  <p className="font-display text-lg font-extrabold text-slate-900">
                    {destacado.titulo}
                  </p>
                  <p className="text-xs text-slate-500">
                    {destacado.area} {destacado.grado} · {destacado.duracion} ·{' '}
                    {hojasDe(destacado).length} hojas
                  </p>
                </div>
                <Precio pack={destacado} comprado={comprado(destacado)} />
              </div>
              <p className="text-sm text-slate-600">
                Los niños compran con billetes de papel y resuelven sumas y restas: primero tocan,
                luego dibujan y al final escriben.
              </p>
            </div>
          </Card>
        </button>
      )}

      <div className="flex items-baseline justify-between">
        <h2 className="text-base font-bold text-slate-900">Listos para tu aula</h2>
        <span className="text-xs font-semibold text-slate-500">
          {lista.length} {lista.length === 1 ? 'pack' : 'packs'}
        </span>
      </div>
      <div className="grid grid-cols-2 gap-3 md:grid-cols-4">
        {lista.map((p) => (
          <button key={p.id} type="button" onClick={() => abrir(p.id)} className="text-left">
            <Card className="flex h-full flex-col overflow-hidden p-0">
              <div className={`relative bg-gradient-to-br ${p.tono} px-1 pt-2`}>
                {p.nuevo && (
                  <span className="absolute right-2 top-2 rounded-full bg-accent px-2 py-0.5 text-[10px] font-extrabold text-white">
                    NUEVO
                  </span>
                )}
                <Dibujo tipo={p.dibujo} className="h-24 w-full" />
              </div>
              <Aguayo />
              <div className="flex flex-1 flex-col gap-1.5 p-3">
                <p className="font-display text-sm font-extrabold leading-tight text-slate-900">
                  {p.titulo}
                </p>
                <p className="text-[11px] text-slate-500">
                  {p.nivel} {p.grado}
                </p>
                <span
                  className={`self-start rounded-full px-2 py-0.5 text-[10px] font-bold ${p.chip}`}
                >
                  {p.aprendizaje}
                </span>
                <div className="mt-auto pt-1">
                  <Precio pack={p} comprado={comprado(p)} />
                </div>
              </div>
            </Card>
          </button>
        ))}
      </div>

      {PRONTO.length > 0 && (
        <Card className="p-4">
          <h2 className="mb-2 text-base font-bold text-slate-900">Próximamente</h2>
          <div className="grid grid-cols-2 gap-2">
            {PRONTO.map(([t, e]) => (
              <div key={t} className="flex items-center gap-2 rounded-xl bg-surface px-2.5 py-2">
                <span className="text-lg">{e}</span>
                <span className="text-xs font-semibold leading-tight text-slate-600">{t}</span>
              </div>
            ))}
          </div>
        </Card>
      )}
    </div>
  )
}

/* ---------------- Detalle del pack ---------------- */

// Hojas que se ven sin bloquear antes de pagar: la guía y la primera hoja.
const MUESTRA = 2

function Detalle({ pack, volver, comprado, alComprar }) {
  const { profile, refreshProfile } = useAuth()
  const { abrirRecarga } = useRecarga()
  const { toast } = useToast()
  const [cobrando, setCobrando] = useState(false)
  const [color, setColor] = useState(versionGuardada)
  const elegirVersion = (c) => {
    setColor(c)
    guardarVersion(c)
  }
  const guia = GUIAS[pack.id]
  const hojas = hojasDe(pack)
  const ilimitado = esIlimitado(profile)
  const abierto = pack.gratis || comprado
  const accion = accionDescarga(pack, { creditos: creditosDe(profile), ilimitado, comprado })
  const lineaPDC = `Estrategia metodológica: ${guia.pdc}`
  const textoBoton = !pack.listo
    ? 'Próximamente'
    : cobrando
      ? 'Cobrando…'
      : accion === 'bajar'
        ? `Descargar ${color ? 'a colores' : 'para colorear'}${pack.gratis ? ' · gratis' : ''}`
        : `Descargar ${color ? 'a colores' : 'para colorear'} · ${COSTO_PACK} créditos`

  // Después de cobrar, el toque ya caducó: en el celular sale «Tu archivo está
  // listo» con su botón en vez de perderse la descarga (lib/descargarArchivo.js).
  function bajar() {
    descargarEnlace(pdfDe(pack, color), `Pack ${pack.titulo}${color ? ' (a colores)' : ''}.pdf`)
  }

  async function descargar() {
    if (accion === 'pronto') return
    if (accion === 'bajar') return bajar()
    if (accion === 'recargar') {
      toast(
        `Este pack cuesta ${COSTO_PACK} créditos y no te alcanza. Recarga con QR para bajarlo.`,
        'error',
      )
      abrirRecarga('sin-creditos')
      return
    }
    setCobrando(true)
    try {
      await comprarPack(pack)
      alComprar(pack)
      await refreshProfile?.()
      toast(
        `Pack desbloqueado · ${COSTO_PACK} créditos usados. Ya puedes bajarlo las veces que quieras.`,
        'exito',
      )
      bajar()
    } catch (e) {
      if (String(e?.message || '').includes('sin_creditos')) abrirRecarga('sin-creditos')
      else toast('No se pudo procesar el cobro. Intenta de nuevo.', 'error')
    } finally {
      setCobrando(false)
    }
  }

  // El PDC se arma en otra pantalla; copiar la línea es lo que funciona en
  // cualquier PDC (regular, multigrado, especial) sin tocar cada editor.
  async function copiarPDC() {
    try {
      await navigator.clipboard.writeText(guia.pdc)
      toast('Copiado. Pégalo en «Estrategias metodológicas» de tu PDC.', 'exito')
    } catch {
      toast(
        'No se pudo copiar. Mantén presionado el texto de «Para tu PDC» para copiarlo.',
        'error',
      )
    }
  }
  const MOMENTOS = guia.momentos.map(([t, m, d], i) => [t, m, COLORES[i], d])
  const ESTACIONES = guia.grupos.map(([t, d], i) => [
    (guia.emojis || EMOJIS_GRUPO)[i],
    t,
    ['No logrado', 'En proceso', 'Logrado'][i] ?? '',
    d,
    (guia.tonos || TONOS_GRUPO)[i],
  ])
  const total = MOMENTOS.reduce((s, m) => s + m[1], 0)
  return (
    <div className="space-y-4 pb-24">
      <div
        className={`-mx-4 -mt-6 rounded-b-[28px] bg-gradient-to-br ${pack.tono} px-4 pb-4 pt-4 md:mx-0 md:mt-0 md:rounded-3xl`}
      >
        <button
          type="button"
          onClick={volver}
          className="rounded-full bg-white/80 px-3 py-1.5 text-xs font-bold text-slate-700"
        >
          ← Packs didácticos
        </button>
        <Dibujo tipo={pack.dibujo} className="mx-auto mt-2 h-48 w-full max-w-md" />
      </div>
      <Aguayo className="-mx-4 -mt-4 h-3 md:mx-0" />

      <div className="space-y-2">
        <div className="flex items-start justify-between gap-3">
          <h1 className="font-display text-2xl font-extrabold leading-tight text-slate-900">
            {pack.titulo}
          </h1>
          <Precio pack={pack} comprado={comprado} />
        </div>
        <div className="flex flex-wrap gap-1.5">
          {[
            `${pack.area} ${pack.grado}`,
            `⏱ ${pack.duracion}`,
            `🖨 ${hojasDe(pack).length} hojas`,
            ...(guia.sinAnexo ? [] : ['🎯 Anexo 1']),
          ].map((t) => (
            <span
              key={t}
              className="rounded-full bg-surface px-2.5 py-1 text-[11px] font-semibold text-slate-600"
            >
              {t}
            </span>
          ))}
        </div>
        <p className="text-sm text-slate-600">
          Para que el curso <b>{guia.para}</b>. Trabaja «{pack.aprendizaje}».
        </p>
      </div>

      {(ESCENAS[pack.dibujo] || pack.id === 'tiendita') && (
        <Card className="p-4">
          <h2 className="mb-3 text-base font-bold text-slate-900">Así se ve en el aula</h2>
          <div className="-mx-1 flex snap-x gap-3 overflow-x-auto px-1 pb-1">
            {(ESCENAS[pack.dibujo]
              ? ESCENAS[pack.dibujo].map(([t, d], i) => [
                  String(i + 1),
                  t,
                  d,
                  <img
                    key={t}
                    src={`/packs/${pack.dibujo}-${i + 1}.jpg`}
                    alt={d}
                    className="h-full w-full rounded-xl object-cover"
                  />,
                ])
              : [
                  ['1', 'Toco', 'Pagan con billetes', <PasoToco key="a" />],
                  ['2', 'Dibujo', 'Lo representan', <PasoDibujo key="b" />],
                  ['3', 'Escribo', 'La operación a mano', <PasoEscribo key="c" />],
                ]
            ).map(([n, t, d, svg]) => (
              <div key={n} className="w-44 shrink-0 snap-start rounded-2xl bg-surface p-2">
                <div className="h-32 rounded-xl bg-white">{svg}</div>
                <p className="mt-2 text-sm font-extrabold text-slate-900">
                  <span className="mr-1 inline-flex h-5 w-5 items-center justify-center rounded-full bg-primary text-[11px] text-white">
                    {n}
                  </span>
                  {t}
                </p>
                <p className="text-xs text-slate-500">{d}</p>
              </div>
            ))}
          </div>
        </Card>
      )}

      <Card className="p-4">
        <div className="mb-2 flex items-baseline justify-between">
          <h2 className="text-base font-bold text-slate-900">Paso a paso</h2>
          <span className="text-xs font-semibold text-slate-500">{total} min</span>
        </div>
        <div className="mb-3 flex h-3 overflow-hidden rounded-full">
          {MOMENTOS.map(([t, m, c]) => (
            <div key={t} className={c} style={{ width: `${(m / total) * 100}%` }} />
          ))}
        </div>
        <ol className="space-y-2.5">
          {MOMENTOS.map(([t, m, c, d]) => (
            <li key={t} className="flex gap-3">
              <span className={`mt-1 h-3 w-3 shrink-0 rounded-full ${c}`} />
              <div>
                <p className="text-sm font-bold text-slate-900">
                  {t} <span className="font-semibold text-slate-500">· {m} min</span>
                </p>
                <p className="text-xs text-slate-600">{d}</p>
              </div>
            </li>
          ))}
        </ol>
      </Card>

      <Card className="p-4">
        <h2 className="mb-2 text-base font-bold text-slate-900">
          {guia.titulo || 'Tres estaciones, una para cada grupo'}
        </h2>
        <div className="space-y-2">
          {ESTACIONES.map(([e, t, q, d, c]) => (
            <div key={t} className={`rounded-xl border p-3 ${c}`}>
              <p className="text-sm font-extrabold text-slate-900">
                {e} {t}{' '}
                {q && !guia.titulo && (
                  <span className="text-xs font-semibold text-slate-500">· {q}</span>
                )}
              </p>
              <p className="text-xs text-slate-600">{d}</p>
            </div>
          ))}
        </div>
        {!guia.titulo && (
          <p className="mt-2 text-[11px] text-slate-500">
            Los grupos salen de tu Ruta de refuerzo del Cuaderno.
          </p>
        )}
      </Card>

      <Card className="p-4">
        <div className="mb-2 flex items-baseline justify-between">
          <h2 className="text-base font-bold text-slate-900">Hojas para imprimir</h2>
          <span className="text-xs font-semibold text-slate-500">
            {pack.listo
              ? `${Math.min(MUESTRA, hojas.length)} de ${hojas.length} de muestra`
              : 'En preparación'}
          </span>
        </div>
        {pack.listo && (
          <div className="mb-3 grid grid-cols-2 gap-1.5" role="radiogroup" aria-label="Versión">
            {[
              [false, '🖍️ Para colorear', 'Blanco y negro, para fotocopiar'],
              [true, '🎨 A colores', 'Para imprimir en color o proyectar'],
            ].map(([c, t, d]) => (
              <button
                key={t}
                type="button"
                role="radio"
                aria-checked={color === c}
                onClick={() => elegirVersion(c)}
                className={`rounded-xl px-2.5 py-2 text-left ${
                  color === c ? 'bg-primary text-white shadow-sm' : 'bg-surface text-slate-600'
                }`}
              >
                <span className="block text-sm font-bold">{t}</span>
                <span
                  className={`block text-[11px] ${color === c ? 'text-white/85' : 'text-slate-500'}`}
                >
                  {d}
                </span>
              </button>
            ))}
          </div>
        )}
        <div className="grid grid-cols-4 gap-2">
          {hojas.map((t, i) => (
            <Hoja
              key={t}
              titulo={t}
              bloqueada={!abierto && i >= MUESTRA}
              src={pack.listo ? miniaturaDe(pack, i + 1, color) : null}
            >
              {lineas(6 - (i % 3))}
            </Hoja>
          ))}
        </div>
        {pack.listo && (
          <p className="mt-2 text-[11px] text-slate-500">
            {color
              ? 'Las mismas hojas a colores. Si pagaste el pack, puedes bajar las dos versiones.'
              : 'En blanco y negro, para fotocopiar. Los dibujos son para que los niños los pinten.'}
          </p>
        )}
      </Card>

      <Card className="p-4">
        <h2 className="mb-1 text-base font-bold text-slate-900">Para tu PDC</h2>
        <p className="rounded-xl bg-surface p-3 text-xs italic text-slate-600">{lineaPDC}</p>
      </Card>

      {/* Barra fija de descarga */}
      <div className="fixed inset-x-0 bottom-16 z-20 border-t border-border bg-card/95 px-4 py-3 md:bottom-0">
        <div className="mx-auto flex max-w-3xl gap-2">
          <button
            type="button"
            onClick={copiarPDC}
            className="flex-1 rounded-xl border border-border bg-white px-3 py-3 text-sm font-bold text-primary"
          >
            + A mi PDC
          </button>
          <button
            type="button"
            onClick={descargar}
            disabled={!pack.listo || cobrando}
            className="flex-[2] rounded-xl bg-primary px-3 py-3 text-sm font-extrabold text-white shadow-sm disabled:opacity-60"
          >
            {textoBoton}
          </button>
        </div>
      </div>
    </div>
  )
}

export default function PacksDidacticos() {
  const [params, setParams] = useSearchParams()
  const id = params.get('pack')
  const pack = PACKS.find((p) => p.id === id)
  const abrir = (pid) => {
    setParams({ pack: pid })
    window.scrollTo(0, 0)
  }
  const [compras, setCompras] = useState([])
  useEffect(() => {
    let vivo = true
    fetchComprasPacks()
      .then((m) => vivo && setCompras(m))
      .catch(() => {})
    return () => {
      vivo = false
    }
  }, [])
  const comprado = (p) => packComprado(p, compras)
  const alComprar = (p) =>
    setCompras((m) => [...m, { motivo: motivoPack(p), cantidad: -COSTO_PACK }])
  if (pack)
    return (
      <Detalle
        pack={pack}
        volver={() => setParams({})}
        comprado={comprado(pack)}
        alComprar={alComprar}
      />
    )
  return <Catalogo abrir={abrir} comprado={comprado} />
}
