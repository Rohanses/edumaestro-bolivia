import { useCallback, useEffect, useState } from 'react'
import { Navigate } from 'react-router-dom'
import { useAuth } from '../hooks/useAuth.js'
import Logo from '../components/Logo.jsx'
import Button from '../components/ui/Button.jsx'
import {
  ETAPAS,
  MOMENTOS,
  RESULTADOS,
  actividadDeCasa,
  codigoValido,
  etapaFamilia,
  formatoCodigo,
  semanaDe,
} from '../lib/familia.js'
import { hayEntradaFamilia, limpiarEntradaFamilia } from '../lib/familiaEntrada.js'
import { marcarCuentaFamilia, misHijos, misRegistros, registrarResultado, vincularCodigo } from '../lib/familiaQueries.js'
import { AREAS_REFUERZO } from '../lib/rutaRefuerzoDatos.js'
import { MATERIA_NOMBRE, cargarTransversal, esTransversal } from '../lib/bancoTransversal.js'
import { traducirError } from '../lib/traducirError.js'

// Naturales y Sociales llegan sólo por el banco transversal, no por la Ruta.
const nombreArea = (clave) => AREAS_REFUERZO[clave]?.nombre ?? MATERIA_NOMBRE[clave] ?? ''

/**
 * El Espacio familia (ver lib/familia.js). Pensado para el celular del papá o
 * la mamá: una columna, botones grandes, sin el menú del maestro.
 */
export default function Familia() {
  const { user, loading, identidad, refreshProfile, signOut } = useAuth()
  const [hijos, setHijos] = useState(null)
  const [registros, setRegistros] = useState([])
  const [error, setError] = useState('')
  const [sinActivar, setSinActivar] = useState(false)
  const [vista, setVista] = useState('inicio')
  const [hijoActivo, setHijoActivo] = useState('')

  const cargar = useCallback(async () => {
    try {
      const [h, r] = await Promise.all([misHijos(), misRegistros()])
      // La actividad que el maestro eligió en su PDC vive en el banco transversal
      // (~380 KB): sólo se baja si algún hijo la tiene.
      if (h.some((x) => esTransversal(x.ind_id))) await cargarTransversal()
      setHijos(h)
      setRegistros(r)
      setError('')
      if (!h.length) setVista('vincular')
    } catch (err) {
      if (err.sinActivar) setSinActivar(true)
      else setError(traducirError(err))
      setHijos([])
    }
  }, [])

  useEffect(() => {
    if (!user) return
    // Volvió de crear su cuenta con Google desde aquí: se marca como familia.
    if (hayEntradaFamilia()) {
      limpiarEntradaFamilia()
      marcarCuentaFamilia().then((ok) => ok && refreshProfile())
    }
    Promise.resolve().then(cargar)
  }, [user, cargar, refreshProfile])

  if (loading) return <Pantalla><p className="py-10 text-center text-slate-500">Cargando…</p></Pantalla>
  if (!user) return <Navigate to="/familia/entrar" replace />

  const nombre = String(identidad?.nombre_completo ?? '').split(' ')[0]
  const hijo = hijos?.find((h) => h.codigo === hijoActivo)

  if (sinActivar) {
    return (
      <Pantalla titulo={nombre ? `Hola, ${nombre}` : 'Espacio familia'} onSalir={signOut}>
        <div className="rounded-2xl bg-card p-5 shadow-sm">
          <p className="font-semibold text-slate-800">El Espacio familia todavía no está abierto.</p>
          <p className="mt-2 text-sm text-slate-600">
            Tu cuenta ya está creada. En cuanto se abra, podrás ingresar el código que te dio el maestro.
          </p>
        </div>
      </Pantalla>
    )
  }

  if (vista === 'actividad' && hijo) {
    return (
      <Actividad
        hijo={hijo}
        onVolver={() => setVista('inicio')}
        onRegistrado={(r) => setRegistros((rs) => [r, ...rs])}
      />
    )
  }

  return (
    <Pantalla
      titulo={vista === 'vincular' ? 'Ingresa el código de tu hijo' : vista === 'avance' ? 'Así van tus hijos' : nombre ? `Hola, ${nombre}` : 'Espacio familia'}
      onSalir={signOut}
      pie={
        hijos?.length ? (
          <Pestanas
            activa={vista}
            onCambiar={setVista}
            opciones={[
              ['inicio', 'Inicio', '🏠'],
              ['avance', 'Avance', '📈'],
              ['vincular', 'Otro hijo', '＋'],
            ]}
          />
        ) : null
      }
    >
      {error ? <p className="rounded-xl bg-danger/10 p-3 text-sm text-danger">{error}</p> : null}
      {hijos === null ? <p className="py-10 text-center text-slate-500">Cargando…</p> : null}

      {hijos && vista === 'vincular' ? (
        <Vincular
          primero={!hijos.length}
          onVinculado={(h) => {
            setHijos((hs) => [...(hs ?? []).filter((x) => x.codigo !== h.codigo), h])
            setVista('inicio')
          }}
        />
      ) : null}

      {hijos?.length && vista === 'inicio'
        ? hijos.map((h) => (
            <TarjetaHijo
              key={h.codigo}
              hijo={h}
              onActividad={() => {
                setHijoActivo(h.codigo)
                setVista('actividad')
              }}
            />
          ))
        : null}

      {hijos?.length && vista === 'avance' ? <Avance hijos={hijos} registros={registros} /> : null}
    </Pantalla>
  )
}

