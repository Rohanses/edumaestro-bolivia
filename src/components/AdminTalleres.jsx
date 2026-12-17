import { useEffect, useState } from 'react'
import Card from './ui/Card.jsx'
import { ideasParaVotar } from '../lib/talleresOferta.js'
import Badge from './ui/Badge.jsx'
import Input from './ui/Input.jsx'
import Modal from './ui/Modal.jsx'
import { useToast } from './ui/Toast.jsx'
import {
  borrarLeccion,
  borrarTaller,
  fetchInscritosAdmin,
  fetchTalleresAdmin,
  fetchVotos,
  fetchPostulaciones,
  estadoPostulacion,
  guardarLeccion,
  guardarTaller,
} from '../lib/talleresQueries.js'
import {
  avisoInscritos,
  cupoDelTaller,
  cursoTexto,
  enlaceWhatsApp,
  fechasTexto,
  idYoutube,
  practicaDe,
  precioTexto,
} from '../lib/talleresFamilia.js'
import {
  NIVELES,
  TALLERES_CATALOGO,
  arteDelTaller,
  filaDelCatalogo,
  leccionesDelCatalogo,
  yaPublicado,
} from '../lib/talleresCatalogo.js'

const tallerNuevo = () => ({
  titulo: '',
  descripcion: '',
  emoji: '🎨',
  edad_min: '',
  edad_max: '',
  precio_bs: 0,
  dia_practica: '',
  lugar: '',
  mapa_url: '',
  clase_url: '',
  minimo_inscritos: 0,
  llevar: '',
  fecha_inicio: '',
  fecha_fin: '',
  cupos: '',
  whatsapp: '',
  publicado: false,
  orden: 0,
})

const AREA =
  'w-full rounded-xl border border-border bg-card/70 px-3.5 py-2.5 text-sm text-slate-800 focus:border-primary focus:outline-none focus:ring-4 focus:ring-primary/20'

/**
 * Pestaña «Talleres» de /admin (dueño, 24-11-2026): el dueño carga los
 * talleres para niños que ven las familias en «Todo para tu familia». Cada uno
 * es mixto: teoría en la app (lecciones) y práctica presencial, por clase
 * virtual o las dos (dueño, 12-12-2026).
 */
