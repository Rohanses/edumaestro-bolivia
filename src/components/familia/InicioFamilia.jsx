/**
 * El Inicio del Espacio familia en dos pantallas (dueño, 24-11-2026, a partir de
 * la opinión de un maestro de afuera): una para el niño y otra para los papás.
 *
 * - El niño ve tres cosas: Kusi que lo saluda por su nombre (y lo dice en voz
 *   alta), un botón grande para jugar y su tesoro con lo que falta para la
 *   próxima figurita. De 1.° a 3.° la letra es más grande: todavía no leen bien.
 * - Los papás entran con «Papá y mamá» y ven cómo va, dónde le cuesta (con el
 *   error que más repite y cómo ayudar) y qué hacer hoy en casa. Todo sale de
 *   lo que ya arma el informe PDF (lib/informeFamilia.js): no hay datos nuevos.
 *
 * Maqueta aprobada: https://claude.ai/artifact/QJswzuYWhW48E27JKhonKP
 */
import { useEffect, useState } from 'react'
import { semanaDe } from '../../lib/familia.js'
import {
  aprendizajesDelHijo,
  cargarActividadesAprendizaje,
  cursoDelHijo,
} from '../../lib/familiaHijos.js'
import { diasDeJuego, esChico, useProgresoJuegos } from '../../lib/juegosFamilia/progresoHijo.js'
import {
  ALBUM,
  MATERIAS,
  albumDe,
  fechaLocal,
  totalMonedas,
} from '../../lib/juegosFamilia/escalera.js'
import { FIGURITA_3D, ICONO_MATERIA, img3d } from '../../lib/juegosFamilia/imagenes3d.js'
import { CAPACIDADES_FAMILIA, LUGARES } from '../../lib/familiaSecundaria/capacidades.js'
import { fraseKusi } from '../../lib/juegosFamilia/kusiHabla.js'
import { leerMascota, mascotaDe } from '../../lib/juegosFamilia/mascota.js'
import { ALDEA, aldeaDe } from '../../lib/aldeaNavidena.js'
import {
  RETO_VACACIONES,
  diasHechos,
  retoEmpezo,
  retoVisible,
} from '../../lib/juegosFamilia/retoVacaciones.js'
import { TarjetaInforme } from './JuegosComunes.jsx'
import { CaraHijo, ElegirAvatar } from './AvatarHijo.jsx'
import { useAvatar } from '../../lib/juegosFamilia/avatar.js'
import ProyectoFamilia from './ProyectoFamilia.jsx'
import PreguntaEnCasa from './PreguntaEnCasa.jsx'
import SemanaFamilia from './SemanaFamilia.jsx'

function hablar(texto) {
  try {
    if (!('speechSynthesis' in window) || !texto) return
    window.speechSynthesis.cancel()
    const u = new SpeechSynthesisUtterance(String(texto))
    u.lang = 'es-ES'
    u.rate = 0.9
    window.speechSynthesis.speak(u)
  } catch {
    // Sin voz en este celular: la frase sigue escrita en la burbuja.
  }
}

// ── La pantalla del niño ────────────────────────────────────────────────────

/** Kusi (o la mascota que eligió) le habla por su nombre; con 🔊 lo escucha. */
function KusiDice({ hijo, prog, chico }) {
  const [mascota] = useState(() => mascotaDe(leerMascota(hijo.id)))
  const frase = fraseKusi({
    nombre: hijo.apodo,
    prog,
    conJuegos: hijo.nivel !== 'Inicial',
    // «Matemática» y «Lenguaje», como en sus estrellas.
    areas:
      hijo.nivel === 'Primaria'
        ? aprendizajesDelHijo(hijo)
            .filter((g) => MATERIAS[g.area])
            .map((g) => ({ ...g, nombre: MATERIAS[g.area].nombre }))
        : [],
  })
  // El saludo («¡Hola, Ana!») ya está arriba en grande: la burbuja dice lo demás.
  const resto = frase.replace(/^¡Hola(, [^!]+)?! /, '')
  return (
    <section className="flex items-end gap-1.5 rounded-3xl bg-card p-3.5 shadow-sm">
      <img
        src={img3d(mascota.img)}
        alt={mascota.nombre}
        className={`${chico ? 'h-28' : 'h-24'} w-auto shrink-0 drop-shadow`}
      />
      <div className="relative mb-6 min-w-0 flex-1">
        <p
          aria-live="polite"
          className={`rounded-[20px] rounded-bl-md border-2 border-primary/25 bg-primary/5 px-3.5 pb-4 pt-2.5 font-display font-extrabold leading-snug text-slate-800 ${
            chico ? 'text-xl' : 'text-lg'
          }`}
        >
          {resto}
        </p>
        <button
          type="button"
          onClick={() => hablar(frase)}
          aria-label={`Escuchar a ${mascota.nombre}`}
          className="absolute -bottom-5 right-1 flex h-11 w-11 items-center justify-center rounded-full bg-primary text-xl shadow-[0_3px_0_var(--color-primary-dark)] active:translate-y-0.5"
        >
          <span aria-hidden="true">🔊</span>
        </button>
      </div>
    </section>
  )
}