function Pantalla({ titulo = 'Espacio familia', subtitulo = 'pdcfaster · Familia', onSalir, pie, children }) {
  return (
    <div className="min-h-screen bg-surface pb-24">
      <header className="cabecera-inicio rounded-b-[28px] px-5 pb-8 pt-5 text-white">
        <div className="mx-auto flex max-w-md items-center justify-between gap-3">
          <div className="flex items-center gap-2">
            <Logo size={30} />
            <span className="text-xs font-semibold uppercase tracking-wider text-white/80">{subtitulo}</span>
          </div>
          {onSalir ? (
            <button type="button" onClick={onSalir} className="rounded-full bg-white/15 px-3 py-1.5 text-xs font-semibold">
              Salir
            </button>
          ) : null}
        </div>
        <h1 className="mx-auto mt-3 max-w-md font-display text-2xl font-extrabold leading-tight">{titulo}</h1>
      </header>
      <main className="mx-auto -mt-4 flex max-w-md flex-col gap-3 px-4">{children}</main>
      {pie}
    </div>
  )
}

function Pestanas({ activa, onCambiar, opciones }) {
  return (
    <nav
      aria-label="Menú de la familia"
      className="fixed inset-x-0 bottom-0 border-t border-border bg-card pb-[env(safe-area-inset-bottom)]"
    >
      <div className="mx-auto grid max-w-md grid-cols-3">
        {opciones.map(([id, texto, icono]) => (
          <button
            key={id}
            type="button"
            aria-current={activa === id ? 'page' : undefined}
            onClick={() => onCambiar(id)}
            className={`flex flex-col items-center gap-0.5 py-2.5 text-xs font-bold ${activa === id ? 'text-primary' : 'text-slate-400'}`}
          >
            <span className="text-lg" aria-hidden="true">
              {icono}
            </span>
            {texto}
          </button>
        ))}
      </div>
    </nav>
  )
}

function Etapas({ nivel }) {
  const e = etapaFamilia(nivel)
  if (e === null) return null
  return (
    <div className="mt-3 grid grid-cols-3 gap-1.5">
      {ETAPAS.map((x, i) => (
        <div
          key={x.id}
          className={`rounded-xl px-1 py-2 text-center text-[11px] font-bold leading-tight ${
            i === e ? 'bg-success/15 text-success ring-2 ring-success' : i < e ? 'bg-success/10 text-success' : 'bg-slate-100 text-slate-400'
          }`}
        >
          <span className={`block text-xl ${i > e ? 'opacity-40 grayscale' : ''}`} aria-hidden="true">
            {x.icono}
          </span>
          {x.texto}
        </div>
      ))}
    </div>
  )
}