export default function AdminTalleres() {
  const { toast, confirmar } = useToast()
  const [datos, setDatos] = useState(null)
  const [error, setError] = useState('')
  const [taller, setTaller] = useState(null) // { …form, id? }
  const [leccion, setLeccion] = useState(null) // { tallerId, id?, …form }
  const [guardando, setGuardando] = useState(false)

  const cargar = () =>
    Promise.all([
      fetchTalleresAdmin(),
      fetchInscritosAdmin().catch(() => null),
      fetchVotos().catch(() => null),
      fetchPostulaciones().catch(() => null),
    ])
      .then(([d, inscritos, votos, talleristas]) =>
        setDatos({ ...d, inscritos, votos, talleristas }),
      )
      .catch((e) => setError(e.message))
  useEffect(() => {
    cargar()
  }, [])

  const conGuardado = async (fn, ok) => {
    setGuardando(true)
    try {
      await fn()
      toast(ok)
      await cargar()
      return true
    } catch (e) {
      toast(e.message, 'error')
      return false
    } finally {
      setGuardando(false)
    }
  }

  const guardarT = async () => {
    if (!taller.titulo.trim()) return toast('Ponle un nombre al taller', 'error')
    const ok = await conGuardado(
      () => guardarTaller(taller.id, taller),
      taller.id ? 'Taller guardado' : 'Taller creado ✓',
    )
    if (ok) setTaller(null)
  }

  const guardarL = async () => {
    if (!leccion.titulo.trim()) return toast('Ponle un título a la lección', 'error')
    const ok = await conGuardado(
      () => guardarLeccion(leccion.tallerId, leccion.id, leccion),
      'Lección guardada ✓',
    )
    if (ok) setLeccion(null)
  }

  const borrarT = async (t) => {
    const ok = await confirmar({
      titulo: 'Borrar taller',
      mensaje: `¿Borrar «${t.titulo}» con sus ${t.lecciones.length} lecciones? No se puede deshacer. Si sólo quieres que no se vea, ocúltalo.`,
      textoConfirmar: 'Borrar',
      peligro: true,
    })
    if (ok) conGuardado(() => borrarTaller(t.id), 'Taller borrado')
  }

  const borrarL = async (l) => {
    const ok = await confirmar({
      titulo: 'Borrar lección',
      mensaje: `¿Borrar la lección «${l.titulo}»?`,
      textoConfirmar: 'Borrar',
      peligro: true,
    })
    if (ok) conGuardado(() => borrarLeccion(l.id), 'Lección borrada')
  }

  if (error) return <Card className="p-4 text-sm text-danger">Error: {error}</Card>
  if (!datos) return <Card className="p-4 text-sm text-slate-500">Cargando talleres…</Card>
  if (datos.sinTabla)
    return (
      <Card className="p-4 text-sm text-slate-600">
        Falta crear las tablas de talleres en la base de datos
        (supabase/migrations/2026-11-24-talleres-familia.sql). Cuando estén, aquí podrás cargar los
        talleres.
      </Card>
    )

  const campo = (k) => ({
    name: k,
    value: taller[k] ?? '',
    onChange: (e) => setTaller({ ...taller, [k]: e.target.value }),
  })
  const campoL = (k) => ({
    name: `leccion-${k}`,
    value: leccion[k] ?? '',
    onChange: (e) => setLeccion({ ...leccion, [k]: e.target.value }),
  })

  const publicarListo = (c) =>
    conGuardado(async () => {
      const orden = (datos.talleres.at(-1)?.orden ?? 0) + 1
      const id = await guardarTaller(null, filaDelCatalogo(c, orden))
      for (const [i, l] of leccionesDelCatalogo(c).entries())
        await guardarLeccion(id, null, { ...l, orden: i + 1 })
    }, `«${c.titulo}» publicado ✓`)

  return (
    <div className="space-y-3">
      <TalleresListos talleres={datos.talleres} guardando={guardando} onPublicar={publicarListo} />
      {datos.votos ? <PedidosFamilias talleres={datos.talleres} votos={datos.votos} /> : null}
      {datos.talleristas?.length ? <Talleristas lista={datos.talleristas} /> : null}
      <button
        type="button"
        onClick={() => setTaller(tallerNuevo())}
        className="w-full rounded-xl bg-primary py-2.5 text-sm font-medium text-white hover:bg-primary-dark"
      >
        + Nuevo taller
      </button>
      <p className="text-xs text-slate-500">
        Las familias ven los talleres publicados en «Para papá y mamá → Todo para tu familia». Se
        inscriben en la app con un toque (si falta la tabla de inscripciones, por WhatsApp al número
        que pongas). Un taller con la fecha de fin pasada ya no se muestra.
      </p>

      {datos.talleres.map((t) => (
        <Card key={t.id} className="space-y-2 p-3">
          <div className="flex items-start justify-between gap-3">
            <div className="flex min-w-0 gap-3">
              <span aria-hidden="true" className="text-3xl">
                {t.emoji || '🎨'}
              </span>
              <div className="min-w-0">
                <div className="flex flex-wrap items-center gap-1.5">
                  <Badge variant={t.publicado ? 'green' : 'amber'}>
                    {t.publicado ? 'publicado' : 'oculto'}
                  </Badge>
                  <Badge variant={Number(t.precio_bs) > 0 ? 'gray' : 'amber'}>
                    {precioTexto(t.precio_bs)}
                  </Badge>
                </div>
                <p className="mt-1 text-sm font-semibold text-slate-800">{t.titulo}</p>
                <p className="text-xs text-slate-500">
                  {[
                    cursoTexto(t),
                    practicaDe(t).modo || 'práctica sin anunciar',
                    t.dia_practica,
                    t.lugar,
                    fechasTexto(t),
                  ]
                    .filter(Boolean)
                    .join(' · ')}
                </p>
              </div>
            </div>
            <div className="flex shrink-0 flex-col gap-1 text-right">
              <button
                type="button"
                onClick={() => setTaller({ ...tallerNuevo(), ...t })}
                className="text-xs font-medium text-primary hover:underline"
              >
                Editar
              </button>
              <button
                type="button"
                onClick={() =>
                  conGuardado(
                    () => guardarTaller(t.id, { ...t, publicado: !t.publicado }),
                    t.publicado ? 'Taller oculto' : 'Taller publicado ✓',
                  )
                }
                className="text-xs font-medium text-slate-500 hover:underline"
              >
                {t.publicado ? 'Ocultar' : 'Publicar'}
              </button>
              <button
                type="button"
                onClick={() => borrarT(t)}
                className="text-xs font-medium text-danger hover:underline"
              >
                Borrar
              </button>
            </div>
          </div>
          {datos.inscritos ? (
            <Inscritos t={t} lista={datos.inscritos.filter((i) => i.taller_id === t.id)} />
          ) : null}
          <ol className="divide-y divide-border rounded-xl bg-slate-50 px-3">
            {t.lecciones.map((l, i) => (
              <li key={l.id} className="flex items-center gap-2 py-2 text-sm">
                <span className="w-5 text-xs font-bold text-slate-400">{i + 1}</span>
                <span className="min-w-0 flex-1 truncate text-slate-700">
                  {l.titulo}
                  {l.video_url ? ' · ▶' : ''}
                </span>
                <span className="text-[11px] text-slate-500">
                  {datos.porLeccion?.[l.id] ?? 0} la hicieron
                </span>
                <button
                  type="button"
                  onClick={() => setLeccion({ tallerId: t.id, ...l })}
                  className="text-xs font-medium text-primary hover:underline"
                >
                  Editar
                </button>
                <button
                  type="button"
                  onClick={() => borrarL(l)}
                  className="text-xs font-medium text-danger hover:underline"
                >
                  Borrar
                </button>
              </li>
            ))}
            <li className="py-2">
              <button
                type="button"
                onClick={() =>
                  setLeccion({
                    tallerId: t.id,
                    orden: (t.lecciones.at(-1)?.orden ?? 0) + 1,
                    titulo: '',
                    texto: '',
                    video_url: '',
                    actividad: '',
                  })
                }
                className="text-xs font-semibold text-primary hover:underline"
              >
                + Agregar lección
              </button>
            </li>
          </ol>
        </Card>
      ))}

      <Modal
        open={!!taller}
        onClose={() => setTaller(null)}
        title={taller?.id ? 'Editar taller' : 'Nuevo taller'}
      >
        {taller && (
          <div className="space-y-3">
            <div className="grid grid-cols-[1fr_5rem] gap-2">
              <Input label="Nombre del taller" placeholder="Huerto en casa" {...campo('titulo')} />
              <Input label="Dibujo" placeholder="🌱" {...campo('emoji')} />
            </div>
            <label className="block text-sm font-medium text-slate-700">
              De qué trata
              <textarea rows={3} className={`${AREA} mt-1.5`} {...campo('descripcion')} />
            </label>
            <div className="grid grid-cols-3 gap-2">
              <Input label="Edad desde" type="number" min="0" {...campo('edad_min')} />
              <Input label="Edad hasta" type="number" min="0" {...campo('edad_max')} />
              <Input label="Cupos" type="number" min="0" {...campo('cupos')} />
            </div>
            <Input
              label="Precio en Bs (0 = Gratis)"
              type="number"
              min="0"
              step="0.5"
              {...campo('precio_bs')}
            />
            <div className="flex flex-col gap-2 rounded-xl bg-amber-50 p-3">
              <p className="text-sm font-semibold text-slate-800">👐 2.ª parte · La práctica</p>
              <p className="text-xs text-slate-600">
                La 1.ª parte (teoría) son las lecciones de la app. Para la práctica llena el lugar
                si es presencial, el link si es por clase virtual, o los dos. Vacío, las familias
                ven «pronto avisamos».
              </p>
              <Input
                label="Día y hora de la práctica"
                placeholder="Sábados 10:00"
                {...campo('dia_practica')}
              />
              <Input
                label="Lugar (presencial)"
                placeholder="U.E. Bolívar, El Alto · aula 3"
                {...campo('lugar')}
              />
              <Input
                label="Enlace del mapa (opcional)"
                placeholder="https://maps.app.goo.gl/…"
                {...campo('mapa_url')}
              />
              <Input
                label="Mínimo de inscritos para empezar la práctica"
                type="number"
                min="0"
                helper="0 = sin mínimo. Las familias ven «7 de 10 inscritos» y pueden invitar a otras."
                {...campo('minimo_inscritos')}
              />
              <Input
                label="Link de la clase virtual"
                placeholder="https://meet.google.com/abc-defg-hij"
                inputMode="url"
                helper="Meet, Zoom o el que uses. Las familias lo copian con un toque o entran directo."
                {...campo('clase_url')}
              />
            </div>
            <Input
              label="Qué llevar (opcional)"
              placeholder="Un vaso de yogur vacío"
              {...campo('llevar')}
            />
            <div className="grid grid-cols-2 gap-2">
              <Input label="Empieza" type="date" {...campo('fecha_inicio')} />
              <Input label="Termina" type="date" {...campo('fecha_fin')} />
            </div>
            <Input
              label="WhatsApp para inscribir"
              placeholder="71234567"
              inputMode="tel"
              helper="El botón «Inscribir por WhatsApp» abre este número con el mensaje ya escrito."
              {...campo('whatsapp')}
            />
            <Input label="Orden en la lista" type="number" {...campo('orden')} />
            <label className="flex items-center gap-2 text-sm text-slate-700">
              <input
                type="checkbox"
                checked={Boolean(taller.publicado)}
                onChange={(e) => setTaller({ ...taller, publicado: e.target.checked })}
              />
              Publicado (las familias lo ven)
            </label>
            <button
              type="button"
              disabled={guardando}
              onClick={guardarT}
              className="w-full rounded-xl bg-primary py-2.5 text-sm font-medium text-white disabled:opacity-60"
            >
              {guardando ? 'Guardando…' : 'Guardar taller'}
            </button>
          </div>
        )}
      </Modal>

      <Modal
        open={!!leccion}
        onClose={() => setLeccion(null)}
        title={leccion?.id ? 'Editar lección' : 'Nueva lección'}
      >
        {leccion && (
          <div className="space-y-3">
            <div className="grid grid-cols-[1fr_5rem] gap-2">
              <Input
                label="Título"
                placeholder="¿Qué necesita una semilla?"
                {...campoL('titulo')}
              />
              <Input label="Orden" type="number" {...campoL('orden')} />
            </div>
            <Input
              label="Video (opcional)"
              placeholder="https://www.youtube.com/watch?v=…"
              helper={
                leccion.video_url && !idYoutube(leccion.video_url)
                  ? 'No es de YouTube: se mostrará como enlace.'
                  : /·\s*Práctica\s*·/.test(leccion.titulo)
                    ? 'Es una práctica: después de la clase virtual pega aquí la grabación (YouTube «no listado») para quien faltó.'
                    : 'Un enlace de YouTube se ve dentro de la app.'
              }
              {...campoL('video_url')}
            />
            <label className="block text-sm font-medium text-slate-700">
              Explicación
              <textarea rows={5} className={`${AREA} mt-1.5`} {...campoL('texto')} />
            </label>
            <label className="block text-sm font-medium text-slate-700">
              Para hacer en casa (opcional)
              <textarea rows={2} className={`${AREA} mt-1.5`} {...campoL('actividad')} />
            </label>
            <button
              type="button"
              disabled={guardando}
              onClick={guardarL}
              className="w-full rounded-xl bg-primary py-2.5 text-sm font-medium text-white disabled:opacity-60"
            >
              {guardando ? 'Guardando…' : 'Guardar lección'}
            </button>
          </div>
        )}
      </Modal>
    </div>
  )
}

