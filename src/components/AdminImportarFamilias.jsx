import { useMemo, useState } from 'react'
import { origenFamilias } from '../lib/sitio.js'
import Card from './ui/Card.jsx'
import Badge from './ui/Badge.jsx'
import Button from './ui/Button.jsx'
import Input from './ui/Input.jsx'
import { useToast } from './ui/Toast.jsx'
import { useCarga } from '../hooks/useCarga.js'
import {
  CLAVE_GRUPO_WHATSAPP,
  LUGAR_POR_DEFECTO,
  agruparFamilias,
  diaBolivia,
  enlaceGrupoValido,
  faltan,
  fechaHoraBolivia,
  mensajeGrupo,
  cursoTexto,
  enlaceWhatsApp,
  leerHoja,
  mensajeInvitacion,
  ordenarPorFecha,
  paraImportar,
  PAGADO_HASTA_TEXTO,
} from '../lib/importarFamilias.js'
import {
  borrarInvitacion,
  importarFamilias,
  invitacionesFamilia,
  marcarInvitacionEnviada,
  marcarGrupoInvitacion,
  marcarPagoInvitacion,
  accesoInvitacion,
  borrarAccesoInvitacion,
  subirRespaldoInvitacion,
} from '../lib/familiaQueries.js'
import { fetchConfigAdmin, guardarConfig, urlComprobante } from '../lib/adminQueries.js'

const DEPARTAMENTOS = [
  'Chuquisaca',
  'La Paz',
  'Cochabamba',
  'Oruro',
  'Potosí',
  'Tarija',
  'Santa Cruz',
  'Beni',
  'Pando',
]

const listaApodos = (inv) => (inv.hijos ?? []).map((h) => h.apodo).join(' y ')

const origen = () => origenFamilias()

/**
 * Importar familias vendidas fuera de la plataforma (dueño, 15-11-2026).
 *
 * 1. Pegar la hoja del formulario (curso, paralelo, estudiante, tutor, celular).
 * 2. Revisar: los hermanos (mismo celular) van juntos, los repetidos salen una
 *    vez y lo que tiene problemas se marca en rojo y no entra.
 * 3. Importar: una invitación ya pagada por celular, con su código.
 * 4. Mandar a cada papá su mensaje por WhatsApp y ver quién ya entró.
 */
