import { useEffect } from 'react'
import { Link } from 'react-router-dom'
import Logo from '../components/Logo.jsx'
import LegalFooter from '../components/LegalFooter.jsx'
import BotonesFlotantes from '../components/BotonesFlotantes.jsx'
import { hrefContactoAdmin } from '../constants/legal.js'
import { track } from '../lib/analytics.js'

const PASOS = [
  { n: 1, t: 'Elige', d: 'Nivel, grado y las áreas de tu clase.' },
  { n: 2, t: 'Arma', d: 'Eliges los temas y la app sugiere el plan completo desde el catálogo.' },
  {
    n: 3,
    t: 'Descarga',
    d: 'Revisas la vista previa y bajas tu PDC en Word, listo para presentar.',
  },
]

const BENEFICIOS = [
  {
    icono: '📚',
    t: 'Catálogo curricular',
    d: 'Contenidos, objetivos y secuencias organizados por nivel, área, grado y trimestre.',
  },
  {
    icono: '🌱',
    t: 'Objetivo holístico guiado',
    d: 'Redacción con las dimensiones del MESCP y los temas de tu plan inmersos.',
  },
  {
    icono: '📋',
    t: 'Evaluación lista',
    d: 'Rúbricas, listas de cotejo y autoevaluación según la RM N° 0001/2026.',
  },
  {
    icono: '♿',
    t: 'Adaptaciones curriculares',
    d: 'Sugerencias del banco de adaptaciones al indicar la necesidad educativa.',
  },
  {
    icono: '📄',
    t: 'Word listo para imprimir',
    d: 'El documento sale con el formato de tabla que piden en tu unidad educativa.',
  },
  {
    icono: '📱',
    t: 'Funciona en tu celular',
    d: 'Es una aplicación web: la instalas desde el navegador y planificas donde estés.',
  },
]

const ACTIVACION = [
  {
    n: 1,
    d: 'Crea tu cuenta gratis: recibes 4 créditos de regalo, suficientes para un PDC completo de cualquier nivel.',
  },
  { n: 2, d: 'Cuando los uses, recarga desde Bs. 15 pagando con QR desde tu app bancaria.' },
  {
    n: 3,
    d: 'Cada crédito = 1 PDC con sus evaluaciones y cuadernillos gratis. Tu saldo no vence.',
  },
]

// Preguntas frecuentes: texto indexable para las búsquedas reales de los
// docentes («generador de PDC Bolivia», «plan de desarrollo curricular en
// Word»…). Debe reflejar el FAQPage estructurado de index.html.
const FAQ = [
  {
    q: '¿Qué es un PDC y por qué lo necesito?',
    a: 'El Plan de Desarrollo Curricular (PDC) es la planificación de clases que toda maestra y maestro del Sistema Educativo Plurinacional de Bolivia presenta en su unidad educativa. PDCFast lo arma en minutos desde un catálogo curricular alineado a los planes y programas vigentes y a la RM N° 0001/2026.',
  },
  {
    q: '¿Cómo genera PDCFast mi Plan de Desarrollo Curricular?',
    a: 'Eliges nivel, grado, área y los temas del trimestre; la app sugiere el plan completo (objetivo holístico, secuencias didácticas con sus cuatro momentos, criterios de evaluación, recursos y adaptaciones curriculares) y lo descargas en Word con el formato de tabla que piden en tu unidad educativa.',
  },
  {
    q: '¿Para qué niveles y modalidades sirve?',
    a: 'Educación Inicial, Primaria y Secundaria Comunitaria Productiva, además de la Modalidad de Atención Modular Multigrado (un maestro por campo de saberes con varios años de escolaridad a la vez, con rotes bimestrales).',
  },
  {
    q: '¿Cuánto cuesta usar PDCFast?',
    a: 'Crear tu cuenta es gratis y recibes 4 créditos de regalo: alcanzan para un PDC completo de Inicial o Primaria con todas sus áreas, o para 4 PDC de una materia, con sus evaluaciones. Después puedes recargar créditos pagando con QR desde tu app bancaria; tu saldo no vence.',
  },
  {
    q: '¿PDCFast se escribe igual que «podcast»?',
    a: 'No: es PDCFast (PDC + Fast) y el sitio oficial es pdcfaster.com. Si Google te muestra resultados de «podcast» o «pc faster», toca la opción «Buscar en cambio pdcfaster» o escribe pdcfaster.com directamente en tu navegador.',
  },
]