function TarjetaHijo({ hijo, onActividad }) {
  const act = actividadDeCasa({ areaClave: hijo.area_clave, indId: hijo.ind_id, nivel: hijo.nivel, indicador: hijo.indicador })
  const area = nombreArea(hijo.area_clave)
  return (
    <section className="rounded-2xl bg-card p-4 shadow-sm">
      <div className="flex items-center gap-3">
        <span className="flex h-11 w-11 shrink-0 items-center justify-center rounded-full bg-accent/15 font-display text-lg font-extrabold text-accent">
          {hijo.estudiante.charAt(0)}
        </span>
        <div className="min-w-0">
          <p className="truncate font-bold text-slate-900">{hijo.estudiante}</p>
          <p className="text-xs leading-snug text-slate-500">
            {[hijo.curso_label, area].filter(Boolean).join(' · ')}
            {hijo.docente_nombre ? <><br />Prof. {hijo.docente_nombre}</> : null}
          </p>
        </div>
      </div>
      <p className="mt-3 text-sm leading-relaxed text-slate-600">
        Está fortaleciendo: <strong className="text-slate-800">{hijo.indicador}</strong>
      </p>
      <Etapas nivel={hijo.nivel} />
      <button
        type="button"
        onClick={onActividad}
        className="mt-3 flex w-full items-center gap-3 rounded-xl bg-primary/10 p-3 text-left"
      >
        <span className="min-w-0 flex-1">
          <span className="block text-sm font-bold text-primary">Actividad de hoy: {act.titulo}</span>
          <span className="text-xs text-slate-600">{act.minutos} minutos · con cosas de la casa</span>
        </span>
        <span aria-hidden="true" className="flex h-9 w-9 items-center justify-center rounded-full bg-primary text-white">
          ›
        </span>
      </button>
    </section>
  )
}

function Vincular({ primero, onVinculado }) {
  const [texto, setTexto] = useState('')
  const [encontrado, setEncontrado] = useState(null)
  const [error, setError] = useState('')
  const [cargando, setCargando] = useState(false)

  const buscar = async (e) => {
    e.preventDefault()
    setError('')
    if (!codigoValido(texto)) {
      setError('El código tiene 8 letras y números, por ejemplo K7Q2-M9XD.')
      return
    }
    setCargando(true)
    try {
      const h = await vincularCodigo(texto)
      if (h) setEncontrado(h)
      else setError('No encontramos ese código. Revísalo letra por letra o pídeselo otra vez al maestro.')
    } catch (err) {
      setError(/demasiados/.test(err.message) ? 'Esta cuenta ya tiene demasiados hijos vinculados.' : traducirError(err))
    } finally {
      setCargando(false)
    }
  }

  if (encontrado) {
    const area = nombreArea(encontrado.area_clave)
    const filas = [
      ['Estudiante', encontrado.estudiante],
      ['Unidad educativa', encontrado.unidad_educativa],
      ['Curso', encontrado.curso_label],
      ['Maestro', encontrado.docente_nombre],
      ['Materia', area],
    ].filter(([, v]) => v)
    return (
      <section className="rounded-2xl border-2 border-success bg-card p-4">
        <p className="text-xs font-bold uppercase tracking-wider text-success">Encontramos a tu hijo</p>
        <dl className="mt-2 divide-y divide-border text-sm">
          {filas.map(([k, v]) => (
            <div key={k} className="flex justify-between gap-3 py-1.5">
              <dt className="text-slate-500">{k}</dt>
              <dd className="text-right font-semibold text-slate-800">{v}</dd>
            </div>
          ))}
        </dl>
        <Button size="lg" className="mt-3 w-full" onClick={() => onVinculado(encontrado)}>
          Listo, ver su actividad
        </Button>
      </section>
    )
  }

  return (
    <>
      <form onSubmit={buscar} className="rounded-2xl bg-card p-4 shadow-sm">
        <label htmlFor="codigo-familia" className="text-sm font-semibold text-slate-700">
          Código que te dio el maestro
        </label>
        <input
          id="codigo-familia"
          autoComplete="off"
          autoCapitalize="characters"
          value={texto}
          onChange={(e) => setTexto(e.target.value)}
          placeholder="K7Q2-M9XD"
          className="mt-2 w-full rounded-xl border border-border bg-card px-3 py-3 text-center font-display text-2xl font-extrabold uppercase tracking-[0.15em] text-slate-900"
        />
        {error ? <p className="mt-2 text-sm text-danger">{error}</p> : null}
        <Button type="submit" size="lg" className="mt-3 w-full" loading={cargando}>
          Buscar
        </Button>
      </form>
      <p className="rounded-xl border border-dashed border-border bg-card/60 p-3 text-xs leading-relaxed text-slate-600">
        {primero
          ? 'El maestro de tu hijo te manda un código por WhatsApp o en una tira de papel. Cada código es de un solo estudiante.'
          : 'Si tienes otro hijo en la escuela, ingresa el código que te dio su maestro.'}
      </p>
    </>
  )
}