/**
 * Sus monedas y cuánto falta para la próxima figurita (o tarjeta, en
 * Secundaria): una meta cercana anima más que un total.
 */
function Tesoro({ hijo, prog, chico }) {
  const sec = hijo.nivel === 'Secundaria'
  const total = totalMonedas(prog)
  const album = albumDe(total, sec ? LUGARES : ALBUM)
  const sig = sec ? null : ALBUM[album.ganadas]
  // «la paraba barba azul», «el cóndor»: con su artículo y el nombre propio tal cual.
  const premio = sig
    ? `${FEMENINAS.has(sig.n) ? 'la' : 'el'} ${sig.n.charAt(0).toLowerCase()}${sig.n.slice(1)}`
    : null
  const texto = album.completo
    ? '¡Llenaste tu álbum!'
    : !total
      ? sig
        ? `¡Gana chispas y llévate ${premio}!`
        : '¡Gana chispas para tu primera tarjeta!'
      : sig
        ? `¡${album.faltan} ${album.faltan === 1 ? 'chispa' : 'chispas'} más y ganas ${premio}!`
        : `${album.faltan} chispas para tu próxima tarjeta`
  return (
    <div className="flex items-center gap-3">
      <span
        className={`flex shrink-0 items-center gap-1 font-display font-black text-slate-900 ${chico ? 'text-3xl' : 'text-2xl'}`}
      >
        <img src={img3d('ic-chispa')} alt="Chispas" className={chico ? 'h-10 w-10' : 'h-9 w-9'} />
        {prog === null ? '·' : total || null}
      </span>
      <div className="min-w-0 flex-1">
        <p
          className={`font-display font-extrabold leading-tight text-slate-800 ${chico ? 'text-base' : 'text-[15px]'}`}
        >
          {prog === null ? ' ' : texto}
        </p>
        <div className="mt-1.5 h-3.5 overflow-hidden rounded-full bg-amber-100">
          <div
            className="h-full rounded-full bg-gradient-to-r from-amber-400 to-amber-500"
            style={{ width: `${Math.max(4, album.avance * 100)}%` }}
          />
        </div>
      </div>
      <span className="flex h-12 w-12 shrink-0 items-center justify-center rounded-2xl bg-amber-50">
        <img
          src={img3d(sig ? FIGURITA_3D[sig.n] : 'ic-cofre')}
          alt={sig ? sig.n : 'Premio'}
          className="h-10 w-10"
        />
      </span>
    </div>
  )
}

const FEMENINAS = new Set([
  'Llama',
  'Paraba barba azul',
  'Rana gigante del Titicaca',
  'Vizcacha',
  'Peta de río',
])

/** De 4.° a 6.° ya leen: sus estrellas por materia. */
function Estrellas({ hijo, prog }) {
  if (hijo.nivel !== 'Primaria' || prog === null) return null
  const areas = aprendizajesDelHijo(hijo).filter((g) => MATERIAS[g.area])
  return (
    <div className="mt-3 flex flex-col gap-2.5">
      {areas.map(({ area, aprendizajes }) => {
        const ok = aprendizajes.filter((a) => prog?.[a.id]?.nivel === 'OK').length
        const empezados = aprendizajes.filter((a) => prog?.[a.id]?.historial?.length).length
        return (
          <div key={area} className="flex items-center gap-2.5">
            <img src={img3d(ICONO_MATERIA[area])} alt="" className="h-9 w-9 shrink-0" />
            <div className="min-w-0 flex-1">
              <div className="flex items-baseline justify-between gap-2 text-sm">
                <span className="font-bold text-slate-800">{MATERIAS[area].nombre}</span>
                <span className="font-semibold text-slate-500">
                  {ok ? `${ok} de ${aprendizajes.length} ⭐` : '¡Tu primera ⭐ te espera!'}
                </span>
              </div>
              <div className="mt-1 h-2.5 overflow-hidden rounded-full bg-slate-100">
                <div
                  className="h-full rounded-full bg-success"
                  style={{
                    width: `${(Math.max(ok, empezados * 0.5) / aprendizajes.length) * 100}%`,
                  }}
                />
              </div>
            </div>
          </div>
        )
      })}
    </div>
  )
}

