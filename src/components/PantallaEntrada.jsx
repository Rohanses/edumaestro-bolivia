import { Link } from 'react-router-dom'
import Logo from './Logo.jsx'
import MarcaChispa from './MarcaChispa.jsx'
import { esChispa } from '../lib/sitio.js'
import LegalFooter from './LegalFooter.jsx'
import { CREDITOS_BIENVENIDA } from '../lib/planes.js'

/**
 * Las pantallas de entrada con el diseño H (cabecera azul y tarjeta flotante,
 * como el resto de la app) y el registro en 3 pasos. Lo eligió el dueño el
 * 13-10-2026 combinando las propuestas A y C.
 *
 * `paso` (1-3) pinta la barra de progreso del registro; sin `paso`, no hay
 * barra (ingresar, recuperar contraseña).
 */
export default function PantallaEntrada({
  titulo,
  subtitulo,
  paso,
  cabecera,
  centrado = false,
  familia = false,
  debajo,
  children,
}) {
  return (
    <div className="min-h-screen bg-surface">
      <header
        className={`cabecera-inicio ${familia ? 'cabecera-familia' : ''} relative overflow-hidden rounded-b-[32px] px-5 pb-24 pt-6 md:rounded-b-[48px]`}
      >
        <span
          aria-hidden="true"
          className="pointer-events-none absolute -right-16 -top-16 h-56 w-56 rounded-full bg-white/[0.07]"
        />
        <div className={`relative mx-auto max-w-md ${centrado ? 'text-center' : ''}`}>
          <div
            className={`flex items-center gap-3 ${centrado ? 'justify-center' : 'justify-between'}`}
          >
            {familia && esChispa() ? (
              <MarcaChispa alto={48} />
            ) : (
              <div className="flex items-center gap-2.5">
                <Logo size={40} />
                <span className="font-display text-lg font-extrabold text-white">
                  PDCFast Bolivia
                </span>
              </div>
            )}
            {paso && !centrado && <span className="text-xs text-white/80">Paso {paso} de 3</span>}
          </div>
          {paso && <PasosBarra paso={paso} />}
          {titulo && (
            <h1
              className={`font-display text-[26px] font-extrabold leading-tight text-white ${paso ? 'mt-2' : 'mt-5'}`}
            >
              {titulo}
            </h1>
          )}
          {subtitulo && <p className="mt-1.5 text-sm text-white/85">{subtitulo}</p>}
          {cabecera}
        </div>
      </header>
      <main className="relative mx-auto -mt-16 max-w-md px-4 pb-8">
        <div className="rounded-[26px] border border-border bg-card p-5 shadow-[0_10px_30px_-12px_rgba(120,90,50,0.28)] sm:p-6">
          {children}
        </div>
        {debajo}
        <LegalFooter className="mt-8" />
      </main>
    </div>
  )
}

function PasosBarra({ paso }) {
  return (
    <div
      className="mt-4 flex gap-1.5"
      role="progressbar"
      aria-valuemin={1}
      aria-valuemax={3}
      aria-valuenow={paso}
      aria-label={`Paso ${paso} de 3`}
    >
      {[1, 2, 3].map((n) => (
        <span
          key={n}
          className={`h-1.5 flex-1 rounded-full ${n <= paso ? 'bg-white' : 'bg-white/25'}`}
        />
      ))}
    </div>
  )
}

/** El regalo de bienvenida, en la cabecera azul. */
export function ChipRegalo() {
  return (
    <span className="mt-3 inline-flex items-center gap-1.5 rounded-full bg-white/15 px-3 py-1.5 text-[13px] font-bold text-white">
      🎁 ⚡ {CREDITOS_BIENVENIDA} créditos de regalo · tu primer PDC gratis
    </span>
  )
}

/**
 * Qué es PDCFast en tres tarjetas. Antes la pantalla lo decía en una línea
 * («Ingresa para generar tus PDC»); el dueño pidió conservar esa información,
 * corta y visual. Son los dos productos que importan más el regalo.
 */