function Actividad({ hijo, onVolver, onRegistrado }) {
  const act = actividadDeCasa({ areaClave: hijo.area_clave, indId: hijo.ind_id, nivel: hijo.nivel, indicador: hijo.indicador })
  // Sin preguntas ni cosas que mirar, el cuarto momento es sólo «cómo les fue».
  const [momento, setMomento] = useState(0)
  const [respuestas, setRespuestas] = useState({})
  const [vistos, setVistos] = useState({})
  const [ayuda, setAyuda] = useState('')
  const [resultado, setResultado] = useState('')
  const [nota, setNota] = useState('')
  const [guardado, setGuardado] = useState(false)
  const [guardando, setGuardando] = useState(false)
  const [error, setError] = useState('')

  const guardar = async () => {
    setGuardando(true)
    setError('')
    try {
      const r = await registrarResultado({ codigo: hijo.codigo, indId: hijo.ind_id, nivel: hijo.nivel, resultado, nota })
      onRegistrado(r)
      setGuardado(true)
    } catch (err) {
      setError(traducirError(err))
    } finally {
      setGuardando(false)
    }
  }

  const lista = (items, ordenada) => {
    const Tag = ordenada ? 'ol' : 'ul'
    return (
      <Tag className={`mt-2 space-y-1 pl-5 text-[15px] leading-relaxed text-slate-800 ${ordenada ? 'list-decimal' : 'list-disc'}`}>
        {items.map((x) => (
          <li key={x}>{x}</li>
        ))}
      </Tag>
    )
  }
  const tarjeta = 'rounded-2xl bg-card p-4 shadow-sm'
  const rotulo = 'text-xs font-bold uppercase tracking-wider text-slate-400'

  return (
    <Pantalla titulo={`${act.titulo} · ${act.minutos} min`} subtitulo={hijo.estudiante}>
      <button type="button" onClick={onVolver} className="self-start rounded-full bg-card px-3 py-1.5 text-sm font-semibold text-primary shadow-sm">
        ← Volver
      </button>
      <div className="grid grid-cols-4 gap-1" role="tablist" aria-label="Momentos de la actividad">
        {MOMENTOS.map((m, i) => (
          <button
            key={m}
            type="button"
            role="tab"
            aria-selected={i === momento}
            onClick={() => setMomento(i)}
            className={`rounded-xl px-1 py-2 text-[11px] font-bold ${i === momento ? 'bg-primary text-white' : i < momento ? 'bg-success/15 text-success' : 'bg-slate-100 text-slate-500'}`}
          >
            <span className="block text-sm">{i < momento ? '✓' : i + 1}</span>
            {m}
          </button>
        ))}
      </div>

      {momento === 0 ? (
        <>
          <section className={tarjeta}>
            <p className={rotulo}>Necesitas</p>
            {lista(act.materiales)}
          </section>
          {act.preparar ? (
            <section className={tarjeta}>
              <p className={rotulo}>Antes de empezar</p>
              <p className="mt-2 text-[15px] leading-relaxed text-slate-800">{act.preparar}</p>
            </section>
          ) : null}
          {act.texto ? <Cuento texto={act.texto} /> : null}
        </>
      ) : null}

      {momento === 1 ? (
        <>
          <section className="rounded-2xl bg-accent/10 p-4">
            <p className="text-xs font-bold uppercase tracking-wider text-accent">Puedes decirle</p>
            <p className="mt-1 text-[15px] leading-relaxed text-slate-800">«{act.decir}»</p>
          </section>
          {act.explicar.length ? (
            <section className={tarjeta}>
              <p className={rotulo}>Paso a paso</p>
              {lista(act.explicar, true)}
            </section>
          ) : null}
        </>
      ) : null}

      {momento === 2 ? (
        <>
          {act.texto ? <Cuento texto={act.texto} /> : null}
          <section className={tarjeta}>
            <p className={rotulo}>Ahora le toca a {hijo.estudiante.split(' ')[0]}</p>
            {lista(act.practicar, true)}
          </section>
          <section className={tarjeta}>
            <p className="text-sm font-bold text-success">Cómo ayudar sin hacer la tarea</p>
            {lista(act.ayuda)}
          </section>
        </>
      ) : null}

      {momento === 3 ? (
        <>
          {act.comprobar?.tipo === 'preguntas' ? (
            <section className={`${tarjeta} space-y-4`}>
              <p className={rotulo}>Pregúntale y deja que responda</p>
              {act.comprobar.preguntas.map((p, pi) => {
                const r = respuestas[pi]
                return (
                  <div key={p.q}>
                    <p className="font-semibold leading-snug text-slate-900">{p.q}</p>
                    <div className="mt-2 flex gap-1.5">
                      {p.o.map((o, oi) => (
                        <button
                          key={o}
                          type="button"
                          onClick={() => setRespuestas((x) => ({ ...x, [pi]: oi }))}
                          className={`flex-1 rounded-xl border-[1.5px] py-2.5 font-bold ${
                            r === oi ? (oi === p.ok ? 'border-success bg-success/10 text-success' : 'border-accent bg-accent/10 text-accent') : 'border-border bg-card text-slate-800'
                          }`}
                        >
                          {o}
                        </button>
                      ))}
                    </div>
                    {r !== undefined ? (
                      <p className="mt-1 text-xs text-slate-600" aria-live="polite">
                        {r === p.ok ? '¡Muy bien!' : `Casi. ${p.pista}`}
                      </p>
                    ) : null}
                  </div>
                )
              })}
            </section>
          ) : null}
          {act.comprobar?.tipo === 'observar' ? (
            <section className={tarjeta}>
              <p className={rotulo}>Mira mientras juegan</p>
              <div className="mt-2 space-y-1.5">
                {act.comprobar.items.map((it) => (
                  <label key={it} className="flex items-center gap-3 rounded-xl border border-border px-3 py-2.5 text-sm text-slate-800">
                    <input
                      type="checkbox"
                      checked={Boolean(vistos[it])}
                      onChange={(e) => setVistos((v) => ({ ...v, [it]: e.target.checked }))}
                      className="h-5 w-5 accent-success"
                    />
                    {it}
                  </label>
                ))}
              </div>
            </section>
          ) : null}

          <section className={`${tarjeta} space-y-3`}>
            <p className={rotulo}>¿Cómo les fue hoy?</p>
            <div className="grid grid-cols-3 gap-1.5">
              {Object.entries(RESULTADOS).map(([id, r]) => (
                <button
                  key={id}
                  type="button"
                  aria-pressed={resultado === id}
                  disabled={guardado}
                  onClick={() => setResultado(id)}
                  className={`flex flex-col items-center gap-0.5 rounded-xl border-[1.5px] py-2.5 text-xs font-bold ${resultado === id ? 'border-primary bg-primary/10 text-primary' : 'border-border text-slate-700'}`}
                >
                  <span className="text-xl" aria-hidden="true">
                    {r.icono}
                  </span>
                  {r.texto}
                </button>
              ))}
            </div>
            <label htmlFor="nota-familia" className={`${rotulo} block`}>
              Nota para el maestro (opcional)
            </label>
            <textarea
              id="nota-familia"
              value={nota}
              disabled={guardado}
              maxLength={300}
              onChange={(e) => setNota(e.target.value)}
              placeholder="Ej.: Se confunde cuando tiene que llevar."
              className="min-h-[70px] w-full rounded-xl border border-border bg-card p-3 text-sm text-slate-800"
            />
            {error ? <p className="text-sm text-danger">{error}</p> : null}
            {guardado ? (
              <p className="rounded-xl bg-success/10 p-3 text-sm font-semibold text-success">
                Guardado. {hijo.docente_nombre ? `Prof. ${hijo.docente_nombre}` : 'Su maestro'} lo verá en su Cuaderno. Mañana pueden repetirla o
                descansar.
              </p>
            ) : (
              <Button size="lg" className="w-full" disabled={!resultado} loading={guardando} onClick={guardar}>
                Enviar al maestro
              </Button>
            )}
          </section>
        </>
      ) : null}

      <div className="flex flex-wrap gap-1.5">
        {[
          ['sinMateriales', 'No tengo esos materiales'],
          ['seFrustro', 'Se frustró'],
        ].map(([k, t]) => (
          <button
            key={k}
            type="button"
            aria-expanded={ayuda === k}
            onClick={() => setAyuda((a) => (a === k ? '' : k))}
            className={`rounded-full border px-3 py-2 text-xs font-bold ${ayuda === k ? 'border-primary bg-primary/10 text-primary' : 'border-border bg-card text-slate-600'}`}
          >
            {t}
          </button>
        ))}
      </div>
      {ayuda ? <p className="rounded-xl bg-primary/10 p-3 text-sm leading-relaxed text-slate-800">{act[ayuda]}</p> : null}

      <div className="flex gap-2 pb-4">
        {momento > 0 ? (
          <Button variant="secondary" onClick={() => setMomento((m) => m - 1)}>
            Atrás
          </Button>
        ) : null}
        {momento < 3 ? (
          <Button className="flex-1" onClick={() => setMomento((m) => m + 1)}>
            Siguiente: {MOMENTOS[momento + 1]}
          </Button>
        ) : null}
      </div>
    </Pantalla>
  )
}