/**
 * Los talleres que Claude dejó escritos (lib/talleresCatalogo.js): el dueño
 * sólo elige cuáles publicar (11-12-2026). Cada uno es para toda la Primaria,
 * en tres niveles. Publicar copia el taller y sus lecciones a la base; después
 * se edita, oculta o borra como cualquier otro.
 */
function TalleresListos({ talleres, guardando, onPublicar }) {
  const [abierto, setAbierto] = useState(true)
  const [ver, setVer] = useState('')
  const faltan = TALLERES_CATALOGO.filter((c) => !yaPublicado(c, talleres)).length
  return (
    <Card className="space-y-2 p-3">
      <button
        type="button"
        onClick={() => setAbierto((x) => !x)}
        aria-expanded={abierto}
        className="flex w-full items-center justify-between gap-2 text-left"
      >
        <span>
          <span className="block text-sm font-semibold text-slate-800">
            ✨ Talleres listos para elegir
          </span>
          <span className="block text-xs text-slate-500">
            {TALLERES_CATALOGO.length} talleres · {faltan} sin publicar
          </span>
        </span>
        <span aria-hidden="true" className="text-primary">
          {abierto ? '▴' : '▾'}
        </span>
      </button>
      {abierto ? (
        <>
          <p className="text-xs text-slate-500">
            Toca «Publicar» en los que quieras: las familias los ven al momento, gratis. Cada taller
            es mixto: la teoría en la app (cada niño empieza en el nivel de su curso) y una práctica
            por nivel, presencial o por clase virtual. Después edita el taller abajo para poner día
            y hora, el lugar o el link de la clase.
          </p>
          {TALLERES_CATALOGO.map((c) => {
            const listo = yaPublicado(c, talleres)
            return (
              <div key={c.clave} className="rounded-xl bg-slate-50 p-2.5">
                <div className="flex items-start gap-2.5">
                  {arteDelTaller(c) ? (
                    <img
                      src={arteDelTaller(c).portada}
                      alt=""
                      className="h-16 w-28 shrink-0 rounded-lg object-cover"
                    />
                  ) : (
                    <span aria-hidden="true" className="text-2xl">
                      {c.emoji}
                    </span>
                  )}
                  <div className="min-w-0 flex-1">
                    <p className="text-sm font-semibold text-slate-800">{c.titulo}</p>
                    <p className="text-xs leading-snug text-slate-600">{c.descripcion}</p>
                    <button
                      type="button"
                      onClick={() => setVer((x) => (x === c.clave ? '' : c.clave))}
                      className="mt-1 text-xs font-medium text-primary hover:underline"
                    >
                      {ver === c.clave
                        ? 'Ocultar lecciones'
                        : c.niveles
                          ? 'Ver las lecciones por nivel'
                          : 'Ver las lecciones'}
                    </button>
                  </div>
                  {listo ? (
                    <Badge variant="green">publicado</Badge>
                  ) : (
                    <button
                      type="button"
                      disabled={guardando}
                      onClick={() => onPublicar(c)}
                      className="shrink-0 rounded-lg bg-primary px-3 py-1.5 text-xs font-medium text-white hover:bg-primary-dark disabled:opacity-50"
                    >
                      Publicar
                    </button>
                  )}
                </div>
                {ver === c.clave ? (
                  <div className="mt-2 space-y-2 border-t border-border pt-2 text-xs text-slate-700">
                    <p className="text-slate-500">🎒 {c.llevar}</p>
                    {c.lecciones?.length ? (
                      <ol className="ml-4 list-decimal space-y-1">
                        {c.lecciones.map((l) => (
                          <li key={l.titulo}>
                            <b>{l.titulo}</b> — {l.texto}
                            <span className="block text-slate-500">✏️ {l.actividad}</span>
                          </li>
                        ))}
                      </ol>
                    ) : null}
                    {c.practica ? (
                      <p className="ml-1 mt-1 rounded-lg bg-amber-50 p-1.5">
                        👐 <b>Práctica en vivo: {c.practica.titulo}</b> — {c.practica.texto}
                        <span className="block text-slate-500">🎒 {c.practica.actividad}</span>
                      </p>
                    ) : null}
                    {(c.niveles ?? []).map((ls, i) => (
                      <div key={NIVELES[i].n}>
                        <p className="font-bold text-slate-800">
                          {NIVELES[i].nombre} · {NIVELES[i].cursos}
                        </p>
                        <ol className="ml-4 list-decimal space-y-1">
                          {ls.map((l) => (
                            <li key={l.titulo}>
                              <b>{l.titulo}</b> — {l.texto}
                              <span className="block text-slate-500">✏️ {l.actividad}</span>
                            </li>
                          ))}
                        </ol>
                        {c.practicas?.[i] ? (
                          <p className="ml-1 mt-1 rounded-lg bg-amber-50 p-1.5">
                            👐 <b>Práctica en vivo: {c.practicas[i].titulo}</b> —{' '}
                            {c.practicas[i].texto}
                            <span className="block text-slate-500">
                              🎒 {c.practicas[i].actividad}
                            </span>
                          </p>
                        ) : null}
                      </div>
                    ))}
                    {c.ruta?.length ? (
                      <div>
                        <p className="font-bold text-slate-800">🧭 Ruta para seguir mejorando</p>
                        <ol className="ml-4 list-decimal space-y-1">
                          {c.ruta.map((e) => (
                            <li key={e.titulo}>
                              <b>
                                {e.icono} {e.titulo}
                              </b>{' '}
                              — {e.texto} <span className="text-slate-500">🏅 {e.insignia}</span>
                            </li>
                          ))}
                        </ol>
                        <p className="mt-1 text-slate-500">➡️ Siguiente taller: {c.siguiente}</p>
                      </div>
                    ) : null}
                  </div>
                ) : null}
              </div>
            )
          })}
        </>
      ) : null}
    </Card>
  )
}