export function QueTrae() {
  const items = [
    {
      emoji: '📄',
      titulo: 'PDC oficial 2026',
      texto: 'Formato del Ministerio, listo para firmar.',
    },
    { emoji: '📒', titulo: 'Cuaderno pedagógico', texto: 'Asistencia, notas y la clase de hoy.' },
    {
      emoji: '⚡',
      titulo: `${CREDITOS_BIENVENIDA} créditos gratis`,
      texto: 'Alcanzan para tu primer PDC completo.',
    },
  ]
  return (
    <ul className="mt-6 grid grid-cols-3 gap-2.5">
      {items.map((i) => (
        <li
          key={i.titulo}
          className="flex flex-col items-center rounded-2xl border border-border bg-card px-2 py-3.5 text-center"
        >
          <span
            aria-hidden="true"
            className="flex h-11 w-11 items-center justify-center rounded-full bg-primary/10 text-xl"
          >
            {i.emoji}
          </span>
          <span className="mt-2 text-[13px] font-bold leading-tight text-slate-900">
            {i.titulo}
          </span>
          <span className="mt-1 text-[11px] leading-snug text-slate-500">{i.texto}</span>
        </li>
      ))}
    </ul>
  )
}

/** Una opción grande de las que se tocan con el pulgar (Google, correo…). */
export function OpcionGrande({ icono, titulo, detalle, etiqueta, onClick, disabled }) {
  return (
    <button
      type="button"
      onClick={onClick}
      disabled={disabled}
      className="flex w-full items-center gap-3.5 rounded-2xl border-[1.5px] border-border bg-card p-4 text-left shadow-[0_6px_18px_-12px_rgba(120,90,50,0.35)] transition-colors hover:border-primary/50 hover:bg-surface disabled:opacity-60"
    >
      <span className="flex h-8 w-8 shrink-0 items-center justify-center text-2xl">{icono}</span>
      <span className="min-w-0 flex-1">
        <span className="block font-semibold text-slate-900">{titulo}</span>
        {detalle && <span className="block text-xs text-slate-500">{detalle}</span>}
      </span>
      {etiqueta && (
        <span className="shrink-0 rounded-full bg-accent-soft px-2 py-1 text-[11px] font-bold text-accent-strong">
          {etiqueta}
        </span>
      )}
    </button>
  )
}

/**
 * El código de 6 dígitos en seis casillas. Por debajo es UN solo campo, así
 * el celular lo autocompleta desde el correo (one-time-code) y pegarlo
 * funciona; las casillas son sólo cómo se ve.
 */
export function CodigoCasillas({ valor, onChange }) {
  const digitos = valor.padEnd(6, ' ').slice(0, 6).split('')
  return (
    <div className="relative">
      <input
        aria-label="Código de verificación"
        name="codigo"
        inputMode="numeric"
        autoComplete="one-time-code"
        maxLength={6}
        required
        value={valor}
        onChange={(e) => onChange(e.target.value.replace(/\D/g, '').slice(0, 6))}
        className="absolute inset-0 h-full w-full cursor-text opacity-0"
      />
      <div aria-hidden="true" className="flex justify-center gap-2">
        {digitos.map((d, i) => (
          <span
            key={i}
            className={`flex h-14 w-11 items-center justify-center rounded-2xl border-[1.5px] bg-card font-display text-2xl font-extrabold text-slate-900 ${
              i === Math.min(valor.length, 5)
                ? 'border-primary ring-4 ring-primary/10'
                : 'border-border'
            }`}
          >
            {d.trim()}
          </span>
        ))}
      </div>
    </div>
  )
}

/**
 * Ingresar | Crear cuenta. La pestaña activa no es un botón: así «Ingresar»
 * sigue siendo un solo botón en la pantalla (lo busca el e2e por nombre).
 */
export function PestanasEntrada({ activa }) {
  const base = 'flex-1 rounded-[11px] py-2.5 text-center text-sm font-bold'
  const pestanas = [
    { id: 'ingresar', texto: 'Ingresar', to: '/login' },
    { id: 'crear', texto: 'Crear cuenta', to: '/register' },
  ]
  return (
    <nav aria-label="Ingresar o crear cuenta" className="mb-5 flex rounded-2xl bg-slate-100 p-1">
      {pestanas.map((p) =>
        p.id === activa ? (
          <span
            key={p.id}
            aria-current="page"
            className={`${base} bg-card text-slate-900 shadow-sm`}
          >
            {p.texto}
          </span>
        ) : (
          <Link key={p.id} to={p.to} className={`${base} text-slate-500 hover:text-slate-700`}>
            {p.texto}
          </Link>
        ),
      )}
    </nav>
  )
}

/** «o con tu correo» entre Google y el formulario. */
export function Separador({ texto = 'o con tu correo' }) {
  return (
    <div className="my-4 flex items-center gap-3 text-xs text-slate-400">
      <span className="h-px flex-1 bg-border" />
      {texto}
      <span className="h-px flex-1 bg-border" />
    </div>
  )
}