// Una puerta de entrada. En el celular va acostada (foto a la izquierda) para que
// las dos entren en la primera pantalla; en computadora, de pie.
const TONOS = {
  primary: {
    borde: 'ring-primary/20 hover:ring-primary/40',
    brillo: 'from-primary/10',
    etiqueta: 'bg-primary/10 text-primary',
    boton: 'btn-grad text-white',
    link: 'text-primary hover:bg-primary/10',
    check: 'text-primary',
  },
  success: {
    borde: 'ring-success/20 hover:ring-success/40',
    brillo: 'from-success/10',
    etiqueta: 'bg-success/10 text-success',
    boton: 'bg-success text-white hover:opacity-90',
    link: 'text-success hover:bg-success/10',
    check: 'text-success',
  },
}

function Puerta({ tono, imagen, etiqueta, titulo, puntos, entrar, crear }) {
  const t = TONOS[tono]
  return (
    <div
      className={`relative flex flex-col overflow-hidden rounded-3xl bg-card p-4 shadow-[0_8px_30px_-12px_rgba(42,38,34,0.25)] ring-1 transition-shadow md:p-6 ${t.borde}`}
    >
      <div
        className={`pointer-events-none absolute inset-x-0 top-0 h-32 bg-gradient-to-b ${t.brillo} to-transparent`}
        aria-hidden="true"
      />
      <div className="relative flex gap-4 md:flex-col">
        <img
          src={imagen}
          alt=""
          className="h-24 w-24 shrink-0 rounded-2xl object-cover shadow-sm md:h-40 md:w-full"
        />
        <div className="min-w-0">
          <span
            className={`inline-block rounded-full px-2.5 py-0.5 text-[11px] font-bold uppercase tracking-wide ${t.etiqueta}`}
          >
            {etiqueta}
          </span>
          <p className="mt-1.5 font-display text-xl font-extrabold leading-tight text-slate-900">
            {titulo}
          </p>
          <ul className="mt-2 space-y-0.5 text-sm text-slate-600">
            {puntos.map((p) => (
              <li key={p} className="flex items-center gap-1.5">
                <span className={`font-bold ${t.check}`} aria-hidden="true">
                  ✓
                </span>
                {p}
              </li>
            ))}
          </ul>
        </div>
      </div>
      <div className="relative mt-4 grid grid-cols-2 gap-2 md:mt-6 md:grid-cols-1">
        <Link
          to={entrar.to}
          onClick={entrar.track ? () => track(entrar.track) : undefined}
          className={`flex min-h-[48px] items-center justify-center gap-1 rounded-2xl px-3 text-center text-sm font-bold transition-transform duration-150 active:scale-[0.97] md:text-base ${t.boton}`}
        >
          {entrar.texto} <span aria-hidden="true">→</span>
        </Link>
        <Link
          to={crear.to}
          className={`flex min-h-[48px] items-center justify-center rounded-2xl px-3 text-center text-sm font-semibold transition-transform duration-150 active:scale-[0.97] ${t.link}`}
        >
          {crear.texto}
        </Link>
      </div>
    </div>
  )
}