// Pasada la Navidad, la Aldea deja el lugar grande (revisión del 30-12-2026,
// dueño «Las cuatro»): desde el 7 de enero va como enlace chico, al final.
const ALDEA_GRANDE_HASTA = '2027-01-06'

/** Lo que ve el niño al entrar. El título («¡Hola, Ana!») lo pone el Marco. */
export function PantallaNino({ hijo, onJugar, onPatio, onAldea, onReto }) {
  const prog = useProgresoJuegos(hijo)
  const chico = esChico(hijo)
  const conJuegos = hijo.nivel !== 'Inicial'
  const hoy = fechaLocal()
  // El reto de vacaciones, arriba de todo mientras dura (antes sólo se veía al
  // tocar «¡A jugar!»). El reto de 6.° a 1.° de Secundaria no lleva cartilla.
  const conReto = conJuegos && onReto && !hijo.puente && retoVisible(hoy)
  const aldeaGrande = hoy <= ALDEA_GRANDE_HASTA
  const mosaico = `flex flex-col items-center justify-center gap-1 rounded-3xl px-2 py-3.5 text-center font-display font-black ${chico ? 'text-xl' : 'text-lg'}`
  // En la computadora no se estira: el niño ve lo mismo que en el celular.
  return (
    <div className="mx-auto flex w-full max-w-lg flex-col gap-3">
      <CaraEditable hijo={hijo} />
      <KusiDice hijo={hijo} prog={prog} chico={chico} />
      {conReto ? <TarjetaReto hijo={hijo} hoy={hoy} chico={chico} onAbrir={onReto} /> : null}
      <button
        type="button"
        onClick={onJugar}
        className={`boton-familia flex w-full items-center justify-center gap-3 !rounded-3xl !py-5 ${chico ? '!text-[28px]' : '!text-2xl'}`}
      >
        <img src={img3d('ic-mando')} alt="" className="h-11 w-11" />
        {conJuegos ? '¡A jugar!' : '¡A aprender!'}
      </button>
      {conJuegos ? (
        <section className="rounded-3xl bg-card p-4 shadow-sm">
          <Tesoro hijo={hijo} prog={prog} chico={chico} />
          {chico ? null : <Estrellas hijo={hijo} prog={prog} />}
        </section>
      ) : null}
      {conJuegos ? (
        <div className="grid grid-cols-2 gap-3">
          {hijo.nivel === 'Primaria' && onPatio ? (
            <button
              type="button"
              onClick={onPatio}
              className={`${mosaico} bg-accent/10 text-accent-strong ${onAldea && aldeaGrande ? '' : 'col-span-2'}`}
            >
              <span aria-hidden="true" className="text-4xl leading-none">
                🎠
              </span>
              Patio
            </button>
          ) : null}
          {onAldea && aldeaGrande ? (
            <button
              type="button"
              onClick={onAldea}
              className={`${mosaico} bg-success/10 text-success ${hijo.nivel === 'Primaria' && onPatio ? '' : 'col-span-2'}`}
            >
              <span aria-hidden="true" className="text-4xl leading-none">
                🎄
              </span>
              Aldea
              <span className="text-xs font-bold opacity-80">
                {aldeaDe(totalMonedas(prog)).abiertas} de {ALDEA.length}
              </span>
            </button>
          ) : null}
        </div>
      ) : null}
      {conJuegos && onAldea && !aldeaGrande ? (
        <button
          type="button"
          onClick={onAldea}
          className="self-center text-sm font-bold text-success underline"
        >
          🎄 Mi Aldea navideña · {aldeaDe(totalMonedas(prog)).abiertas} de {ALDEA.length}
        </button>
      ) : null}
    </div>
  )
}