function Cuento({ texto }) {
  return <p className="rounded-2xl border border-border bg-card p-4 font-display text-xl font-bold leading-relaxed text-slate-900">{texto}</p>
}

function Avance({ hijos, registros }) {
  const dias = ['L', 'M', 'M', 'J', 'V', 'S', 'D']
  return (
    <>
      {hijos.map((h) => {
        const suyos = registros.filter((r) => r.codigo === h.codigo)
        const semana = semanaDe(suyos)
        const veces = semana.filter(Boolean).length
        const e = etapaFamilia(h.nivel)
        return (
          <section key={h.codigo} className="rounded-2xl bg-card p-4 shadow-sm">
            <div className="flex items-center justify-between gap-2">
              <div className="min-w-0">
                <p className="truncate font-bold text-slate-900">{h.estudiante}</p>
                <p className="text-xs text-slate-500">Practicaron {veces} {veces === 1 ? 'vez' : 'veces'} esta semana</p>
              </div>
              {e !== null ? (
                <span className="shrink-0 rounded-full bg-success/10 px-2.5 py-1 text-[11px] font-bold text-success">
                  {ETAPAS[e].icono} {ETAPAS[e].texto}
                </span>
              ) : null}
            </div>
            <div className="mt-3 grid grid-cols-7 gap-1 text-center text-[11px] font-bold text-slate-400">
              {dias.map((d, i) => (
                <div key={`${d}${i}`}>
                  {d}
                  <span
                    className={`mx-auto mt-1 flex aspect-square max-w-[36px] items-center justify-center rounded-full text-sm ${
                      semana[i] === 'si' ? 'bg-success text-white' : semana[i] === 'costo' ? 'bg-accent text-white' : semana[i] === 'no' ? 'bg-slate-300 text-white' : 'bg-slate-100'
                    }`}
                  >
                    {semana[i] === 'si' ? '✓' : semana[i] === 'costo' ? '~' : ''}
                  </span>
                </div>
              ))}
            </div>
            {suyos.length ? (
              <ul className="mt-3 divide-y divide-border text-sm">
                {suyos.slice(0, 4).map((r) => (
                  <li key={r.id} className="py-2">
                    <span className="font-semibold text-slate-800">{RESULTADOS[r.resultado]?.texto}</span>
                    <span className="text-slate-500"> · {new Date(r.creado).toLocaleDateString('es-BO', { weekday: 'long', day: 'numeric' })}</span>
                    {r.nota ? <span className="block text-xs italic text-slate-500">«{r.nota}»</span> : null}
                  </li>
                ))}
              </ul>
            ) : (
              <p className="mt-3 text-sm text-slate-500">Todavía no registraron ninguna actividad.</p>
            )}
            <p className="mt-2 text-[11px] text-slate-400">Código {formatoCodigo(h.codigo)}</p>
          </section>
        )
      })}
      <p className="rounded-xl border border-dashed border-border bg-card/60 p-3 text-xs leading-relaxed text-slate-600">
        Al cierre del trimestre el maestro vuelve a revisar lo que su hijo estaba fortaleciendo. Si sube de etapa, aquí lo
        verás con una ⭐.
      </p>
    </>
  )
}