export default function Landing() {
  useEffect(() => track('landing_vista'), [])
  return (
    <main className="min-h-screen">
      <div className="mx-auto max-w-4xl px-4 py-6 md:px-8">
        {/* Encabezado: sin «Crear cuenta» de maestro arriba; «Ingresar» baja a las dos puertas. */}
        <header className="flex items-center justify-between gap-3">
          <Logo size={40} conNombre />
          <a
            href="#entrar"
            className="rounded-full border border-border bg-card/80 px-4 py-2 text-sm font-semibold text-slate-700 shadow-sm transition-transform duration-150 active:scale-[0.97]"
          >
            Ingresar
          </a>
        </header>

        {/* Héroe neutral: lo primero que se ve son las dos puertas, sin bajar. */}
        <section id="entrar" className="animar-entrada pb-6 pt-8 md:pb-10 md:pt-12">
          <div className="text-center">
            <p className="inline-flex items-center gap-1.5 rounded-full bg-card/80 px-3 py-1 text-xs font-semibold text-slate-600 ring-1 ring-border">
              <span className="h-1.5 w-1.5 rounded-full bg-success" aria-hidden="true" />
              Para maestros y familias de Bolivia
            </p>
            <h1 className="mx-auto mt-4 max-w-2xl text-[2rem] font-extrabold leading-[1.1] tracking-tight text-slate-900 md:text-5xl">
              ¿Cómo quieres entrar?
            </h1>
            <p className="mx-auto mt-3 max-w-md text-base text-slate-600">
              Elige tu espacio. Cada uno tiene su propia cuenta.
            </p>
          </div>

          <div className="mx-auto mt-7 grid max-w-4xl gap-4 md:grid-cols-2 md:gap-5">
            <Puerta
              tono="primary"
              imagen="/familia/3d/esc-escuela-rural.webp"
              etiqueta="Maestros"
              titulo="Soy maestra o maestro"
              puntos={['PDC listos en minutos', 'Cuaderno pedagógico', 'Evaluaciones']}
              entrar={{ to: '/login', texto: 'Entrar como maestro' }}
              crear={{ to: '/register', texto: 'Crear cuenta gratis' }}
            />
            <Puerta
              tono="success"
              imagen="/familia/3d/guia-familia.webp"
              etiqueta="Familias"
              titulo="Soy mamá o papá"
              puntos={['Juegos de 10 minutos', 'Ves cómo avanza tu hijo', '3 días gratis']}
              entrar={{
                to: '/familia/entrar',
                texto: 'Entrar como familia',
                track: 'landing_familia',
              }}
              crear={{ to: '/familia/entrar', texto: 'Crear cuenta de familia' }}
            />
          </div>

          <p className="mx-auto mt-5 flex max-w-2xl items-start justify-center gap-2 text-center text-xs text-slate-500">
            <img src="/familia/3d/ic-medalla.webp" alt="" className="h-4 w-4" />
            Familias: basado en la Estrategia Nacional de Fortalecimiento de Logro de Aprendizajes
            2026 del Ministerio de Educación
          </p>
        </section>

        {/* Para maestros: el texto de antes, ahora debajo de las puertas. */}
        <section className="py-6 text-center">
          <h2 className="mx-auto max-w-2xl text-2xl font-bold leading-tight text-slate-900">
            Para maestros: tu PDC listo en minutos
          </h2>
          <p className="mx-auto mt-3 max-w-xl text-base text-slate-600">
            PDCFast es el generador de PDC de Bolivia: arma tu plan de Inicial, Primaria, Secundaria
            o Modular Multigrado con el catálogo curricular — eliges los temas, la app sugiere el
            plan completo y lo descargas en Word.
          </p>
        </section>

        {/* Cómo funciona */}
        <section className="py-8">
          <h2 className="mb-5 text-center text-xl font-semibold text-slate-900">Así de simple</h2>
          <div className="grid gap-3 sm:grid-cols-3">
            {PASOS.map((p) => (
              <div key={p.n} className="glass lift rounded-2xl p-4">
                <span className="mb-2 flex h-8 w-8 items-center justify-center rounded-full bg-primary/10 text-sm font-semibold text-primary">
                  {p.n}
                </span>
                <p className="text-sm font-semibold text-slate-800">{p.t}</p>
                <p className="mt-1 text-sm text-slate-500">{p.d}</p>
              </div>
            ))}
          </div>
        </section>

        {/* Beneficios */}
        <section className="py-8">
          <h2 className="mb-5 text-center text-xl font-semibold text-slate-900">
            Todo lo que tu PDC necesita
          </h2>
          <div className="grid gap-3 sm:grid-cols-2 md:grid-cols-3">
            {BENEFICIOS.map((b) => (
              <div key={b.t} className="rounded-2xl border border-border bg-card p-4">
                <p className="text-2xl" aria-hidden="true">
                  {b.icono}
                </p>
                <p className="mt-2 text-sm font-semibold text-slate-800">{b.t}</p>
                <p className="mt-1 text-sm text-slate-500">{b.d}</p>
              </div>
            ))}
          </div>
        </section>

        {/* Cómo se activa la cuenta */}
        <section className="py-8">
          <div className="glass-strong rounded-2xl p-6 md:p-8">
            <h2 className="text-center text-xl font-semibold text-slate-900">
              ¿Cómo empiezo a usarla?
            </h2>
            <ol className="mx-auto mt-5 max-w-md space-y-3">
              {ACTIVACION.map((p) => (
                <li key={p.n} className="flex items-start gap-3 text-sm text-slate-700">
                  <span className="flex h-6 w-6 shrink-0 items-center justify-center rounded-full bg-primary/10 text-xs font-semibold text-primary">
                    {p.n}
                  </span>
                  {p.d}
                </li>
              ))}
            </ol>
            <div className="mt-6 text-center">
              <a
                href={hrefContactoAdmin(
                  'Hola, quiero información para activar mi cuenta en PDCFast Bolivia.',
                )}
                target="_blank"
                rel="noopener noreferrer"
                className="btn-grad inline-flex items-center justify-center gap-2 rounded-xl px-6 py-3 text-base font-medium text-white"
              >
                <svg className="h-5 w-5" viewBox="0 0 24 24" fill="currentColor" aria-hidden="true">
                  <path d="M17.472 14.382c-.297-.149-1.758-.867-2.03-.967-.273-.099-.471-.148-.67.15-.197.297-.767.966-.94 1.164-.173.199-.347.223-.644.075-.297-.15-1.255-.463-2.39-1.475-.883-.788-1.48-1.761-1.653-2.059-.173-.297-.018-.458.13-.606.134-.133.298-.347.446-.52.149-.174.198-.298.298-.497.099-.198.05-.371-.025-.52-.075-.149-.669-1.612-.916-2.207-.242-.579-.487-.5-.669-.51-.173-.008-.371-.01-.57-.01-.198 0-.52.074-.792.372s-1.04 1.016-1.04 2.479 1.065 2.876 1.213 3.074c.149.198 2.096 3.2 5.077 4.487.709.306 1.262.489 1.694.626.712.226 1.36.194 1.872.118.571-.085 1.758-.719 2.006-1.413.248-.694.248-1.289.173-1.413-.074-.124-.272-.198-.57-.347m-5.421 7.403h-.004a9.87 9.87 0 0 1-5.031-1.378l-.361-.214-3.741.982.998-3.648-.235-.374a9.86 9.86 0 0 1-1.51-5.26c.001-5.45 4.436-9.884 9.888-9.884 2.64 0 5.122 1.03 6.988 2.898a9.825 9.825 0 0 1 2.893 6.994c-.003 5.45-4.437 9.884-9.885 9.884m8.413-18.297A11.815 11.815 0 0 0 12.05 0C5.495 0 .16 5.335.157 11.892c0 2.096.547 4.142 1.588 5.945L.057 24l6.305-1.654a11.882 11.882 0 0 0 5.683 1.448h.005c6.554 0 11.89-5.335 11.893-11.893a11.821 11.821 0 0 0-3.48-8.413Z" />
                </svg>
                Escribir por WhatsApp
              </a>
              <p className="mt-2 text-xs text-slate-500">
                El acceso lo habilita el administrador después de tu registro.
              </p>
            </div>
          </div>
        </section>

        {/* Preguntas frecuentes (texto indexable; espejo del FAQPage de index.html) */}
        <section className="py-8">
          <h2 className="mb-5 text-center text-xl font-semibold text-slate-900">
            Preguntas frecuentes
          </h2>
          <div className="space-y-3">
            {FAQ.map((f) => (
              <details key={f.q} className="group rounded-2xl border border-border bg-card p-4">
                <summary className="cursor-pointer list-none text-sm font-semibold text-slate-800 marker:content-none">
                  <span className="mr-2 inline-block text-primary transition-transform group-open:rotate-90">
                    ›
                  </span>
                  {f.q}
                </summary>
                <p className="mt-2 pl-5 text-sm leading-relaxed text-slate-600">{f.a}</p>
              </details>
            ))}
          </div>
          <p className="mt-4 text-center text-xs text-slate-400">
            PDCFast Bolivia (también conocido como PDC Fast o pdcfaster) es el generador de Planes
            de Desarrollo Curricular para maestras y maestros del SEP · pdcfaster.com
          </p>
        </section>

        {/* Guías: páginas de contenido estáticas (HTML puro, indexables) que
            responden a las búsquedas informativas de los docentes. Son enlaces
            <a> reales (no rutas de la SPA) para que Google las rastree y les pase
            autoridad desde la portada. */}
        <section className="py-8">
          <h2 className="mb-5 text-center text-xl font-semibold text-slate-900">
            Guías para tu planificación
          </h2>
          <div className="grid gap-3 sm:grid-cols-2">
            <a
              href="/guias/que-es-el-pdc/"
              className="rounded-2xl border border-border bg-card p-4 transition-colors hover:border-primary/40"
            >
              <p className="text-sm font-semibold text-slate-800">
                ¿Qué es el PDC? Definición y partes
              </p>
              <p className="mt-1 text-sm text-slate-500">
                Qué es el Plan de Desarrollo Curricular, para qué sirve y qué lleva, según la RM N°
                0001/2026.
              </p>
            </a>
            <a
              href="/guias/como-hacer-un-pdc-2026/"
              className="rounded-2xl border border-border bg-card p-4 transition-colors hover:border-primary/40"
            >
              <p className="text-sm font-semibold text-slate-800">
                Cómo hacer un PDC 2026 paso a paso
              </p>
              <p className="mt-1 text-sm text-slate-500">
                Guía práctica: objetivo holístico, momentos, evaluación y descarga en Word.
              </p>
            </a>
            <a
              href="/guias/objetivo-holistico/"
              className="rounded-2xl border border-border bg-card p-4 transition-colors hover:border-primary/40"
            >
              <p className="text-sm font-semibold text-slate-800">
                Objetivo holístico: cómo redactarlo
              </p>
              <p className="mt-1 text-sm text-slate-500">
                Las cuatro dimensiones del MESCP (Ser, Saber, Hacer, Decidir) con ejemplos.
              </p>
            </a>
            <a
              href="/guias/pdc-en-word/"
              className="rounded-2xl border border-border bg-card p-4 transition-colors hover:border-primary/40"
            >
              <p className="text-sm font-semibold text-slate-800">
                PDC en Word: formato y descarga
              </p>
              <p className="mt-1 text-sm text-slate-500">
                Qué columnas lleva la tabla del PDC y cómo tenerlo listo para imprimir.
              </p>
            </a>
          </div>
        </section>

        {/* Legal (incluye contacto, sugerencias y el aviso de no afiliación) */}
        <LegalFooter className="mt-6 mb-2" />
      </div>

      <BotonesFlotantes mensaje="Hola, quiero información sobre PDCFast Bolivia." />
    </main>
  )
}