/** La tarjeta grande del reto en la pantalla del niño: en qué día va y cuántos lleva. */
function TarjetaReto({ hijo, hoy, chico, onAbrir }) {
  const hechos = diasHechos(hijo.id).size
  const empezo = retoEmpezo(hoy)
  const meta = RETO_VACACIONES.diploma
  return (
    <button
      type="button"
      onClick={onAbrir}
      className="flex w-full items-center gap-3 rounded-3xl bg-accent/15 px-4 py-3.5 text-left shadow-sm"
    >
      <span aria-hidden="true" className="text-4xl leading-none">
        🏆
      </span>
      <span className="min-w-0 flex-1">
        <span
          className={`block font-display font-black text-accent-strong ${chico ? 'text-xl' : 'text-lg'}`}
        >
          Reto de vacaciones
        </span>
        <span className="block text-sm font-bold text-slate-700">
          {!empezo
            ? 'Empieza el lunes 4 de enero · 10 minutos al día'
            : hechos >= meta
              ? `¡${hechos} días! Tu diploma ya está listo`
              : `${hechos} de 20 días · con ${meta} ganas tu diploma`}
        </span>
      </span>
      <span aria-hidden="true" className="text-2xl font-black text-accent-strong">
        ›
      </span>
    </button>
  )
}

/** Con más de un hijo, primero: ¿quién juega? Caras grandes, un toque. Cada
 * cara puede ser su foto o una mascota (dueño, 17-12-2026). */
export function QuienJuega({ jugadores, onElegir }) {
  return (
    <div className="grid grid-cols-2 gap-3 md:grid-cols-3">
      {jugadores.map((h, i) => (
        <TarjetaJugador key={h.id} hijo={h} indice={i} onElegir={onElegir} />
      ))}
    </div>
  )
}

function TarjetaJugador({ hijo, indice, onElegir }) {
  const [avatar, cambiar] = useAvatar(hijo.id)
  const [editando, setEditando] = useState(false)
  return (
    <div className="tarjeta-jugador relative">
      <button
        type="button"
        onClick={() => onElegir(hijo)}
        className="flex w-full flex-col items-center rounded-3xl bg-card px-2 pb-4 pt-5 text-center shadow-sm transition-transform active:scale-95"
      >
        <CaraHijo hijo={hijo} avatar={avatar} indice={indice} className="mb-2 h-20 w-20 text-4xl" />
        <span className="max-w-full truncate font-display text-2xl font-black text-slate-900">
          {hijo.apodo}
        </span>
        <span className="text-xs text-slate-500">{cursoDelHijo(hijo)}</span>
      </button>
      <BotonCambiarCara hijo={hijo} onClick={() => setEditando(true)} />
      <ElegirAvatar
        hijo={hijo}
        abierto={editando}
        onCerrar={() => setEditando(false)}
        avatar={avatar}
        onCambiar={cambiar}
      />
    </div>
  )
}

function BotonCambiarCara({ hijo, onClick, className = 'absolute right-2 top-2' }) {
  return (
    <button
      type="button"
      onClick={onClick}
      aria-label={`Cambiar la foto o mascota de ${hijo.apodo}`}
      className={`boton-cambiar-cara flex h-9 w-9 items-center justify-center rounded-full bg-card text-base shadow ${className}`}
    >
      ✏️
    </button>
  )
}

/** En la pantalla del niño: su cara arriba, para que la cambie también quien
 * tiene un solo hijo (ese nunca ve «¿Quién juega hoy?»). */
function CaraEditable({ hijo }) {
  const [avatar, cambiar] = useAvatar(hijo.id)
  const [editando, setEditando] = useState(false)
  return (
    <div className="flex items-center gap-3">
      <button
        type="button"
        onClick={() => setEditando(true)}
        className="relative"
        aria-label={`Cambiar la foto o mascota de ${hijo.apodo}`}
      >
        <CaraHijo hijo={hijo} avatar={avatar} className="h-16 w-16 text-3xl" />
        <span className="boton-cambiar-cara absolute -bottom-1 -right-1 flex h-7 w-7 items-center justify-center rounded-full bg-card text-sm shadow">
          ✏️
        </span>
      </button>
      {avatar ? null : (
        <button
          type="button"
          onClick={() => setEditando(true)}
          className="text-left text-sm font-bold text-primary underline"
        >
          Pon tu foto o elige una mascota
        </button>
      )}
      <ElegirAvatar
        hijo={hijo}
        abierto={editando}
        onCerrar={() => setEditando(false)}
        avatar={avatar}
        onCambiar={cambiar}
      />
    </div>
  )
}

// ── La pantalla de los papás ────────────────────────────────────────────────