/**
 * Los inscritos de un taller (dueño, 12-12-2026): cuántos van frente al mínimo,
 * quién es cada niño y el WhatsApp del papá. «Avisar a todos» deja el mensaje
 * escrito y un botón por familia: WhatsApp no deja mandar a varios de una vez.
 */
function Inscritos({ t, lista }) {
  const [abierto, setAbierto] = useState(false)
  const [avisar, setAvisar] = useState(false)
  const [texto, setTexto] = useState(() => avisoInscritos(t))
  const cupo = cupoDelTaller(t, lista.length)
  // Un mensaje por familia, aunque tenga dos hijos inscritos.
  const familias = [...new Map(lista.map((i) => [i.telefono || i.email || i.hijo_id, i])).values()]
  const hijosDe = (f) =>
    lista
      .filter((i) => (i.telefono || i.email || i.hijo_id) === (f.telefono || f.email || f.hijo_id))
      .map((i) => i.apodo)
  return (
    <div className="rounded-xl border border-border p-2.5 text-sm">
      <button
        type="button"
        onClick={() => setAbierto((x) => !x)}
        className="flex w-full items-center justify-between gap-2 text-left"
      >
        <span>
          <b>
            👧 {lista.length}
            {cupo.minimo ? ` de ${cupo.minimo}` : ''} inscritos
          </b>
          {cupo.listo ? (
            <span className="ml-1.5 text-xs font-semibold text-success">✅ listo para empezar</span>
          ) : cupo.minimo ? (
            <span className="ml-1.5 text-xs text-slate-500">faltan {cupo.faltan}</span>
          ) : null}
        </span>
        <span aria-hidden="true" className="text-primary">
          {abierto ? '▴' : '▾'}
        </span>
      </button>
      {abierto ? (
        <div className="mt-2 space-y-2">
          {lista.length ? (
            <table className="w-full text-xs">
              <thead>
                <tr className="text-left text-slate-500">
                  <th className="py-1">Niño</th>
                  <th>Curso</th>
                  <th>Papá o mamá</th>
                </tr>
              </thead>
              <tbody>
                {lista.map((i) => {
                  const wa = enlaceWhatsApp(
                    i.telefono,
                    `¡Hola! Te escribimos del taller «${t.titulo}».`,
                  )
                  return (
                    <tr key={i.hijo_id} className="border-t border-border">
                      <td className="py-1.5 font-semibold">{i.apodo}</td>
                      <td>
                        {i.grado}.° de {i.nivel}
                      </td>
                      <td>
                        {i.padre || i.email}
                        {wa ? (
                          <a
                            href={wa}
                            target="_blank"
                            rel="noreferrer"
                            className="ml-1.5 font-bold text-success"
                          >
                            WhatsApp
                          </a>
                        ) : (
                          <span className="ml-1.5 text-slate-400">sin celular</span>
                        )}
                      </td>
                    </tr>
                  )
                })}
              </tbody>
            </table>
          ) : (
            <p className="text-xs text-slate-500">Todavía nadie se inscribió.</p>
          )}
          {familias.length ? (
            <button
              type="button"
              onClick={() => setAvisar((x) => !x)}
              className="w-full rounded-lg bg-primary/10 py-2 text-xs font-bold text-primary"
            >
              📣 Avisar a todos
            </button>
          ) : null}
          {avisar ? (
            <div className="space-y-1.5 rounded-lg bg-slate-50 p-2">
              <textarea
                rows={5}
                value={texto}
                onChange={(e) => setTexto(e.target.value)}
                className={AREA}
              />
              <p className="text-[11px] text-slate-500">
                Toca cada familia: se abre WhatsApp con el mensaje listo para enviar.
              </p>
              <div className="flex flex-wrap gap-1.5">
                {familias.map((f) => {
                  const wa = enlaceWhatsApp(f.telefono, texto)
                  return wa ? (
                    <a
                      key={f.hijo_id}
                      href={wa}
                      target="_blank"
                      rel="noreferrer"
                      className="rounded-full bg-success px-2.5 py-1 text-xs font-bold text-white"
                    >
                      {f.padre || hijosDe(f).join(', ')}
                    </a>
                  ) : (
                    <span
                      key={f.hijo_id}
                      className="rounded-full bg-slate-200 px-2.5 py-1 text-xs text-slate-500"
                    >
                      {f.padre || f.email}: sin celular
                    </span>
                  )
                })}
              </div>
            </div>
          ) : null}
        </div>
      ) : null}
    </div>
  )
}