export default function AdminImportarFamilias() {
  const { toast, confirmar } = useToast()
  const [texto, setTexto] = useState('')
  const [lugar, setLugar] = useState(LUGAR_POR_DEFECTO)
  const [importando, setImportando] = useState(false)
  const [version, setVersion] = useState(0)
  const [filtro, setFiltro] = useState('todas')
  // Orden por cuándo se agregó cada familia (dueño, 22-11-2026).
  const [recientesPrimero, setRecientesPrimero] = useState(true)

  const filas = useMemo(() => leerHoja(texto), [texto])
  const familias = useMemo(() => agruparFamilias(filas), [filas])
  const buenas = familias.filter((f) => !f.errores.length)
  const repetidas = filas.reduce((s, f) => s + f.repetidas, 0)

  const { data: invitaciones, error } = useCarga(`adm-invitaciones|${version}`, invitacionesFamilia)

  // Enlace del grupo de WhatsApp (22-11-2026): se guarda en app_config y va al
  // final de cada invitación para que la familia se una al grupo enseguida.
  const [versionGrupo, setVersionGrupo] = useState(0)
  const { data: config } = useCarga(`adm-config-grupo|${versionGrupo}`, fetchConfigAdmin)
  const grupoGuardado = config?.[CLAVE_GRUPO_WHATSAPP] ?? ''
  const [grupoTexto, setGrupoTexto] = useState(null)
  const grupoVisible = grupoTexto ?? grupoGuardado
  const [guardandoGrupo, setGuardandoGrupo] = useState(false)

  const guardarGrupo = async () => {
    const limpio = enlaceGrupoValido(grupoVisible)
    if (grupoVisible.trim() && !limpio) {
      toast('Pega el enlace del grupo, el que empieza con chat.whatsapp.com/', 'error')
      return
    }
    setGuardandoGrupo(true)
    try {
      await guardarConfig(CLAVE_GRUPO_WHATSAPP, limpio)
      setGrupoTexto(null)
      setVersionGrupo((v) => v + 1)
      toast(limpio ? 'Enlace del grupo guardado' : 'Enlace del grupo quitado')
    } catch (e) {
      toast(e.message, 'error')
    } finally {
      setGuardandoGrupo(false)
    }
  }
  const sinActivar = error?.sinActivar

  const importar = async () => {
    setImportando(true)
    try {
      const r = await importarFamilias(paraImportar(familias, lugar))
      const nuevas = r.filter((x) => x.estado === 'nueva').length
      const ya = r.length - nuevas
      toast(
        `${nuevas} ${nuevas === 1 ? 'familia nueva' : 'familias nuevas'}` +
          (ya ? ` · ${ya} ya estaban` : ''),
      )
      setTexto('')
      setVersion((v) => v + 1)
    } catch (e) {
      toast(e.message, 'error')
    } finally {
      setImportando(false)
    }
  }

  const enviar = async (inv) => {
    window.open(enlaceWhatsApp(inv.celular, mensajeInvitacion(inv, origen())), '_blank', 'noopener')
    if (inv.enviado) return
    try {
      await marcarInvitacionEnviada(inv.codigo)
      setVersion((v) => v + 1)
    } catch {
      /* el mensaje ya salió; la marca es sólo para la lista */
    }
  }

  // Grupo de WhatsApp (22-11-2026): mensaje aparte y marca a mano de quién
  // ya está, porque WhatsApp no avisa quién se unió.
  const grupoActivo = !invitaciones?.length || 'en_grupo' in invitaciones[0]
  const avisoGrupo = (e) =>
    toast(e.sinActivar ? 'Falta activar el registro del grupo en la base.' : e.message, 'error')
  const enviarGrupo = async (inv) => {
    const m = mensajeGrupo(inv, grupoGuardado)
    if (!m) {
      toast('Primero guarda el enlace del grupo de WhatsApp', 'error')
      return
    }
    window.open(enlaceWhatsApp(inv.celular, m), '_blank', 'noopener')
    if (inv.grupo_enviado) return
    try {
      await marcarGrupoInvitacion(inv.codigo, { enviado: true })
      setVersion((v) => v + 1)
    } catch (e) {
      avisoGrupo(e)
    }
  }
  const marcarEnGrupo = async (inv, esta) => {
    setGuardando(inv.codigo)
    try {
      await marcarGrupoInvitacion(inv.codigo, { enGrupo: inv.en_grupo === esta ? null : esta })
      setVersion((v) => v + 1)
    } catch (e) {
      avisoGrupo(e)
    } finally {
      setGuardando(null)
    }
  }

  // «Enviar a los que faltan»: WhatsApp no deja mandar a muchos de una vez
  // desde un enlace, así que cada toque abre el chat del siguiente que falta.
  // `hechos` evita repetir al mismo mientras la lista se recarga.
  const [hechos, setHechos] = useState(() => new Set())
  const siguiente = (que) =>
    faltan(invitaciones, que).filter((i) => !hechos.has(`${que}|${i.codigo}`))
  const enviarSiguiente = (que) => {
    const [inv] = siguiente(que)
    if (!inv) return
    setHechos((h) => new Set(h).add(`${que}|${inv.codigo}`))
    if (que === 'grupo') enviarGrupo(inv)
    else enviar(inv)
  }

  const borrar = async (inv) => {
    const ok = await confirmar({
      titulo: 'Borrar invitación',
      mensaje: `Se borra la invitación de ${inv.tutor || inv.celular}. Nadie la canjeó todavía.`,
      textoConfirmar: 'Borrar',
      peligro: true,
    })
    if (!ok) return
    try {
      await borrarInvitacion(inv.codigo)
      setVersion((v) => v + 1)
    } catch (e) {
      toast(/usada/.test(e.message) ? 'Esa invitación ya se usó.' : e.message, 'error')
    }
  }

  // Pago y respaldo (16-11-2026): el registro del dueño, no cierra el acceso.
  const [guardando, setGuardando] = useState(null)
  const marcarPago = async (inv, pagado) => {
    setGuardando(inv.codigo)
    try {
      await marcarPagoInvitacion(inv.codigo, inv.pagado === pagado ? null : pagado)
      setVersion((v) => v + 1)
    } catch (e) {
      toast(e.sinActivar ? 'Falta activar el registro de pagos en la base.' : e.message, 'error')
    } finally {
      setGuardando(null)
    }
  }
  const subirRespaldo = async (inv, file) => {
    if (!file) return
    setGuardando(inv.codigo)
    try {
      await subirRespaldoInvitacion(inv.codigo, file)
      toast('Respaldo guardado')
      setVersion((v) => v + 1)
    } catch (e) {
      toast(e.sinActivar ? 'Falta activar el registro de pagos en la base.' : e.message, 'error')
    } finally {
      setGuardando(null)
    }
  }
  // Familia que ya entró, por error o que ya no lo quiere (16-11-2026).
  const quitarODevolver = async (inv) => {
    const quitar = !inv.acceso_quitado
    if (quitar) {
      const ok = await confirmar({
        titulo: 'Quitar acceso',
        mensaje: `Los juegos de ${listaApodos(inv)} se cierran ya. Sus hijos y su avance se quedan en la cuenta de ${inv.email ?? inv.tutor}; puedes devolverle el acceso cuando quieras.`,
        textoConfirmar: 'Quitar acceso',
        peligro: true,
      })
      if (!ok) return
    }
    setGuardando(inv.codigo)
    try {
      await accesoInvitacion(inv.codigo, quitar)
      toast(quitar ? 'Acceso quitado' : `Acceso devuelto hasta el ${PAGADO_HASTA_TEXTO}`)
      setVersion((v) => v + 1)
    } catch (e) {
      toast(e.sinActivar ? 'Falta activar este control en la base.' : e.message, 'error')
    } finally {
      setGuardando(null)
    }
  }
  const borrarTodo = async (inv) => {
    const ok = await confirmar({
      titulo: 'Borrar todo',
      mensaje: `Se borran ${listaApodos(inv)} de la cuenta de ${inv.email ?? inv.tutor}, con TODO su avance (juegos, chispas, actividades), y esta invitación. No se puede deshacer. La cuenta del papá o la mamá queda.`,
      textoConfirmar: 'Borrar para siempre',
      peligro: true,
    })
    if (!ok) return
    setGuardando(inv.codigo)
    try {
      const n = await borrarAccesoInvitacion(inv.codigo)
      toast(`Borrado: ${n} ${n === 1 ? 'hijo' : 'hijos'}`)
      setVersion((v) => v + 1)
    } catch (e) {
      toast(e.sinActivar ? 'Falta activar este control en la base.' : e.message, 'error')
    } finally {
      setGuardando(null)
    }
  }

  const verRespaldo = async (path) => {
    try {
      window.open(await urlComprobante(path), '_blank', 'noopener')
    } catch (e) {
      toast(e.message, 'error')
    }
  }

  const lista = ordenarPorFecha(invitaciones, recientesPrimero).filter((i) =>
    filtro === 'sin_enviar'
      ? !i.enviado && !i.canjeado
      : filtro === 'sin_entrar'
        ? !i.canjeado
        : filtro === 'sin_pago'
          ? i.pagado !== true
          : filtro === 'sin_grupo'
            ? i.en_grupo !== true
            : true,
  )
  const cuenta = {
    total: invitaciones?.length ?? 0,
    entraron: invitaciones?.filter((i) => i.canjeado).length ?? 0,
    enGrupo: invitaciones?.filter((i) => i.en_grupo === true).length ?? 0,
    hijos: invitaciones?.reduce((s, i) => s + (i.hijos?.length ?? 0), 0) ?? 0,
    bs: invitaciones?.reduce((s, i) => s + Number(i.monto ?? 0), 0) ?? 0,
    cobrado:
      invitaciones
        ?.filter((i) => i.pagado === true)
        .reduce((s, i) => s + Number(i.monto ?? 0), 0) ?? 0,
  }

  return (
    <div className="space-y-4">
      <Card className="space-y-3 p-4">
        <div>
          <h2 className="text-lg font-bold text-slate-800">📥 Importar familias</h2>
          <p className="text-sm text-slate-500">
            Copia las filas de tu hoja de cálculo (con los títulos) y pégalas aquí. Cada celular
            recibe una invitación ya pagada hasta el {PAGADO_HASTA_TEXTO}: Bs 30 el primer hijo y Bs
            20 cada hermano.
          </p>
        </div>
        <textarea
          aria-label="Filas de la hoja"
          value={texto}
          onChange={(e) => setTexto(e.target.value)}
          rows={6}
          placeholder={
            'Curso del estudiante\tParalelo\tNombre completo del estudiante\tNombre del tutor\tCelular\n2do de primaria\tA\tLuciana Naomi Jiménez Huallpa\tReyna Huallpa\t62404438'
          }
          className="w-full rounded-xl border border-border bg-card px-3 py-2 font-mono text-xs text-slate-800 focus:outline-none focus:ring-2 focus:ring-primary/40"
        />
        <details className="text-sm">
          <summary className="cursor-pointer font-medium text-slate-600">
            Colegio si la hoja no lo trae: {lugar.unidad_educativa} · {lugar.municipio},{' '}
            {lugar.departamento}
          </summary>
          <div className="mt-2 grid gap-2 sm:grid-cols-3">
            <Input
              label="Unidad educativa"
              value={lugar.unidad_educativa}
              onChange={(e) => setLugar({ ...lugar, unidad_educativa: e.target.value })}
            />
            <Input
              label="Municipio"
              value={lugar.municipio}
              onChange={(e) => setLugar({ ...lugar, municipio: e.target.value })}
            />
            <label className="text-sm font-medium text-slate-700">
              Departamento
              <select
                value={lugar.departamento}
                onChange={(e) => setLugar({ ...lugar, departamento: e.target.value })}
                className="mt-1 w-full rounded-xl border border-border bg-card px-3 py-2.5 text-sm"
              >
                {DEPARTAMENTOS.map((d) => (
                  <option key={d}>{d}</option>
                ))}
              </select>
            </label>
          </div>
        </details>

        {familias.length ? (
          <div className="space-y-2">
            <p className="text-sm font-semibold text-slate-700">
              {buenas.length} {buenas.length === 1 ? 'familia lista' : 'familias listas'} ·{' '}
              {buenas.reduce((s, f) => s + f.hijos.length, 0)} estudiantes · Bs{' '}
              {buenas.reduce((s, f) => s + f.monto, 0)}
              {repetidas ? ` · ${repetidas} fila(s) repetida(s) se cuentan una vez` : ''}
            </p>
            <ul className="divide-y divide-border rounded-xl border border-border">
              {familias.map((f) => (
                <li
                  key={f.celular + f.hijos[0].linea}
                  className={`p-2.5 text-sm ${f.errores.length ? 'bg-danger/5' : ''}`}
                >
                  <div className="flex flex-wrap items-center justify-between gap-2">
                    <span className="font-semibold text-slate-800">{f.tutor || 'Sin nombre'}</span>
                    <span className="text-slate-500">
                      📱 {f.celular || '—'} · Bs {f.monto}
                    </span>
                  </div>
                  <p className="text-slate-600">
                    {f.hijos.map((h) => `${h.estudiante} (${cursoTexto(h)})`).join(' · ')}
                  </p>
                  {f.errores.map((e) => (
                    <p key={e} className="font-medium text-danger">
                      ⚠ {e} — corrígelo en la hoja y vuelve a pegar
                    </p>
                  ))}
                </li>
              ))}
            </ul>
            <Button
              className="w-full"
              size="lg"
              loading={importando}
              disabled={!buenas.length || sinActivar}
              onClick={importar}
            >
              Importar {buenas.length} {buenas.length === 1 ? 'familia' : 'familias'}
            </Button>
            <p className="text-xs text-slate-500">
              Puedes pegar la hoja completa otra vez cuando lleguen respuestas nuevas: quien ya
              estaba no se repite.
            </p>
          </div>
        ) : null}
      </Card>

      <Card className="space-y-3 p-4">
        <div className="flex flex-wrap items-center justify-between gap-2">
          <h2 className="text-lg font-bold text-slate-800">Invitaciones</h2>
          <div className="flex gap-1 text-sm">
            {[
              ['todas', 'Todas'],
              ['sin_enviar', 'Sin enviar'],
              ['sin_entrar', 'Todavía no entran'],
              ['sin_pago', 'Sin pago'],
              ['sin_grupo', 'No están en el grupo'],
            ].map(([id, t]) => (
              <button
                key={id}
                type="button"
                onClick={() => setFiltro(id)}
                className={`rounded-lg px-2.5 py-1 ${filtro === id ? 'bg-primary/10 font-semibold text-primary' : 'text-slate-500'}`}
              >
                {t}
              </button>
            ))}
          </div>
        </div>
        <div className="space-y-2 rounded-xl border border-border bg-success/5 p-3">
          <p className="text-sm font-semibold text-slate-700">
            👥 Grupo de WhatsApp de las familias
          </p>
          <div className="flex flex-col gap-2 sm:flex-row sm:items-end">
            <div className="flex-1">
              <Input
                aria-label="Enlace del grupo de WhatsApp"
                placeholder="https://chat.whatsapp.com/..."
                value={grupoVisible}
                onChange={(e) => setGrupoTexto(e.target.value)}
              />
            </div>
            <Button
              loading={guardandoGrupo}
              disabled={grupoTexto === null || grupoTexto === grupoGuardado}
              onClick={guardarGrupo}
            >
              Guardar enlace
            </Button>
          </div>
          <p className="text-xs text-slate-500">
            {grupoGuardado
              ? '✓ Guardado. Usa «👥 Invitar al grupo» en cada familia o el botón para todas las que faltan.'
              : 'Pega aquí el enlace del grupo para poder mandarlo a las familias.'}
          </p>
        </div>
        {sinActivar ? (
          <p className="rounded-xl bg-accent/20 p-3 text-sm text-amber-800">
            Falta activar las invitaciones en la base de datos.
          </p>
        ) : error ? (
          <p className="text-sm text-danger">{error.message}</p>
        ) : (
          <p className="text-sm text-slate-500">
            {cuenta.total} familias · {cuenta.hijos} estudiantes · Bs {cuenta.bs} ·{' '}
            <strong className="text-success">{cuenta.entraron} ya entraron</strong> · cobrado Bs{' '}
            {cuenta.cobrado} de Bs {cuenta.bs}
            {grupoActivo ? (
              <>
                {' · '}
                <strong className="text-primary">{cuenta.enGrupo} en el grupo</strong>
              </>
            ) : null}
          </p>
        )}
        {invitaciones?.length ? (
          <div className="flex flex-wrap gap-2">
            {[
              ['invitacion', '📨 Enviar invitación a los que faltan', true],
              [
                'grupo',
                '👥 Invitar al grupo a los que faltan',
                Boolean(grupoGuardado) && grupoActivo,
              ],
            ].map(([que, texto, puede]) => {
              const quedan = siguiente(que)
              const total = faltan(invitaciones, que).length
              return (
                <Button
                  key={que}
                  size="sm"
                  variant="secondary"
                  disabled={!puede || !quedan.length}
                  onClick={() => enviarSiguiente(que)}
                >
                  {quedan.length
                    ? `${texto} (${quedan.length}) · sigue ${quedan[0].tutor || quedan[0].celular}`
                    : total
                      ? `${texto}: ya abriste a todos`
                      : `${texto}: no falta nadie`}
                </Button>
              )
            })}
          </div>
        ) : null}
        {lista.length ? (
          <div className="flex flex-wrap items-center gap-1 text-sm">
            <span className="text-xs font-medium text-slate-500">🕒 Orden por fecha:</span>
            {[
              [true, 'Más recientes primero'],
              [false, 'Más antiguas primero'],
            ].map(([v, t]) => (
              <button
                key={t}
                type="button"
                onClick={() => setRecientesPrimero(v)}
                className={`rounded-lg px-2.5 py-1 ${recientesPrimero === v ? 'bg-primary/10 font-semibold text-primary' : 'text-slate-500'}`}
              >
                {t}
              </button>
            ))}
          </div>
        ) : null}
        <ul className="divide-y divide-border">
          {lista.map((inv, n) => (
            <li key={inv.codigo} className="flex flex-col gap-2 py-3 text-sm">
              {n === 0 || diaBolivia(inv.creado) !== diaBolivia(lista[n - 1].creado) ? (
                <p className="-mt-1 rounded-lg bg-slate-100 px-2.5 py-1 text-xs font-semibold text-slate-600">
                  📅 {diaBolivia(inv.creado)}
                </p>
              ) : null}
              <div className="min-w-0 flex-1">
                <p className="font-semibold text-slate-800">
                  {inv.tutor || inv.celular}{' '}
                  {inv.canjeado ? (
                    inv.acceso_quitado ? (
                      <Badge variant="gray">Acceso quitado</Badge>
                    ) : (
                      <Badge variant="green">✓ Entró</Badge>
                    )
                  ) : inv.enviado ? (
                    <Badge variant="blue">Enviado</Badge>
                  ) : (
                    <Badge variant="amber">Sin enviar</Badge>
                  )}
                </p>
                <p className="text-slate-600">
                  {(inv.hijos ?? []).map((h) => `${h.apodo} (${cursoTexto(h)})`).join(' · ')}
                </p>
                <p className="text-xs text-slate-400">
                  🕒 Agregada {fechaHoraBolivia(inv.creado)} · 📱 {inv.celular} · código{' '}
                  {inv.codigo.slice(0, 4)}-{inv.codigo.slice(4)} · Bs {Number(inv.monto)}
                  {inv.canjeado ? ` · cuenta ${inv.email ?? inv.padre ?? ''}` : ''}
                </p>
                <div className="mt-1.5 flex flex-wrap items-center gap-1.5">
                  <span className="text-xs font-medium text-slate-500">¿Te pagó?</span>
                  <button
                    type="button"
                    disabled={guardando === inv.codigo}
                    onClick={() => marcarPago(inv, true)}
                    className={`rounded-lg border px-2.5 py-1 text-xs font-semibold ${
                      inv.pagado === true
                        ? 'border-success bg-success text-white'
                        : 'border-border text-slate-600'
                    }`}
                  >
                    ✓ Pagó
                  </button>
                  <button
                    type="button"
                    disabled={guardando === inv.codigo}
                    onClick={() => marcarPago(inv, false)}
                    className={`rounded-lg border px-2.5 py-1 text-xs font-semibold ${
                      inv.pagado === false
                        ? 'border-danger bg-danger text-white'
                        : 'border-border text-slate-600'
                    }`}
                  >
                    ✗ No pagó
                  </button>
                  <label
                    className={`cursor-pointer rounded-lg border border-border px-2.5 py-1 text-xs font-semibold text-primary ${
                      guardando === inv.codigo ? 'opacity-50' : ''
                    }`}
                  >
                    📎 {inv.respaldo_path ? 'Cambiar respaldo' : 'Subir respaldo'}
                    <input
                      type="file"
                      accept="image/*,application/pdf"
                      className="hidden"
                      disabled={guardando === inv.codigo}
                      onChange={(e) => {
                        subirRespaldo(inv, e.target.files?.[0])
                        e.target.value = ''
                      }}
                    />
                  </label>
                  {inv.respaldo_path ? (
                    <button
                      type="button"
                      onClick={() => verRespaldo(inv.respaldo_path)}
                      className="text-xs font-semibold text-primary hover:underline"
                    >
                      Ver respaldo
                    </button>
                  ) : null}
                </div>
                {grupoActivo ? (
                  <div className="mt-1.5 flex flex-wrap items-center gap-1.5">
                    <span className="text-xs font-medium text-slate-500">Grupo de WhatsApp:</span>
                    <button
                      type="button"
                      disabled={!grupoGuardado}
                      onClick={() => enviarGrupo(inv)}
                      className="rounded-lg border border-success/40 bg-success/10 px-2.5 py-1 text-xs font-semibold text-success disabled:opacity-50"
                    >
                      👥 {inv.grupo_enviado ? 'Reenviar enlace' : 'Invitar al grupo'}
                    </button>
                    {inv.grupo_enviado ? <Badge variant="blue">Enlace enviado</Badge> : null}
                    <span className="text-xs font-medium text-slate-500">¿Ya está?</span>
                    <button
                      type="button"
                      disabled={guardando === inv.codigo}
                      onClick={() => marcarEnGrupo(inv, true)}
                      className={`rounded-lg border px-2.5 py-1 text-xs font-semibold ${
                        inv.en_grupo === true
                          ? 'border-success bg-success text-white'
                          : 'border-border text-slate-600'
                      }`}
                    >
                      ✓ Está
                    </button>
                    <button
                      type="button"
                      disabled={guardando === inv.codigo}
                      onClick={() => marcarEnGrupo(inv, false)}
                      className={`rounded-lg border px-2.5 py-1 text-xs font-semibold ${
                        inv.en_grupo === false
                          ? 'border-danger bg-danger text-white'
                          : 'border-border text-slate-600'
                      }`}
                    >
                      ✗ No está
                    </button>
                  </div>
                ) : null}
              </div>
              {!inv.canjeado ? (
                <div className="flex flex-wrap gap-1.5">
                  <Button size="sm" onClick={() => enviar(inv)}>
                    {inv.enviado ? 'Reenviar' : 'Enviar por WhatsApp'}
                  </Button>
                  <Button size="sm" variant="ghost" onClick={() => borrar(inv)} aria-label="Borrar">
                    🗑
                  </Button>
                </div>
              ) : (
                <div className="flex flex-wrap gap-1.5">
                  <Button
                    size="sm"
                    variant="secondary"
                    disabled={guardando === inv.codigo}
                    onClick={() => quitarODevolver(inv)}
                  >
                    {inv.acceso_quitado ? 'Devolver acceso' : 'Quitar acceso'}
                  </Button>
                  <Button
                    size="sm"
                    variant="ghost"
                    className="text-danger hover:bg-danger/10"
                    disabled={guardando === inv.codigo}
                    onClick={() => borrarTodo(inv)}
                  >
                    Borrar todo
                  </Button>
                </div>
              )}
            </li>
          ))}
        </ul>
      </Card>
    </div>
  )
}