const DIAS = ['L', 'M', 'M', 'J', 'V', 'S', 'D']

/** Lo de los adultos sobre un hijo: cómo va, dónde le cuesta y qué hacer hoy. */
export function ResumenPapas({ hijo, registros = [], onJugar, onTema, extra }) {
  const prog = useProgresoJuegos(hijo)
  const [inf, setInf] = useState(null)
  const sec = hijo.nivel === 'Secundaria'
  const conJuegos = hijo.nivel !== 'Inicial'
  const [aprendizajes] = useState(() =>
    conJuegos && !sec
      ? aprendizajesDelHijo(hijo)
          .filter((g) => MATERIAS[g.area])
          .flatMap((g) => g.aprendizajes)
      : [],
  )
  useEffect(() => {
    if (!conJuegos || prog === null) return undefined
    let vivo = true
    // El mismo armado del informe PDF, que se baja recién aquí para no pesar al abrir.
    Promise.all([
      import('../../lib/informeFamilia.js'),
      sec ? null : cargarActividadesAprendizaje(aprendizajes[0]?.id).catch(() => null),
    ])
      .then(([informe, datosCasa]) => {
        if (!vivo) return
        setInf(
          informe.armarInformeFamilia({
            hijo: { ...hijo, curso: cursoDelHijo(hijo) },
            aprendizajes: sec ? informe.capacidadesComoAprendizajes() : aprendizajes,
            prog,
            hoy: fechaLocal(),
            datosCasa,
            nivel: sec ? 'Secundaria' : 'Primaria',
          }),
        )
      })
      // Si falla, se ve la semana y el informe; no se dice «todavía no jugó».
      .catch(() => vivo && setInf(false))
    return () => {
      vivo = false
    }
  }, [hijo, prog, conJuegos, sec, aprendizajes])

  const casa = registros.filter((r) => r.hijo_id === hijo.id)
  const juego = semanaDe(diasDeJuego(prog))
  const enCasa = semanaDe(casa)
  const diasSemana = DIAS.filter((_, i) => juego[i] || enCasa[i]).length
  const filas = inf?.filas ?? []
  const solo = filas.reduce((s, f) => s + f.solo, 0)
  const intentos = filas.reduce((s, f) => s + f.solo + f.ayuda + f.no, 0)
  const pendiente = inf?.pendientes?.find((p) => p.enCasa?.length) ?? inf?.pendientes?.[0]
  const hoyCasa = pendiente?.enCasa?.[0]
  const error = inf?.errores?.[0]
  const unidad = sec ? 'capacidades' : 'aprendizajes'

  return (
    <section className="flex flex-col gap-3 rounded-2xl bg-card p-4 shadow-sm">
      <div className="flex items-center gap-3">
        <span className="flex h-11 w-11 shrink-0 items-center justify-center rounded-full bg-primary/15 font-display text-lg font-extrabold text-primary">
          {hijo.apodo.charAt(0).toUpperCase()}
        </span>
        <div className="min-w-0">
          <p className="truncate font-display text-lg font-extrabold text-slate-900">
            {inf?.titular ?? `Así va ${hijo.apodo}`}
          </p>
          <p className="truncate text-xs text-slate-500">
            {cursoDelHijo(hijo)} · {hijo.unidad_educativa}
          </p>
        </div>
      </div>
      {inf?.frase ? <p className="text-sm leading-relaxed text-slate-700">{inf.frase}</p> : null}

      <div>
        <p className="text-xs font-bold uppercase tracking-wide text-slate-400">Esta semana</p>
        <div className="mt-1.5 grid grid-cols-7 gap-1 text-center text-[11px] font-bold text-slate-400">
          {DIAS.map((d, i) => (
            <div key={`${d}${i}`}>
              {d}
              <span
                className={`mx-auto mt-1 flex aspect-square max-w-[34px] items-center justify-center rounded-full text-xs ${
                  juego[i]
                    ? 'bg-primary text-white'
                    : enCasa[i] === 'si'
                      ? 'bg-success text-white'
                      : enCasa[i]
                        ? 'bg-accent text-white'
                        : 'bg-slate-100'
                }`}
              >
                {juego[i] ? '🎮' : enCasa[i] ? '✓' : ''}
              </span>
            </div>
          ))}
        </div>
      </div>

      {conJuegos ? (
        <div className="grid grid-cols-3 gap-2 text-center">
          {[
            [diasSemana, diasSemana === 1 ? 'día esta semana' : 'días esta semana'],
            [
              inf ? `${inf.kpis.superados} de ${inf.kpis.total}` : '·',
              `${unidad} superados`.replace('capacidades superados', 'capacidades superadas'),
            ],
            [intentos ? `${Math.round((solo * 10) / intentos)} de 10` : '–', 'los resuelve solo'],
          ].map(([n, t]) => (
            <div key={t} className="rounded-xl bg-surface px-1 py-2">
              <span className="block font-display text-lg font-extrabold leading-tight text-slate-900">
                {n}
              </span>
              <span className="block text-[11px] leading-tight text-slate-500">{t}</span>
            </div>
          ))}
        </div>
      ) : null}

      {inf?.superados?.length ? (
        <div className="rounded-2xl bg-success/10 p-3">
          <p className="flex items-center gap-1.5 font-display text-[15px] font-extrabold text-slate-900">
            <img src={img3d('ic-check')} alt="" className="h-6 w-6" /> Ya lo logra
          </p>
          <ul className="mt-1 list-disc pl-5 text-sm text-slate-700">
            {inf.superados.slice(0, 3).map((f) => (
              <li key={f.id}>{f.texto}</li>
            ))}
          </ul>
        </div>
      ) : null}

      {pendiente && filas.some((f) => f.empezado) ? (
        <div className="rounded-2xl bg-accent/10 p-3">
          <p className="flex items-center gap-1.5 font-display text-[15px] font-extrabold text-slate-900">
            <img src={img3d('ic-pista')} alt="" className="h-6 w-6" /> Le está costando
          </p>
          <ul className="mt-1 list-disc pl-5 text-sm text-slate-700">
            {inf.pendientes.slice(0, 2).map((f) => (
              <li key={f.id}>{f.texto}</li>
            ))}
          </ul>
          {error ? (
            <p className="mt-2 rounded-xl bg-card p-2.5 text-[13px] leading-snug text-slate-700">
              <b>Lo que más se equivoca:</b> {error.que}
              <br />
              <b>Cómo ayudar:</b> {error.ayuda}
            </p>
          ) : null}
        </div>
      ) : null}

      {hoyCasa ? (
        <div className="rounded-2xl bg-primary/5 p-3">
          <p className="flex items-center gap-1.5 font-display text-[15px] font-extrabold text-slate-900">
            <img src={img3d('ic-corazon')} alt="" className="h-6 w-6" /> Hoy en casa ·{' '}
            {hoyCasa.minutos} min
          </p>
          <p className="mt-1 text-sm leading-relaxed text-slate-700">
            <b>{hoyCasa.titulo}.</b> {hoyCasa.paso}
          </p>
          {onJugar ? (
            <button type="button" onClick={onJugar} className="mt-2 text-sm font-bold text-primary">
              Verla completa en su camino ›
            </button>
          ) : null}
        </div>
      ) : null}

      {/* La semana para compartir por WhatsApp (paquete CHISPA, parte 5). */}
      {conJuegos ? (
        <SemanaFamilia hijo={hijo} prog={prog} onTema={onTema} onJugar={onJugar} />
      ) : null}

      {/* Secundaria: una pregunta de la vida diaria por semana. */}
      {sec ? <PreguntaEnCasa hijo={hijo} /> : null}

      {/* El mini proyecto comunitario del trimestre, versión familia. */}
      {conJuegos ? <ProyectoFamilia hijo={hijo} /> : null}

      {!conJuegos || (inf && !filas.some((f) => f.empezado)) ? (
        <p className="text-sm leading-relaxed text-slate-600">
          {conJuegos
            ? `Cuando ${hijo.apodo} juegue, aquí van a ver qué ya logra, dónde le cuesta y qué hacer en casa. Con 5 a 10 minutos al día alcanza.`
            : 'Elijan juntos un aprendizaje y hagan la actividad en casa: aquí verán los días que practicaron.'}
        </p>
      ) : null}

      {conJuegos && prog !== null ? (
        // Con los estilos de los juegos, donde vive esta tarjeta.
        <div className="juegos-familia">
          <TarjetaInforme
            hijo={hijo}
            aprendizajes={sec ? CAPACIDADES_FAMILIA : aprendizajes}
            prog={prog}
            hoy={fechaLocal()}
            nivel={sec ? 'Secundaria' : 'Primaria'}
          />
        </div>
      ) : null}
      {extra}
    </section>
  )
}