/** Lo que votan las familias en «¿Qué taller quieres?», el más pedido primero. */
function PedidosFamilias({ talleres, votos }) {
  const ideas = ideasParaVotar(talleres, votos.conteo)
  const total = ideas.reduce((n, i) => n + i.votos, 0)
  return (
    <Card className="space-y-2 p-3">
      <p className="text-sm font-semibold text-slate-800">🙋 Lo que piden las familias</p>
      {!total ? (
        <p className="text-xs text-slate-500">
          Todavía nadie votó. Las familias votan en Talleres → «¿Qué taller quieres?».
        </p>
      ) : (
        <ol className="space-y-1 text-sm">
          {ideas
            .filter((i) => i.votos)
            .map((i) => (
              <li key={i.idea} className="flex items-center gap-2">
                <span aria-hidden="true">{i.emoji}</span>
                <span className="min-w-0 flex-1 text-slate-700">{i.titulo}</span>
                <Badge>{i.votos === 1 ? '1 familia' : `${i.votos} familias`}</Badge>
              </li>
            ))}
        </ol>
      )}
    </Card>
  )
}

const ESTADOS_TALLERISTA = [
  ['nuevo', 'Nuevo'],
  ['contactado', 'Contactado'],
  ['aceptado', 'Aceptado'],
  ['descartado', 'Descartado'],
]

/** Maestros que se ofrecieron (desde su Perfil) para dar la práctica de un taller. */
function Talleristas({ lista }) {
  const { toast } = useToast()
  const [estados, setEstados] = useState(() =>
    Object.fromEntries(lista.map((x) => [x.id, x.estado])),
  )
  const cambiar = async (id, estado) => {
    const antes = estados[id]
    setEstados((e) => ({ ...e, [id]: estado }))
    try {
      await estadoPostulacion(id, estado)
    } catch (e) {
      setEstados((x) => ({ ...x, [id]: antes }))
      toast(e.message, 'error')
    }
  }
  const nuevos = lista.filter((x) => estados[x.id] === 'nuevo').length
  return (
    <Card className="space-y-2 p-3">
      <p className="text-sm font-semibold text-slate-800">
        🎨 Maestros que quieren dar talleres
        {nuevos ? ` · ${nuevos} ${nuevos === 1 ? 'nuevo' : 'nuevos'}` : ''}
      </p>
      <ul className="space-y-2">
        {lista.map((x) => (
          <li key={x.id} className="rounded-lg border border-border p-2.5 text-sm">
            <p className="font-medium text-slate-800">
              {x.users?.nombre_completo || x.users?.email || 'Maestro'}
            </p>
            <p className="text-slate-700">{x.talleres}</p>
            <p className="text-xs text-slate-500">
              {[x.modalidad === 'las dos' ? 'presencial o virtual' : x.modalidad, x.lugar]
                .filter(Boolean)
                .join(' · ')}
            </p>
            {x.experiencia ? <p className="mt-1 text-xs text-slate-600">{x.experiencia}</p> : null}
            <div className="mt-2 flex flex-wrap items-center gap-2">
              {enlaceWhatsApp(x.telefono, '') ? (
                <a
                  href={enlaceWhatsApp(
                    x.telefono,
                    `Hola, ${x.users?.nombre_completo || ''}. Vimos que quieres dar un taller para niños en pdcfaster (${x.talleres}). ¿Podemos coordinar?`,
                  )}
                  target="_blank"
                  rel="noreferrer"
                  className="rounded-lg bg-[#25a35a] px-3 py-1.5 text-xs font-bold text-white"
                >
                  💬 WhatsApp
                </a>
              ) : null}
              <select
                value={estados[x.id]}
                onChange={(e) => cambiar(x.id, e.target.value)}
                className="rounded-lg border border-border bg-card px-2 py-1.5 text-xs"
              >
                {ESTADOS_TALLERISTA.map(([v, txt]) => (
                  <option key={v} value={v}>
                    {txt}
                  </option>
                ))}
              </select>
            </div>
          </li>
        ))}
      </ul>
    </Card>
  )
}
