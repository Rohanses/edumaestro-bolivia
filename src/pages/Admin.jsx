import { useEffect, useId, useState } from 'react'
import Card from '../components/ui/Card.jsx'
import { Link } from 'react-router-dom'
import Badge from '../components/ui/Badge.jsx'
import Button from '../components/ui/Button.jsx'
import Input from '../components/ui/Input.jsx'
import Select from '../components/ui/Select.jsx'
import Modal from '../components/ui/Modal.jsx'
import { useToast } from '../components/ui/Toast.jsx'
import { CREDITOS_POR_PAQUETE, planVigente } from '../lib/planes.js'
import {
  esPaquetePromo,
  esHermanosDespues,
  esPromoFamilia,
  hijosDePromo,
  planDePromo,
  textoHijos,
  VENCE_TEXTO,
  VENCE_FAMILIA_TEXTO,
} from '../lib/promoIlimitado.js'
import { colegiosDeFamilias } from '../lib/familiaQueries.js'
import { TIPOS_NEE } from '../lib/adaptacionesVacias.js'
import {
  fetchMetricas,
  fetchEventosResumen,
  fetchSecuenciasReportadas,
  moderarSecuencia,
  ESTADOS_COMUNIDAD,
  fetchAdaptacionesAdmin,
  crearAdaptacion,
  actualizarAdaptacion,
  eliminarAdaptacion,
  PLANES_USUARIO,
  fetchUsuarios,
  fetchUsuariosPanel,
  fetchConteoSegmentos,
  fetchTablero,
  fetchFamiliasResumen,
  fetchVentas,
  fetchComprasYDescargas,
  actualizarPlanUsuario,
  sumarCreditosUsuario,
  venderPaquetes,
  fetchComprobantes,
  contarPagosPendientes,
  urlComprobante,
  aprobarComprobante,
  rechazarComprobante,
  anularComprobante,
  fetchMovimientosCreditos,
  revertirMovimiento,
  fetchConfigAdmin,
  guardarConfig,
  subirQR,
  fetchPaquetesAdmin,
  guardarPaquete,
} from '../lib/adminQueries.js'
import { planEfectivo, formatoFecha, precioPorCredito } from '../lib/planes.js'
import {
  ESTADOS_REPORTE,
  fetchHiloReporte,
  fetchSugerencias,
  responderComoAdmin,
} from '../lib/sugerenciasQueries.js'
import { resumenContexto } from '../lib/contextoReporte.js'
import { hrefWhatsAppSoporte } from '../lib/soporteWhatsApp.js'
import {
  avisoAprobado,
  mensajeAprobacion,
  totalDelComprobante,
} from '../lib/aprobacionComprobante.js'
import { useCarga } from '../hooks/useCarga.js'
import { useAuth } from '../hooks/useAuth.js'
import AdminBiblioteca from '../components/AdminBiblioteca.jsx'
import AdminTutoriales from '../components/AdminTutoriales.jsx'
import AdminTablero from '../components/AdminTablero.jsx'
import AdminVentas from '../components/AdminVentas.jsx'
import AdminCompras from '../components/AdminCompras.jsx'
import AdminPagosFamilia from '../components/AdminPagosFamilia.jsx'
import AdminImportarFamilias from '../components/AdminImportarFamilias.jsx'
import AdminTalleres from '../components/AdminTalleres.jsx'
import MiniaturaComprobante from '../components/MiniaturaComprobante.jsx'
import {
  EVENTOS_DESCARGA,
  contarDescargas,
  resumirCompras,
  unirCompras,
} from '../lib/comprasYDescargas.js'

const TABS = [
  { id: 'compras', label: '🧾 Compras y descargas' },
  { id: 'ventas', label: '💰 Ventas' },
  { id: 'metricas', label: '📊 Métricas' },
  { id: 'usuarios', label: '👥 Usuarios' },
  { id: 'pagos', label: '💳 Pagos' },
  { id: 'importar', label: '📥 Importar familias' },
  { id: 'talleres', label: '🎨 Talleres' },
  { id: 'sugerencias', label: '💬 Sugerencias' },
  { id: 'biblioteca', label: '📚 Biblioteca' },
  { id: 'tutoriales', label: '🎬 Tutoriales' },
  { id: 'moderacion', label: '🛡️ Moderación' },
  { id: 'adaptaciones', label: '♿ Adaptaciones' },
  { id: 'peru', label: '🇵🇪 Perú (prueba)' },
]

// Los segmentos del panel. El orden es el del trabajo diario: primero a quién
// hay que escribirle hoy, después el fondo del embudo, y al final el archivo.
const SEGMENTOS = [
  { clave: 'todos', etiqueta: 'Todos los maestros' },
  { clave: 'sin_creditos', etiqueta: '⚡ Sin créditos' },
  { clave: 'pocos_creditos', etiqueta: 'Le quedan 1-2' },
  { clave: 'sin_pdc', etiqueta: 'Nunca hizo un PDC' },
  { clave: 'sin_descargar', etiqueta: 'Guardó y no descargó' },
  { clave: 'compradores', etiqueta: '💳 Compradores' },
  { clave: 'activos', etiqueta: 'Activos (7 días)' },
  { clave: 'nuevos', etiqueta: 'Nuevos (7 días)' },
  { clave: 'dormidos', etiqueta: '💤 Dormidos' },
  // Las cuentas del Espacio familia van aparte: no son maestros y no compran
  // PDC, así que en los otros segmentos sólo harían ruido. Aparece cuando la
  // base ya las cuenta (migración del Espacio familia).
  { clave: 'familias', etiqueta: '👪 Familias', soloSiCuenta: true },
]

/** «hace 3 días», para leer la actividad de un vistazo. */
function haceCuanto(iso) {
  if (!iso) return null
  const dias = Math.floor((Date.now() - new Date(iso).getTime()) / 86400000)
  if (dias <= 0) return 'hoy'
  if (dias === 1) return 'ayer'
  if (dias < 30) return `hace ${dias} días`
  const meses = Math.floor(dias / 30)
  return `hace ${meses} ${meses === 1 ? 'mes' : 'meses'}`
}

const CATEGORIAS = ['acceso', 'metodologia', 'contenido', 'evaluacion']
const AMBITOS = ['significativa', 'general']
const NIVELES = ['Inicial', 'Primaria', 'Secundaria']

const TEXTAREA_CLS =
  'w-full rounded-xl border border-border bg-card px-3.5 py-2.5 text-sm text-slate-800 ' +
  'placeholder:text-slate-400 resize-y focus:outline-none focus:ring-2 focus:ring-primary/40 focus:border-primary'

export default function Admin() {
  const [tab, setTab] = useState('compras')
  // Comprobantes por revisar: se ven en la pestaña «💳 Pagos (N)» sin entrar.
  // Se vuelve a contar al cambiar de pestaña y después de aprobar o rechazar.
  const [vPagos, setVPagos] = useState(0)
  const { data: pendientes } = useCarga(`adm-pagos-pendientes:${tab}|${vPagos}`, () =>
    contarPagosPendientes(),
  )
  const recontarPagos = () => setVPagos((v) => v + 1)
  return (
    <div className="space-y-4">
      <div>
        <h1 className="text-xl font-bold text-slate-800">Panel de administración</h1>
        <p className="text-sm text-slate-500">
          Métricas, moderación de contenido y banco de adaptaciones.
        </p>
      </div>

      <div className="flex gap-1 overflow-x-auto rounded-xl bg-surface p-1">
        {TABS.map((t) => (
          <button
            key={t.id}
            type="button"
            onClick={() => setTab(t.id)}
            className={`flex-1 whitespace-nowrap rounded-lg px-2.5 py-2 text-sm font-medium transition-colors ${
              tab === t.id
                ? 'bg-card text-primary shadow-sm'
                : 'text-slate-500 hover:text-slate-700'
            }`}
          >
            {t.label}
            {t.id === 'pagos' && pendientes?.total > 0 && (
              <span className="ml-1 rounded-full bg-danger px-1.5 py-0.5 text-xs font-bold text-white">
                {pendientes.total}
              </span>
            )}
          </button>
        ))}
      </div>

      {tab === 'compras' && <ComprasYDescargas />}
      {tab === 'ventas' && <Ventas />}

      {tab === 'metricas' && <Metricas pendientes={pendientes} />}
      {tab === 'usuarios' && <Usuarios />}
      {tab === 'pagos' && <Pagos pendientes={pendientes} onRevisado={recontarPagos} />}
      {tab === 'importar' && <AdminImportarFamilias />}
      {tab === 'talleres' && <AdminTalleres />}
      {tab === 'sugerencias' && <Sugerencias />}
      {tab === 'biblioteca' && <AdminBiblioteca />}
      {tab === 'tutoriales' && <AdminTutoriales />}
      {tab === 'moderacion' && <Moderacion />}
      {tab === 'adaptaciones' && <BancoAdaptaciones />}
      {tab === 'peru' && <PeruPrueba />}
    </div>
  )
}

// ── Métricas ──────────────────────────────────────────────────────────
// Orden natural del embudo para leerlo de arriba hacia abajo.
const ORDEN_EMBUDO = [
  'landing_vista',
  'registro',
  'pdc_paso2',
  'pdc_guardado',
  'docx_descargado',
  'recarga_enviada',
]
const ETIQUETA_EVENTO = {
  landing_vista: 'Visitas a la landing',
  registro: 'Registros',
  pdc_paso2: 'Llegaron al editor (paso 2)',
  pdc_guardado: 'PDCs guardados',
  docx_descargado: 'Word descargados',
  recarga_enviada: 'Recargas enviadas',
}

// Cuántos días de descargas se miran: los eventos de uso guardan un mes.
const DIAS_DESCARGAS = 30

/** Compras de las dos vías y descargas por producto (ver AdminCompras.jsx). */
function ComprasYDescargas() {
  const { data, error } = useCarga('admin-compras-descargas', () =>
    fetchComprasYDescargas(EVENTOS_DESCARGA, DIAS_DESCARGAS),
  )
  if (error) {
    return (
      <Card className="p-4 text-sm text-danger">
        No se pudieron leer las compras: {error.message}
      </Card>
    )
  }
  if (!data) return <Card className="h-40 animate-pulse bg-slate-100" />

  const compras = unirCompras(data.comprobantes, data.directas, data.paquetes)
  const personas = new Map(data.personas.map((p) => [p.id, p]))
  const pdcsPorPersona = new Map()
  for (const { user_id } of data.pdcsRecientes)
    pdcsPorPersona.set(user_id, (pdcsPorPersona.get(user_id) ?? 0) + 1)
  return (
    <AdminCompras
      resumen={resumirCompras(compras)}
      compras={compras}
      descargas={contarDescargas(data.eventos)}
      personas={personas}
      pdcsPorPersona={pdcsPorPersona}
      dias={DIAS_DESCARGAS}
    />
  )
}

/**
 * Pestaña de ventas. Es la primera del panel a propósito: con 630 registrados y
 * 10 pagos, lo que hay que mirar cada mañana no es cuánta gente entró sino a
 * quién conviene escribirle hoy.
 */
function Ventas() {
  const [datos, setDatos] = useState(null)
  const [sinRpc, setSinRpc] = useState(false)

  useEffect(() => {
    // `null` significa que la migración todavía no está aplicada; el panel lo
    // dice en vez de fingir un tablero vacío.
    fetchVentas().then((d) => (d ? setDatos(d) : setSinRpc(true)))
  }, [])

  if (sinRpc) {
    return (
      <Card className="p-4 text-sm text-slate-500">
        El tablero de ventas necesita la migración <code>2026-09-01-tablero-de-ventas.sql</code>.
      </Card>
    )
  }
  return <AdminVentas datos={datos} />
}

function Metricas({ pendientes }) {
  const [data, setData] = useState(null)
  const [embudo, setEmbudo] = useState(null)
  const [tablero, setTablero] = useState(null)
  const [familias, setFamilias] = useState(null)
  const [error, setError] = useState('')

  useEffect(() => {
    fetchMetricas()
      .then(setData)
      .catch((e) => setError(e.message))
    fetchEventosResumen().then(setEmbudo)
    // Devuelve null mientras la migracion no este aplicada: el panel de
    // siempre sigue debajo y nadie se queda sin datos.
    fetchTablero().then(setTablero)
    fetchFamiliasResumen().then(setFamilias)
  }, [])

  if (error)
    return (
      <Card className="p-4 text-sm text-danger">No se pudieron cargar las métricas: {error}</Card>
    )
  if (!data) return <Card className="p-4 text-sm text-slate-500">Cargando métricas…</Card>

  const tarjetas = [
    { label: 'Usuarios', valor: data.users_total, sub: `+${data.users_nuevos_mes ?? 0} este mes` },
    { label: 'PDCs totales', valor: data.pdcs_total, sub: `${data.pdcs_mes_actual ?? 0} este mes` },
    {
      label: 'Secuencias',
      valor: data.secuencias_total,
      sub: `${data.secuencias_comunidad ?? 0} de comunidad`,
    },
    {
      label: 'Reportes pendientes',
      valor: data.secuencias_reportadas,
      sub: 'secuencias reportadas',
    },
    { label: 'Banco adaptaciones', valor: data.adaptaciones_total, sub: 'piezas precargadas' },
  ]

  return (
    <div className="space-y-4">
      {tablero && (
        <AdminTablero
          datos={tablero}
          pagosFamiliaPendientes={pendientes?.familias ?? 0}
          familias={familias}
        />
      )}

      <div className="grid grid-cols-2 sm:grid-cols-3 gap-3">
        {tarjetas.map((t) => (
          <Card key={t.label} className="p-4">
            <p className="text-xs font-medium text-slate-500">{t.label}</p>
            <p className="mt-1 text-2xl font-bold text-slate-800">{t.valor ?? 0}</p>
            <p className="text-xs text-slate-400">{t.sub}</p>
          </Card>
        ))}
      </div>

      <div className="grid grid-cols-1 sm:grid-cols-3 gap-3">
        <Desglose titulo="Usuarios por plan" datos={data.users_por_plan} />
        <Desglose titulo="Usuarios por rol" datos={data.users_por_rol} />
        <Desglose titulo="PDCs por nivel" datos={data.pdcs_por_nivel} />
      </div>

      <ColegiosFamilias />

      {embudo && (
        <Card className="p-4">
          <p className="text-xs font-semibold uppercase tracking-wide text-slate-500 mb-2">
            Embudo de uso
          </p>
          <div className="grid grid-cols-[1fr_auto_auto] gap-x-4 gap-y-1 text-sm">
            <span className="text-xs text-slate-400" />
            <span className="text-xs font-semibold text-slate-400">7 días</span>
            <span className="text-xs font-semibold text-slate-400">30 días</span>
            {ORDEN_EMBUDO.map((ev) => (
              <FilaEmbudo key={ev} evento={ev} embudo={embudo} />
            ))}
          </div>
        </Card>
      )}
    </div>
  )
}

/**
 * A qué colegios llegamos por las familias que agregan a sus hijos solas
 * (Espacio familia, migración 2026-10-17). Sin la migración no se muestra.
 */
function ColegiosFamilias() {
  const [filas, setFilas] = useState(null)
  useEffect(() => {
    colegiosDeFamilias()
      .then(setFilas)
      .catch(() => setFilas(null))
  }, [])
  if (!filas) return null
  const departamentos = new Set(filas.map((f) => f.departamento)).size
  const hijos = filas.reduce((n, f) => n + Number(f.hijos), 0)
  return (
    <Card className="p-4">
      <p className="mb-1 text-xs font-semibold uppercase tracking-wide text-slate-500">
        Colegios de las familias
      </p>
      <p className="text-sm text-slate-700">
        <strong>{filas.length}</strong> unidades educativas en <strong>{departamentos}</strong>{' '}
        {departamentos === 1 ? 'departamento' : 'departamentos'} · {hijos}{' '}
        {hijos === 1 ? 'estudiante' : 'estudiantes'}
      </p>
      {filas.length ? (
        <div className="mt-3 max-h-72 overflow-y-auto">
          <table className="w-full text-sm">
            <thead>
              <tr className="text-left text-xs text-slate-400">
                <th className="py-1 font-semibold">Unidad educativa</th>
                <th className="py-1 font-semibold">Departamento</th>
                <th className="py-1 text-right font-semibold">Estudiantes</th>
              </tr>
            </thead>
            <tbody className="divide-y divide-border">
              {filas.map((f) => (
                <tr key={`${f.departamento}|${f.unidad_educativa}`}>
                  <td className="py-1.5 text-slate-800">{f.unidad_educativa}</td>
                  <td className="py-1.5 text-slate-500">{f.departamento}</td>
                  <td className="py-1.5 text-right tabular-nums text-slate-800">{f.hijos}</td>
                </tr>
              ))}
            </tbody>
          </table>
        </div>
      ) : (
        <p className="mt-2 text-xs text-slate-500">Todavía ninguna familia agregó a su hijo.</p>
      )}
    </Card>
  )
}

function FilaEmbudo({ evento, embudo }) {
  return (
    <>
      <span className="text-slate-600">{ETIQUETA_EVENTO[evento] ?? evento}</span>
      <span className="text-right font-semibold text-slate-800">
        {embudo.ultimos_7d?.[evento] ?? 0}
      </span>
      <span className="text-right font-semibold text-slate-800">
        {embudo.ultimos_30d?.[evento] ?? 0}
      </span>
    </>
  )
}

function Desglose({ titulo, datos }) {
  const entradas = Object.entries(datos ?? {})
  return (
    <Card className="p-4">
      <p className="text-xs font-semibold uppercase tracking-wide text-slate-500 mb-2">{titulo}</p>
      {entradas.length === 0 ? (
        <p className="text-sm text-slate-400 italic">Sin datos</p>
      ) : (
        <ul className="space-y-1">
          {entradas.map(([k, v]) => (
            <li key={k} className="flex justify-between text-sm">
              <span className="text-slate-600 capitalize">{k}</span>
              <span className="font-semibold text-slate-800">{v}</span>
            </li>
          ))}
        </ul>
      )}
    </Card>
  )
}

// ── Gestión de usuarios ───────────────────────────────────────────────
const PLAN_BADGE = { free: 'gray', pro: 'amber', institucional: 'blue' }

/** Lo que va a acreditar la venta directa, según el paquete elegido. */
function creditosVenta(editando, paquetes) {
  const p = paquetes.find((x) => x.clave === editando?.paqueteClave)
  if (p) return p.creditos * Math.max(1, Number(editando.paquetes) || 1)
  return Math.max(1, Number(editando?.paquetes) || 1) * CREDITOS_POR_PAQUETE
}

/**
 * Cuántos créditos vale un comprobante. Los anteriores al catálogo no guardaban
 * el dato: valían 20 por unidad, igual que sigue calculando la base para un
 * comprobante sin paquete.
 */
function creditosDeComprobante(c) {
  return c?.creditos ?? Math.max(1, Number(c?.meses ?? 1)) * CREDITOS_POR_PAQUETE
}

function fechaMasMeses(meses) {
  const d = new Date()
  d.setMonth(d.getMonth() + Number(meses || 0))
  return d.toISOString().slice(0, 10)
}

// Los errores de las RPC de créditos llegan como códigos (así se pueden
// distinguir sin depender del idioma del mensaje de Postgres). Aquí se
// traducen a algo que el admin entienda.
const MENSAJES_CREDITOS = {
  movimiento_ya_revertido: 'Ese movimiento ya se había deshecho.',
  no_se_revierte_un_reverso: 'No se puede deshacer un «deshacer». Haz un ajuste manual.',
  movimiento_sin_efecto: 'Ese movimiento no cambió el saldo, no hay nada que deshacer.',
  comprobante_ya_anulado: 'Esa solicitud ya estaba anulada.',
  comprobante_no_encontrado: 'No se encontró la solicitud.',
  usuario_no_encontrado: 'No se encontró al usuario.',
  cantidad_invalida: 'La cantidad debe ser distinta de 0 y como mucho 1000.',
  paquetes_invalidos: 'Los paquetes van de 1 a 50.',
}

// Cómo se rotula cada tipo de asiento en la bitácora.
const ETIQUETA_MOV = {
  recarga_manual: 'Recarga manual',
  aprobacion_comprobante: 'Comprobante aprobado',
  anulacion_comprobante: 'Aprobación anulada',
  reverso: 'Movimiento deshecho',
  ajuste: 'Ajuste / reembolso',
  venta_directa: 'Venta directa',
  consumo_pdc: 'PDC descargado',
  consumo_cuaderno: 'Cuaderno pedagógico',
  consumo_pase: 'Pase familia',
  apertura: 'Saldo de apertura',
}

function Usuarios() {
  const { toast, confirmar } = useToast()
  const { user, refreshProfile } = useAuth()
  const [filtro, setFiltro] = useState('')
  // El catálogo de paquetes, para vender exactamente lo mismo que compra el
  // maestro por su cuenta. Si la migración aún no está, queda en [] y el modal
  // vuelve a los paquetes de 20 de siempre.
  const [paquetes, setPaquetes] = useState([])
  const [editando, setEditando] = useState(null) // {usuario, plan, meses}
  const [guardando, setGuardando] = useState(false)

  // `consulta` es lo que realmente se pide (el filtro se aplica al enviar el
  // formulario); `v` fuerza la recarga tras una mutación.
  const [consulta, setConsulta] = useState({ f: '', v: 0, seg: 'todos' })
  const [conteos, setConteos] = useState({})
  // La lista viene de la RPC con la actividad de cada uno; si esa RPC todavía
  // no existe (frontend desplegado antes que la migración) se cae a la lista
  // plana de siempre, que es la que había hasta hoy.
  const { data: filas, error } = useCarga(
    `adm-usuarios:${consulta.seg}|${consulta.f}|${consulta.v}`,
    async () => (await fetchUsuariosPanel(consulta.seg, consulta.f)) ?? fetchUsuarios(consulta.f),
  )
  const recargar = () => setConsulta((c) => ({ ...c, v: c.v + 1 }))

  useEffect(() => {
    fetchPaquetesAdmin()
      // La promo ilimitada no da créditos: no sirve para una venta directa.
      .then((ps) => setPaquetes(ps.filter((p) => p.activo && !esPaquetePromo(p))))
      .catch(() => setPaquetes([]))
  }, [])

  useEffect(() => {
    fetchConteoSegmentos().then(setConteos)
  }, [consulta.v])

  const buscar = (e) => {
    e.preventDefault()
    setConsulta((c) => ({ ...c, f: filtro, v: c.v + 1 }))
  }

  const elegirSegmento = (seg) => setConsulta((c) => ({ ...c, seg, v: c.v + 1 }))

  const abrir = (u) =>
    setEditando({
      usuario: u,
      plan: u.plan,
      meses: u.plan === 'free' ? 1 : 1,
      cantCreditos: 20,
      motivo: '',
      paquetes: 1, // lo habitual: un paquete cobrado por WhatsApp o en mano
      paqueteClave: (paquetes.find((p) => p.destacado) ?? paquetes[0])?.clave ?? null,
      notaVenta: '',
      histVer: 0, // sube tras cada movimiento para refrescar la bitácora
    })

  // Carga manual de créditos (sin comprobante): RPC atómica solo-admin.
  // La cantidad puede ser negativa (reembolso, corrección). El saldo nunca
  // baja de 0, así que el descuento real puede ser menor que el pedido.
  const sumarCreditos = async () => {
    setGuardando(true)
    try {
      const saldo = await sumarCreditosUsuario(
        editando.usuario.id,
        editando.cantCreditos,
        editando.motivo,
      )
      toast(`Créditos actualizados · saldo: ⚡ ${saldo}`)
      // Si el admin se recargó a SÍ MISMO, refrescar su perfil para que el contador
      // de la cabecera (perfil cacheado en useAuth) muestre el saldo nuevo sin F5.
      if (editando.usuario.id === user?.id) refreshProfile()
      // No se cierra el modal: el admin suele encadenar (ajustar y comprobar
      // en la bitácora que quedó bien). Se refresca el saldo mostrado.
      setEditando((s) => ({
        ...s,
        usuario: { ...s.usuario, creditos: saldo },
        motivo: '',
        histVer: s.histVer + 1,
      }))
      recargar()
    } catch (e) {
      toast(e.message, 'error')
    } finally {
      setGuardando(false)
    }
  }

  // Venta cobrada fuera de la plataforma (WhatsApp, en mano). Acredita el
  // paquete completo y queda asentada como VENTA, no como cortesía: es lo que
  // permite saber después cuánto se vendió por cada vía.
  const venderDirecto = async () => {
    setGuardando(true)
    try {
      const saldo = await venderPaquetes(
        editando.usuario.id,
        editando.paquetes,
        editando.notaVenta,
        editando.paqueteClave,
      )
      toast(`⚡ ${creditosVenta(editando, paquetes)} créditos acreditados · saldo: ${saldo}`)
      if (editando.usuario.id === user?.id) refreshProfile()
      setEditando((s) => ({
        ...s,
        usuario: { ...s.usuario, creditos: saldo },
        notaVenta: '',
        histVer: s.histVer + 1,
      }))
      recargar()
    } catch (e) {
      toast(MENSAJES_CREDITOS[e.message] ?? e.message, 'error')
    } finally {
      setGuardando(false)
    }
  }

  // Deshacer un movimiento de la bitácora: aplica el inverso y lo marca.
  const deshacer = async (mov) => {
    const signo = mov.cantidad > 0 ? 'quitará' : 'devolverá'
    const ok = await confirmar({
      titulo: 'Deshacer movimiento',
      mensaje: `Se ${signo} ${Math.abs(mov.cantidad)} crédito(s) a ${
        editando.usuario.nombre_completo || editando.usuario.email
      }. El movimiento queda marcado como deshecho.`,
      textoConfirmar: 'Deshacer',
      peligro: true,
    })
    if (!ok) return
    setGuardando(true)
    try {
      const saldo = await revertirMovimiento(mov.id)
      toast(`Movimiento deshecho · saldo: ⚡ ${saldo}`)
      if (editando.usuario.id === user?.id) refreshProfile()
      setEditando((s) => ({
        ...s,
        usuario: { ...s.usuario, creditos: saldo },
        histVer: s.histVer + 1,
      }))
      recargar()
    } catch (e) {
      toast(MENSAJES_CREDITOS[e.message] ?? e.message, 'error')
    } finally {
      setGuardando(false)
    }
  }

  const guardar = async () => {
    setGuardando(true)
    try {
      const { usuario, plan, meses } = editando
      const plan_vence = plan === 'free' ? null : fechaMasMeses(meses)
      await actualizarPlanUsuario(usuario.id, { plan, plan_vence })
      toast(
        plan === 'free'
          ? 'Acceso ilimitado retirado · vuelve a gastar créditos'
          : `Acceso ilimitado por ${meses} mes(es) · NO consumirá créditos`,
      )
      setEditando(null)
      recargar()
    } catch (e) {
      // Error de la MUTACIÓN: va al toast (como sumarCreditos), no al error de
      // la lista — antes tapaba la tabla entera con la tarjeta de error.
      toast(e.message, 'error')
    } finally {
      setGuardando(false)
    }
  }

  if (error) return <Card className="p-4 text-sm text-danger">Error: {error.message}</Card>

  return (
    <div className="space-y-3">
      {/* Maestros y familias, separados (dueño, 17-12-2026: «sepáralo bien para
          los usuarios»): son dos productos, pdcfaster.com y CHISPAS. */}
      <div className="grid grid-cols-2 gap-2" role="tablist" aria-label="Tipo de usuario">
        {[
          { clave: 'todos', titulo: '👩‍🏫 Maestros', sub: 'pdcfaster.com', n: conteos.todos },
          { clave: 'familias', titulo: '👪 Familias', sub: 'CHISPAS', n: conteos.familias },
        ].map((g) => {
          const activo = (consulta.seg === 'familias') === (g.clave === 'familias')
          return (
            <button
              key={g.clave}
              type="button"
              role="tab"
              aria-selected={activo}
              onClick={() => elegirSegmento(g.clave)}
              className={`rounded-2xl border-2 px-3 py-2.5 text-left transition-colors ${
                activo ? 'border-primary bg-primary/10' : 'border-border hover:bg-card'
              }`}
            >
              <span className="block text-sm font-bold text-slate-800">
                {g.titulo}
                {g.n !== undefined && <span className="ml-1.5 opacity-60">{g.n}</span>}
              </span>
              <span className="block text-xs text-slate-500">{g.sub}</span>
            </button>
          )
        })}
      </div>
      {/* Segmentos de maestros: la lista plana no decía a quién había que escribir
          hoy. Cada chip es una lista de trabajo, y el número sale de la base. */}
      <div className={`flex flex-wrap gap-1.5 ${consulta.seg === 'familias' ? 'hidden' : ''}`}>
        {SEGMENTOS.filter((sg) => sg.clave !== 'familias').map((sg) => (
          <button
            key={sg.clave}
            type="button"
            onClick={() => elegirSegmento(sg.clave)}
            aria-pressed={consulta.seg === sg.clave}
            className={`rounded-full border px-3 py-1 text-xs font-medium transition-colors ${
              consulta.seg === sg.clave
                ? 'border-primary bg-primary text-white'
                : 'border-border text-slate-600 hover:bg-card'
            }`}
          >
            {sg.etiqueta}
            {conteos[sg.clave] !== undefined && (
              <span className="ml-1 opacity-70">{conteos[sg.clave]}</span>
            )}
          </button>
        ))}
      </div>

      <form onSubmit={buscar} className="flex gap-2">
        <Input
          name="filtro"
          value={filtro}
          onChange={(e) => setFiltro(e.target.value)}
          placeholder="Buscar por nombre o correo…"
          className="flex-1"
        />
        <button
          type="submit"
          className="rounded-xl bg-primary px-4 text-sm font-medium text-white hover:bg-primary-dark"
        >
          Buscar
        </button>
      </form>

      {!filas ? (
        <Card className="p-4 text-sm text-slate-500">Cargando usuarios…</Card>
      ) : filas.length === 0 ? (
        <Card className="p-6 text-center text-sm text-slate-500">Sin usuarios.</Card>
      ) : (
        <>
          <p className="text-xs text-slate-500">
            {filas.length} {consulta.seg === 'familias' ? 'cuentas de familia' : 'maestros'}
          </p>
          {filas.map((u) => {
            const ef = planEfectivo(u)
            const vencido = u.plan !== 'free' && ef === 'free'
            // `pdcs_total` sólo llega por la RPC nueva; con la lista plana de
            // respaldo la ficha se queda como estaba, sin inventar actividad.
            const conActividad = u.pdcs_total !== undefined
            return (
              <Card key={u.id} className="p-3 space-y-2">
                <div className="flex items-start justify-between gap-3">
                  <div className="min-w-0">
                    <p className="truncate text-sm font-semibold text-slate-800">
                      {u.nombre_completo || 'Sin nombre'}
                    </p>
                    <p className="truncate text-xs text-slate-500">{u.email}</p>
                    {u.unidad_educativa && (
                      <p className="truncate text-[11px] text-slate-400">{u.unidad_educativa}</p>
                    )}
                  </div>
                  <div className="flex shrink-0 flex-col items-end gap-1">
                    <span
                      className={`text-xs font-semibold ${
                        (u.creditos ?? 0) === 0
                          ? 'text-danger'
                          : (u.creditos ?? 0) <= 2
                            ? 'text-amber-600'
                            : 'text-slate-600'
                      }`}
                    >
                      ⚡ {u.creditos ?? 0}
                    </span>
                    <button
                      type="button"
                      onClick={() => abrir(u)}
                      className="text-xs font-medium text-primary hover:underline"
                    >
                      Créditos
                    </button>
                  </div>
                </div>

                {conActividad && (
                  <div className="flex flex-wrap items-center gap-x-3 gap-y-1 text-[11px] text-slate-500">
                    <span className={u.pdcs_total > 0 ? 'text-slate-600' : 'text-danger'}>
                      {u.pdcs_total} PDC
                    </span>
                    <span className={u.descargas > 0 ? 'text-slate-600' : 'text-amber-600'}>
                      {u.descargas} descarga{Number(u.descargas) === 1 ? '' : 's'}
                    </span>
                    {u.creditos_comprados > 0 && (
                      <span className="font-semibold text-success">
                        compró ⚡{u.creditos_comprados}
                      </span>
                    )}
                    <span>gastó ⚡{u.creditos_gastados ?? 0}</span>
                    <span>{haceCuanto(u.ultimo_pdc) ?? 'nunca creó un PDC'}</span>
                  </div>
                )}

                <div className="flex flex-wrap items-center gap-2">
                  <Badge variant={PLAN_BADGE[ef]}>{ef}</Badge>
                  {u.rol !== 'docente' && (
                    <span className="text-[10px] font-semibold uppercase text-primary">
                      {u.rol}
                    </span>
                  )}
                  {u.plan_vence && (
                    <span className={`text-[11px] ${vencido ? 'text-danger' : 'text-slate-400'}`}>
                      {vencido ? 'venció' : 'vence'} {formatoFecha(u.plan_vence)}
                    </span>
                  )}
                  <span className="text-[11px] text-slate-400">
                    alta {formatoFecha(u.created_at?.slice(0, 10))}
                  </span>
                  {u.telefono && (
                    <a
                      href={hrefWhatsAppSoporte({ telefono: u.telefono, mensaje: '' })}
                      target="_blank"
                      rel="noopener noreferrer"
                      className="text-[11px] font-medium text-[#25D366] hover:underline"
                    >
                      WhatsApp
                    </a>
                  )}
                </div>
              </Card>
            )
          })}
        </>
      )}

      <Modal
        open={!!editando}
        onClose={() => setEditando(null)}
        title={
          editando
            ? `Créditos de ${editando.usuario.nombre_completo || editando.usuario.email}`
            : ''
        }
      >
        {editando && (
          <div className="space-y-3">
            {/* Vender un paquete cobrado FUERA de la plataforma. Va primero
                porque es lo que el admin hace a diario; el acceso ilimitado
                queda abajo, que es lo excepcional. */}
            <div className="space-y-2 rounded-xl border border-border bg-surface p-3">
              <p className="text-sm font-semibold text-slate-800">
                Vender un paquete{' '}
                <span className="font-normal text-slate-500">(cobrado por WhatsApp o en mano)</span>
              </p>
              <div className="flex gap-2">
                {paquetes.length > 0
                  ? paquetes.map((p) => (
                      <button
                        key={p.clave}
                        type="button"
                        onClick={() =>
                          setEditando({ ...editando, paqueteClave: p.clave, paquetes: 1 })
                        }
                        className={`flex-1 rounded-lg border py-1.5 text-xs font-medium transition-colors ${
                          editando.paqueteClave === p.clave
                            ? 'border-primary bg-primary/10 text-primary'
                            : 'border-border text-slate-500 hover:bg-card'
                        }`}
                      >
                        {p.nombre} · ⚡{p.creditos}
                        <span className="block text-[10px] font-normal">Bs. {p.precio}</span>
                      </button>
                    ))
                  : [1, 2, 3].map((n) => (
                      <button
                        key={n}
                        type="button"
                        onClick={() => setEditando({ ...editando, paquetes: n })}
                        className={`flex-1 rounded-lg border py-1.5 text-xs font-medium transition-colors ${
                          Number(editando.paquetes) === n
                            ? 'border-primary bg-primary/10 text-primary'
                            : 'border-border text-slate-500 hover:bg-card'
                        }`}
                      >
                        {n} paquete{n === 1 ? '' : 's'} · ⚡{n * CREDITOS_POR_PAQUETE}
                      </button>
                    ))}
              </div>
              <Input
                label="De dónde vino el pago (queda en la bitácora)"
                name="notaVenta"
                value={editando.notaVenta}
                onChange={(e) => setEditando({ ...editando, notaVenta: e.target.value })}
                placeholder="Ej.: pago por WhatsApp, QR personal"
              />
              <button
                type="button"
                onClick={venderDirecto}
                disabled={guardando || !Number(editando.paquetes)}
                className="w-full rounded-xl bg-primary py-2.5 text-sm font-medium text-white hover:bg-primary-dark disabled:opacity-60"
              >
                {guardando ? '…' : `Acreditar ⚡${creditosVenta(editando, paquetes)} créditos`}
              </button>
            </div>

            {/* Acceso ilimitado: NO es una recarga y no consume créditos. Está
                separado y rotulado a propósito —antes era un simple «Plan» al
                lado de los créditos, y activarlo dejaba el saldo del maestro
                congelado sin que nadie se enterara—. */}
            <div className="space-y-3 rounded-xl border border-amber-300/60 bg-amber-50/60 p-3">
              <div>
                <p className="text-sm font-semibold text-slate-800">Acceso ilimitado de cortesía</p>
                <p className="text-xs text-slate-600">
                  Para convenios o casos institucionales. Mientras esté vigente,{' '}
                  <strong>no se le descuenta ningún crédito</strong>: su saldo queda congelado. Una
                  recarga normal NO necesita esto.
                </p>
              </div>
              {planVigente(editando.usuario) && (editando.usuario.creditos ?? 0) > 0 && (
                <p className="rounded-lg bg-amber-100 px-2.5 py-2 text-xs font-medium text-amber-900">
                  ⚠ Ahora mismo tiene acceso ilimitado, así que sus ⚡{editando.usuario.creditos}{' '}
                  créditos no se están usando. Pásalo a «free» para que empiece a gastarlos.
                </p>
              )}
              <Select
                label="Plan"
                name="plan"
                value={editando.plan}
                onChange={(e) => setEditando({ ...editando, plan: e.target.value })}
              >
                {PLANES_USUARIO.map((p) => (
                  <option key={p} value={p}>
                    {p}
                  </option>
                ))}
              </Select>
              {editando.plan !== 'free' && (
                <>
                  <Input
                    label="Meses de vigencia (desde hoy)"
                    name="meses"
                    type="number"
                    min={1}
                    max={12}
                    value={editando.meses}
                    onChange={(e) => setEditando({ ...editando, meses: e.target.value })}
                  />
                  <p className="text-xs text-slate-500">
                    Vencerá el <strong>{formatoFecha(fechaMasMeses(editando.meses))}</strong>.
                  </p>
                </>
              )}
              <div className="flex gap-2 pt-1">
                <button
                  type="button"
                  onClick={() => setEditando(null)}
                  className="flex-1 rounded-xl border border-border py-2.5 text-sm font-medium text-slate-600"
                >
                  Cancelar
                </button>
                <button
                  type="button"
                  onClick={guardar}
                  disabled={guardando}
                  className="flex-1 rounded-xl bg-primary py-2.5 text-sm font-medium text-white hover:bg-primary-dark disabled:opacity-60"
                >
                  {guardando ? 'Guardando…' : 'Guardar'}
                </button>
              </div>
            </div>

            {/* Carga manual de créditos, sin comprobante (regalos, promos,
                pagos recibidos por otra vía). Negativo = descontar, que es
                como se hace un reembolso. Todo queda asentado en la bitácora
                de abajo, y desde ahí se puede deshacer. */}
            <div className="space-y-2 border-t border-border pt-3">
              <p className="text-sm font-medium text-slate-700">
                Créditos · saldo actual:{' '}
                <span className="font-semibold text-amber-600">
                  ⚡ {editando.usuario.creditos ?? 0}
                </span>
              </p>
              <div className="flex gap-2">
                {[20, 5, -5, -20].map((n) => (
                  <button
                    key={n}
                    type="button"
                    onClick={() => setEditando({ ...editando, cantCreditos: n })}
                    className={`flex-1 rounded-lg border py-1.5 text-xs font-medium transition-colors ${
                      Number(editando.cantCreditos) === n
                        ? 'border-primary bg-primary/10 text-primary'
                        : 'border-border text-slate-500 hover:bg-surface'
                    }`}
                  >
                    {n > 0 ? `+${n}` : n}
                  </button>
                ))}
              </div>
              <div className="flex items-end gap-2">
                <Input
                  label="Cantidad (negativa = quitar)"
                  name="cantCreditos"
                  type="number"
                  min={-1000}
                  max={1000}
                  value={editando.cantCreditos}
                  onChange={(e) => setEditando({ ...editando, cantCreditos: e.target.value })}
                  className="flex-1"
                />
                <button
                  type="button"
                  onClick={sumarCreditos}
                  disabled={guardando || !Number(editando.cantCreditos)}
                  className={`rounded-xl px-4 py-2.5 text-sm font-medium text-white disabled:opacity-60 ${
                    Number(editando.cantCreditos) < 0
                      ? 'bg-danger hover:opacity-90'
                      : 'bg-primary hover:bg-primary-dark'
                  }`}
                >
                  {guardando ? '…' : Number(editando.cantCreditos) < 0 ? 'Quitar' : 'Sumar'}
                </button>
              </div>
              <Input
                label="Motivo (queda en la bitácora)"
                name="motivoCredito"
                value={editando.motivo}
                onChange={(e) => setEditando({ ...editando, motivo: e.target.value })}
                placeholder="Ej.: reembolso pedido por el docente"
              />
              <p className="text-xs text-slate-500">
                Un paquete = 20. El saldo nunca baja de 0: si quitas más de lo que tiene, se
                descuenta hasta 0 y la bitácora guarda lo realmente aplicado.
              </p>
            </div>

            <BitacoraCreditos
              usuario={editando.usuario}
              version={editando.histVer}
              onDeshacer={deshacer}
              ocupado={guardando}
            />
          </div>
        )}
      </Modal>
    </div>
  )
}

/** Historial de movimientos de créditos de un usuario, con botón de deshacer.
 *  Es lo que convierte «no puedo deshacer lo que hice» en algo posible: sin
 *  este registro el saldo era un entero sin historia. */
function BitacoraCreditos({ usuario, version, onDeshacer, ocupado }) {
  const { data: movs, error } = useCarga(`adm-credmov:${usuario.id}|${version}`, () =>
    fetchMovimientosCreditos({ userId: usuario.id, limite: 30 }),
  )

  return (
    <div className="space-y-2 border-t border-border pt-3">
      <p className="text-sm font-medium text-slate-700">Bitácora de créditos</p>

      {error ? (
        <p className="text-xs text-danger">No se pudo leer la bitácora: {error.message}</p>
      ) : !movs ? (
        <p className="text-xs text-slate-500">Cargando…</p>
      ) : movs.length === 0 ? (
        <p className="text-xs text-slate-500">
          Sin movimientos registrados. Los que hagas desde ahora quedarán aquí.
        </p>
      ) : (
        <ul className="max-h-56 space-y-1.5 overflow-y-auto">
          {movs.map((m) => {
            const deshecho = m.revertido_por != null
            const esReverso = m.tipo === 'reverso' || m.tipo === 'anulacion_comprobante'
            return (
              <li
                key={m.id}
                className={`flex items-start justify-between gap-2 rounded-lg border border-border p-2 ${
                  deshecho ? 'opacity-50' : ''
                }`}
              >
                <div className="min-w-0">
                  <p className="text-xs font-medium text-slate-700">
                    <span className={m.cantidad < 0 ? 'text-danger' : 'text-emerald-600'}>
                      {m.cantidad > 0 ? `+${m.cantidad}` : m.cantidad}
                    </span>{' '}
                    · {ETIQUETA_MOV[m.tipo] ?? m.tipo}
                    {deshecho && ' · deshecho'}
                  </p>
                  <p className="truncate text-[11px] text-slate-500">
                    {formatoFecha(m.created_at?.slice(0, 10))}
                    {m.saldo_resultante != null && ` · saldo ⚡ ${m.saldo_resultante}`}
                    {m.motivo && ` · ${m.motivo}`}
                  </p>
                </div>
                {!deshecho && !esReverso && (
                  <button
                    type="button"
                    disabled={ocupado}
                    onClick={() => onDeshacer(m)}
                    className="shrink-0 rounded-lg border border-border px-2 py-1 text-[11px] font-medium text-slate-600 hover:bg-surface disabled:opacity-60"
                  >
                    Deshacer
                  </button>
                )}
              </li>
            )
          })}
        </ul>
      )}
    </div>
  )
}

// ── Pagos: revisión de comprobantes + configuración del QR ─────────────
function Pagos({ pendientes, onRevisado }) {
  const [vista, setVista] = useState('comprobantes') // 'comprobantes' | 'familias' | 'config'
  const conCuenta = (texto, n) => (n > 0 ? `${texto} (${n})` : texto)
  return (
    <div className="space-y-3">
      <div className="flex gap-1 rounded-xl bg-surface p-1">
        {[
          { id: 'comprobantes', label: conCuenta('Comprobantes', pendientes?.maestros) },
          { id: 'familias', label: conCuenta('Familias', pendientes?.familias) },
          { id: 'config', label: 'QR e instrucciones' },
        ].map((v) => (
          <button
            key={v.id}
            type="button"
            onClick={() => setVista(v.id)}
            className={`flex-1 rounded-lg py-1.5 text-sm font-medium transition-colors ${
              vista === v.id ? 'bg-card text-primary shadow-sm' : 'text-slate-500'
            }`}
          >
            {v.label}
          </button>
        ))}
      </div>
      {vista === 'comprobantes' ? (
        <Comprobantes onRevisado={onRevisado} />
      ) : vista === 'familias' ? (
        <AdminPagosFamilia onRevisado={onRevisado} />
      ) : (
        <ConfigPago />
      )}
    </div>
  )
}

function Comprobantes({ onRevisado = () => {} }) {
  const { toast, confirmar } = useToast()
  const [estado, setEstado] = useState('pendiente')
  const [verImg, setVerImg] = useState(null) // url firmada
  const [procesando, setProcesando] = useState(null) // id en curso

  // La clave incluye el estado (cambiarlo recarga solo) y `v` para refrescar
  // tras aprobar/rechazar.
  const [version, setVersion] = useState(0)
  const { data: filas, error } = useCarga(`adm-comprobantes:${estado}|${version}`, () =>
    fetchComprobantes(estado),
  )
  const recargar = () => {
    setVersion((v) => v + 1)
    onRevisado()
  }
  // El paquete que el maestro PAGÓ, por comprobante, cuando no es el que eligió.
  const [pagado, setPagado] = useState({})
  const { data: paquetes } = useCarga('adm-paquetes-comprobantes', fetchPaquetesAdmin)
  const paqueteDe = (clave) => (paquetes ?? []).find((p) => p.clave === clave) ?? null
  const claveFinal = (c) => pagado[c.id] ?? c.paquete_clave
  const totalFinal = (c) => totalDelComprobante(c, paqueteDe(claveFinal(c)), CREDITOS_POR_PAQUETE)
  const montoFinal = (c) => {
    const p = paqueteDe(claveFinal(c))
    return p ? p.precio * Math.max(1, Number(c.meses ?? 1)) : c.monto
  }

  const abrirImagen = async (path) => {
    try {
      setVerImg(await urlComprobante(path))
    } catch (e) {
      toast(e.message, 'error')
    }
  }

  const aprobar = async (c) => {
    const cambiado = claveFinal(c) !== c.paquete_clave ? paqueteDe(claveFinal(c)) : null
    const total = totalFinal(c)
    if (esPaquetePromo({ clave: claveFinal(c) })) return aprobarPromo(c, cambiado)
    const ok = await confirmar({
      titulo: 'Aprobar pago',
      // Decía «se acreditarán 20» aunque los 20 ya se hubieran adelantado al
      // subir el comprobante: parecía que se daban dos veces. Ahora dice lo
      // que de verdad cambia en el saldo.
      mensaje: mensajeAprobacion({
        nombre: c.usuario?.nombre_completo || c.usuario?.email,
        total,
        anticipado: c.anticipado,
        paqueteCambiado: cambiado?.nombre ?? null,
      }),
      textoConfirmar: 'Aprobar',
    })
    if (!ok) return
    setProcesando(c.id)
    try {
      const resultado = await aprobarComprobante(c.id, cambiado?.clave ?? null)
      toast(avisoAprobado(resultado, total, c.anticipado))
      recargar()
    } catch (e) {
      toast(e.message, 'error')
    } finally {
      setProcesando(null)
    }
  }

  // La promo no suma créditos: deja la cuenta ilimitada hasta el 31-12. El plan
  // va PRIMERO: si la aprobación fallara después, el maestro ya tiene su acceso
  // y el comprobante sigue pendiente para volver a aprobarlo.
  const aprobarPromo = async (c, cambiado) => {
    const ok = await confirmar({
      titulo: 'Activar promo ilimitada',
      mensaje: esPromoFamilia({ clave: claveFinal(c) })
        ? `${c.usuario?.nombre_completo || c.usuario?.email} tendrá los juegos ilimitados para ${textoHijos(hijosDePromo(claveFinal(c)))}${esHermanosDespues(claveFinal(c)) ? ' más (se suman a los que ya pagó)' : ' (los primeros que registró)'} hasta el ${VENCE_FAMILIA_TEXTO}. Revisa que el comprobante sea de Bs. ${c.monto}.`
        : `${c.usuario?.nombre_completo || c.usuario?.email} tendrá todo ilimitado (PDC, Cuaderno, Packs y los juegos de hasta 5 hijos) hasta el ${VENCE_TEXTO}. Sus créditos quedan guardados para enero.`,
      textoConfirmar: 'Activar',
    })
    if (!ok) return
    setProcesando(c.id)
    try {
      const familia = esPromoFamilia({ clave: claveFinal(c) })
      await actualizarPlanUsuario(c.user_id, planDePromo({ familia }))
      await aprobarComprobante(c.id, cambiado?.clave ?? null)
      toast(`♾️ Acceso ilimitado activado hasta el ${familia ? VENCE_FAMILIA_TEXTO : VENCE_TEXTO}`)
      recargar()
    } catch (e) {
      toast(e.message, 'error')
    } finally {
      setProcesando(null)
    }
  }

  const rechazar = async (c) => {
    const ok = await confirmar({
      titulo: 'Rechazar comprobante',
      mensaje:
        '¿Rechazar este comprobante? El docente verá que fue rechazado.' +
        (c.anticipado > 0
          ? ` Se le retiran los ⚡${c.anticipado} que se le adelantaron al subirlo.`
          : ''),
      textoConfirmar: 'Rechazar',
      peligro: true,
    })
    if (!ok) return
    setProcesando(c.id)
    try {
      const quitados = await rechazarComprobante(c.id, '')
      toast(
        quitados > 0
          ? `Comprobante rechazado: se retiraron ⚡${quitados}`
          : 'Comprobante rechazado',
      )
      recargar()
    } catch (e) {
      toast(e.message, 'error')
    } finally {
      setProcesando(null)
    }
  }

  // Deja la solicitud SIN EFECTO. Cubre los dos casos reales del admin:
  //  · pendiente → el pago se cobró y se activó por fuera de la plataforma.
  //    Rechazarla sería mentirle al docente y aprobarla duplicaría créditos.
  //  · aprobado  → deshacer la aprobación, devolviendo los créditos dados.
  const anular = async (c) => {
    const yaAprobado = c.estado === 'aprobado'
    const ok = await confirmar({
      titulo: yaAprobado ? 'Deshacer aprobación' : 'Marcar como atendida por fuera',
      mensaje:
        yaAprobado && esPaquetePromo({ clave: c.paquete_clave })
          ? `Se quitará el acceso ilimitado de ${c.usuario?.nombre_completo || c.usuario?.email}, y la solicitud quedará anulada.`
          : yaAprobado
            ? `Se quitarán los ⚡ ${creditosDeComprobante(c)} créditos que otorgó esta aprobación a ${
                c.usuario?.nombre_completo || c.usuario?.email
              }, y la solicitud quedará anulada.`
            : 'La solicitud queda anulada, sin sumar créditos y sin marcarla como rechazada. Úsalo cuando ya cobraste y activaste por otro medio.',
      textoConfirmar: yaAprobado ? 'Deshacer' : 'Anular',
      peligro: true,
    })
    if (!ok) return
    setProcesando(c.id)
    try {
      await anularComprobante(c.id, yaAprobado ? 'Aprobación deshecha por el admin' : '')
      // Deshacer la promo también le quita el acceso ilimitado.
      if (yaAprobado && esPaquetePromo({ clave: c.paquete_clave })) {
        await actualizarPlanUsuario(c.user_id, { plan: 'free', plan_vence: null })
      }
      toast(yaAprobado ? 'Aprobación deshecha ✓' : 'Solicitud anulada ✓')
      recargar()
    } catch (e) {
      toast(MENSAJES_CREDITOS[e.message] ?? e.message, 'error')
    } finally {
      setProcesando(null)
    }
  }

  if (error) return <Card className="p-4 text-sm text-danger">Error: {error.message}</Card>

  return (
    <div className="space-y-3">
      <Select label="" name="estado" value={estado} onChange={(e) => setEstado(e.target.value)}>
        <option value="pendiente">Pendientes</option>
        <option value="aprobado">Aprobados</option>
        <option value="rechazado">Rechazados</option>
        <option value="anulado">Anulados</option>
      </Select>

      {!filas ? (
        <Card className="p-4 text-sm text-slate-500">Cargando…</Card>
      ) : filas.length === 0 ? (
        <Card className="p-6 text-center text-sm text-slate-500">
          {estado === 'pendiente' ? '✅ Sin comprobantes pendientes.' : 'Nada por aquí.'}
        </Card>
      ) : (
        filas.map((c) => (
          <Card key={c.id} className="p-4 space-y-2">
            <div className="flex items-start justify-between gap-3">
              <div className="min-w-0">
                <p className="text-sm font-semibold text-slate-800 truncate">
                  {c.usuario?.nombre_completo || 'Sin nombre'}
                </p>
                <p className="text-xs text-slate-500 truncate">{c.usuario?.email}</p>
              </div>
              <Badge variant="blue" className="shrink-0">
                {esPaquetePromo({ clave: c.paquete_clave })
                  ? esPromoFamilia({ clave: c.paquete_clave })
                    ? `♾️ Promo familia · ${textoHijos(hijosDePromo(c.paquete_clave))}${esHermanosDespues(c.paquete_clave) ? ' más' : ''} hasta el ${VENCE_TEXTO}`
                    : `♾️ Promo ilimitada hasta el ${VENCE_TEXTO}`
                  : `${c.paquete_clave ? `${c.paquete_clave} · ` : ''}⚡ ${creditosDeComprobante(c)}`}
              </Badge>
            </div>
            <div className="flex flex-wrap items-center gap-2 text-xs text-slate-400">
              {c.monto != null && <span>Bs. {c.monto}</span>}
              <span>· {formatoFecha(c.created_at?.slice(0, 10))}</span>
            </div>
            <MiniaturaComprobante
              path={c.imagen_path}
              onAbrir={(url) => (url ? setVerImg(url) : abrirImagen(c.imagen_path))}
            />
            {c.nota && <p className="text-xs text-slate-500 italic">“{c.nota}”</p>}
            {estado === 'pendiente' && c.anticipado > 0 && (
              <p className="text-xs text-slate-600">
                Ya se le adelantaron ⚡{c.anticipado} al subirlo.
              </p>
            )}
            {/* Dos fotos del mismo pago, o el mismo pago con el paquete cambiado,
                se aprobaban por separado y se acreditaba dos veces. */}
            {estado === 'pendiente' && c.hermanos?.length > 0 && (
              <p className="rounded-lg border border-amber-300 bg-amber-50 p-2 text-xs text-amber-900">
                ⚠ Tiene otro comprobante{' '}
                {c.hermanos
                  .map(
                    (h) =>
                      `${h.estado} del ${formatoFecha(h.created_at?.slice(0, 10))}${
                        h.monto != null ? ` (Bs. ${h.monto})` : ''
                      }`,
                  )
                  .join(', ')}
                . Revisa que no sea el mismo pago antes de aprobar.
              </p>
            )}
            {estado === 'pendiente' && c.paquete_clave && paquetes?.length > 0 && (
              <label className="flex flex-wrap items-center gap-2 text-xs text-slate-600">
                Pagó el paquete:
                <select
                  value={claveFinal(c)}
                  onChange={(e) => setPagado((m) => ({ ...m, [c.id]: e.target.value }))}
                  className="rounded-lg border border-border bg-card px-2 py-1 text-xs"
                >
                  {paquetes.map((p) => (
                    <option key={p.clave} value={p.clave}>
                      {p.nombre} · ⚡{p.creditos} · Bs. {p.precio}
                      {p.clave === c.paquete_clave ? ' (el que eligió)' : ''}
                    </option>
                  ))}
                </select>
                {claveFinal(c) !== c.paquete_clave && (
                  <span className="font-medium text-amber-700">
                    se aprueba ⚡{totalFinal(c)} por Bs. {montoFinal(c)}
                  </span>
                )}
              </label>
            )}
            {estado === 'pendiente' && (
              <div className="space-y-2 pt-1">
                <div className="flex gap-2">
                  <button
                    type="button"
                    disabled={procesando === c.id}
                    onClick={() => rechazar(c)}
                    className="flex-1 rounded-xl border border-border py-2 text-sm font-medium text-danger disabled:opacity-60"
                  >
                    Rechazar
                  </button>
                  <button
                    type="button"
                    disabled={procesando === c.id}
                    onClick={() => aprobar(c)}
                    className="flex-1 rounded-xl bg-primary py-2 text-sm font-medium text-white hover:bg-primary-dark disabled:opacity-60"
                  >
                    {procesando === c.id
                      ? '…'
                      : esPaquetePromo({ clave: claveFinal(c) })
                        ? 'Aprobar y activar ilimitado'
                        : 'Aprobar y sumar créditos'}
                  </button>
                </div>
                {/* Tercera salida: ya se cobró y activó por otro medio. Ni
                    rechazar (falso para el docente) ni aprobar (duplicaría). */}
                <button
                  type="button"
                  disabled={procesando === c.id}
                  onClick={() => anular(c)}
                  className="w-full rounded-xl border border-dashed border-border py-2 text-xs font-medium text-slate-500 hover:bg-surface disabled:opacity-60"
                >
                  Ya la atendí por fuera — anular sin sumar créditos
                </button>
              </div>
            )}

            {estado === 'aprobado' && (
              <button
                type="button"
                disabled={procesando === c.id}
                onClick={() => anular(c)}
                className="mt-1 w-full rounded-xl border border-border py-2 text-xs font-medium text-danger hover:bg-surface disabled:opacity-60"
              >
                {procesando === c.id
                  ? '…'
                  : `Deshacer aprobación (quita ⚡ ${creditosDeComprobante(c)})`}
              </button>
            )}

            {estado === 'anulado' && c.motivo_rechazo && (
              <p className="pt-1 text-xs text-slate-500">Anulada: {c.motivo_rechazo}</p>
            )}
          </Card>
        ))
      )}

      <Modal open={!!verImg} onClose={() => setVerImg(null)} title="Comprobante de pago">
        {verImg && <img src={verImg} alt="Comprobante" className="w-full rounded-xl" />}
      </Modal>
    </div>
  )
}

/**
 * Los paquetes que ve el maestro, editables sin tocar código.
 *
 * Lo que se guarda aquí es lo que la base COBRA: el comprobante calcula sus
 * créditos y su monto desde esta tabla (`fijar_importe_comprobante`), así que
 * cambiar un precio aquí cambia el precio de verdad, no sólo el cartel.
 */
function EditorPaquetes() {
  const { toast } = useToast()
  const [filas, setFilas] = useState(null)
  const [guardando, setGuardando] = useState(null) // clave en curso
  const [error, setError] = useState('')

  useEffect(() => {
    fetchPaquetesAdmin()
      .then(setFilas)
      .catch((e) => setError(e.message))
  }, [])

  const editar = (clave, campo, valor) =>
    setFilas((fs) => fs.map((f) => (f.clave === clave ? { ...f, [campo]: valor } : f)))

  const guardar = async (fila) => {
    setGuardando(fila.clave)
    try {
      await guardarPaquete(fila)
      toast(`Paquete «${fila.nombre}» guardado`)
    } catch (e) {
      toast(e.message, 'error')
    } finally {
      setGuardando(null)
    }
  }

  // Sin catálogo (migración sin aplicar) no se muestra nada: el precio único de
  // abajo sigue rigiendo y el panel no promete algo que la base no tiene.
  if (error || !filas?.length) return null

  return (
    <Card className="p-4 space-y-3">
      <div>
        <p className="text-sm font-semibold text-slate-700">Paquetes de créditos</p>
        <p className="text-xs text-slate-500">
          Lo que el maestro elige al recargar. Apagar uno lo retira de la venta sin borrarlo.
        </p>
      </div>
      {filas.map((f) => (
        <div key={f.clave} className="space-y-2 rounded-xl border border-border bg-surface p-3">
          <div className="flex flex-wrap items-center gap-2">
            <input
              value={f.nombre}
              onChange={(e) => editar(f.clave, 'nombre', e.target.value)}
              aria-label={`Nombre del paquete ${f.clave}`}
              className="min-w-[7rem] flex-1 rounded-lg border border-border bg-card px-2.5 py-1.5 text-sm font-medium text-slate-800"
            />
            <label className="flex items-center gap-1 text-xs text-slate-600">
              ⚡
              <input
                type="number"
                min={1}
                value={f.creditos}
                onChange={(e) => editar(f.clave, 'creditos', e.target.value)}
                aria-label={`Créditos del paquete ${f.clave}`}
                className="w-16 rounded-lg border border-border bg-card px-2 py-1.5 text-sm"
              />
            </label>
            <label className="flex items-center gap-1 text-xs text-slate-600">
              Bs.
              <input
                type="number"
                min={0}
                value={f.precio}
                onChange={(e) => editar(f.clave, 'precio', e.target.value)}
                aria-label={`Precio del paquete ${f.clave}`}
                className="w-20 rounded-lg border border-border bg-card px-2 py-1.5 text-sm"
              />
            </label>
            <span className="text-xs text-slate-500">
              = Bs. {precioPorCredito(f).toFixed(2)}/crédito
            </span>
          </div>
          <input
            value={f.descripcion ?? ''}
            onChange={(e) => editar(f.clave, 'descripcion', e.target.value)}
            placeholder="Descripción corta que se lee bajo el precio"
            aria-label={`Descripción del paquete ${f.clave}`}
            className="w-full rounded-lg border border-border bg-card px-2.5 py-1.5 text-xs text-slate-600"
          />
          <div className="flex flex-wrap items-center gap-3">
            <label className="flex items-center gap-1.5 text-xs text-slate-600">
              <input
                type="checkbox"
                checked={!!f.activo}
                onChange={(e) => editar(f.clave, 'activo', e.target.checked)}
              />
              A la venta
            </label>
            <label className="flex items-center gap-1.5 text-xs text-slate-600">
              <input
                type="checkbox"
                checked={!!f.destacado}
                onChange={(e) => editar(f.clave, 'destacado', e.target.checked)}
              />
              Recomendado
            </label>
            <button
              type="button"
              onClick={() => guardar(f)}
              disabled={guardando === f.clave}
              className="ml-auto rounded-lg bg-primary px-3 py-1.5 text-xs font-medium text-white hover:bg-primary-dark disabled:opacity-60"
            >
              {guardando === f.clave ? '…' : 'Guardar'}
            </button>
          </div>
        </div>
      ))}
    </Card>
  )
}

function ConfigPago() {
  const { toast } = useToast()
  const idBase = useId()
  const [cfg, setCfg] = useState(null)
  const [error, setError] = useState('')
  const [guardando, setGuardando] = useState(false)
  const [subiendo, setSubiendo] = useState(false)

  useEffect(() => {
    fetchConfigAdmin()
      .then(setCfg)
      .catch((e) => setError(e.message))
  }, [])

  const guardar = async () => {
    setGuardando(true)
    try {
      await guardarConfig('pro_precio_mes', String(cfg.pro_precio_mes ?? ''))
      await guardarConfig('pro_instrucciones', cfg.pro_instrucciones ?? '')
      toast('Configuración guardada')
    } catch (e) {
      toast(e.message, 'error')
    } finally {
      setGuardando(false)
    }
  }

  const onQR = async (e) => {
    const file = e.target.files?.[0]
    if (!file) return
    setSubiendo(true)
    try {
      await subirQR(file)
      setCfg(await fetchConfigAdmin())
      toast('QR actualizado')
    } catch (err) {
      toast(err.message, 'error')
    } finally {
      setSubiendo(false)
    }
  }

  if (error) return <Card className="p-4 text-sm text-danger">Error: {error}</Card>
  if (!cfg) return <Card className="p-4 text-sm text-slate-500">Cargando…</Card>

  return (
    <div className="space-y-3">
      <EditorPaquetes />

      <Card className="p-4 space-y-3">
        <p className="text-sm font-semibold text-slate-700">QR de pago</p>
        {cfg.pro_qr_path && (
          <img
            src={
              // ruta pública del bucket; se reconstruye igual que en pagosQueries
              `${import.meta.env.VITE_SUPABASE_URL}/storage/v1/object/public/publico/${cfg.pro_qr_path}`
            }
            alt="QR de pago"
            className="mx-auto h-44 w-44 rounded-xl object-contain border border-border"
          />
        )}
        <label className="block">
          <span className="text-xs text-slate-500">Subir/reemplazar imagen del QR</span>
          <input
            type="file"
            accept="image/*"
            onChange={onQR}
            disabled={subiendo}
            className="mt-1 block w-full text-sm text-slate-600 file:mr-3 file:rounded-lg file:border-0 file:bg-primary file:px-3 file:py-1.5 file:text-white"
          />
        </label>
      </Card>

      <Card className="p-4 space-y-3">
        {/* Precio de respaldo: es lo que cobra un comprobante que llega SIN
            paquete (los de antes del catálogo, o uno recibido por otra vía).
            El precio que ve el maestro sale de los paquetes de arriba. */}
        <Input
          label="Precio de respaldo por 20 créditos (Bs.)"
          name="precio"
          type="number"
          value={cfg.pro_precio_mes ?? ''}
          onChange={(e) => setCfg({ ...cfg, pro_precio_mes: e.target.value })}
        />
        <div>
          <label
            htmlFor={`${idBase}-instrucciones`}
            className="block text-sm font-medium text-slate-700 mb-1.5"
          >
            Instrucciones para el docente
          </label>
          <textarea
            id={`${idBase}-instrucciones`}
            className={TEXTAREA_CLS}
            rows={4}
            value={cfg.pro_instrucciones ?? ''}
            onChange={(e) => setCfg({ ...cfg, pro_instrucciones: e.target.value })}
          />
        </div>
        <button
          type="button"
          onClick={guardar}
          disabled={guardando}
          className="w-full rounded-xl bg-primary py-2.5 text-sm font-medium text-white hover:bg-primary-dark disabled:opacity-60"
        >
          {guardando ? 'Guardando…' : 'Guardar'}
        </button>
      </Card>
    </div>
  )
}

// ── Moderación ────────────────────────────────────────────────────────
function Moderacion() {
  const [filas, setFilas] = useState(null)
  const [error, setError] = useState('')

  const cargar = () => {
    fetchSecuenciasReportadas()
      .then(setFilas)
      .catch((e) => setError(e.message))
  }
  useEffect(cargar, [])

  const cambiar = async (id, estado) => {
    await moderarSecuencia(id, estado)
    cargar()
  }

  if (error) return <Card className="p-4 text-sm text-danger">Error: {error}</Card>
  if (!filas) return <Card className="p-4 text-sm text-slate-500">Cargando reportes…</Card>
  if (filas.length === 0)
    return (
      <Card className="p-6 text-center text-sm text-slate-500">
        ✅ No hay secuencias reportadas. Todo en orden.
      </Card>
    )

  return (
    <div className="space-y-3">
      {filas.map((s) => (
        <Card key={s.id} className="p-4 space-y-2">
          <div className="flex items-start justify-between gap-3">
            <div className="min-w-0">
              <p className="text-sm font-semibold text-slate-800">{s.titulo}</p>
              <p className="text-xs text-slate-500 line-clamp-2">{s.descripcion_corta}</p>
            </div>
            <Badge variant="amber" className="shrink-0">
              ⚠️ {s.total_reportes}
            </Badge>
          </div>
          <div className="flex items-center gap-2 text-xs text-slate-400">
            <span>origen: {s.origen}</span>
            <span>·</span>
            <span>
              ★ {s.estrellas_promedio ?? 0} ({s.total_votos ?? 0})
            </span>
          </div>
          <Select
            label="Estado"
            name={`estado-${s.id}`}
            value={s.estado_comunidad}
            onChange={(e) => cambiar(s.id, e.target.value)}
          >
            {ESTADOS_COMUNIDAD.map((e) => (
              <option key={e} value={e}>
                {e}
              </option>
            ))}
          </Select>
        </Card>
      ))}
    </div>
  )
}

// ── Buzón de sugerencias ──────────────────────────────────────────────
const ETIQUETA_TIPO_SUG = {
  sugerencia: '💡 Sugerencia',
  problema: '🐞 Problema',
  contenido: '📄 Contenido',
  otro: '💬 Otro',
}

function Sugerencias() {
  const { toast } = useToast()
  const [filas, setFilas] = useState(null)
  const [error, setError] = useState('')
  const [filtro, setFiltro] = useState('abiertos')
  const [abierto, setAbierto] = useState(null) // id del reporte desplegado
  const [hilo, setHilo] = useState([])
  const [respuesta, setRespuesta] = useState('')
  const [enviando, setEnviando] = useState(false)

  const cargar = () => {
    // La limpieza del error va dentro del flujo async (no en el cuerpo sincrono)
    // para no disparar setState-in-effect cuando cargar() corre desde el useEffect.
    fetchSugerencias()
      .then((d) => {
        setFilas(d)
        setError('')
      })
      .catch((e) => setError(e.message))
  }
  useEffect(cargar, [])

  const abrirHilo = async (s) => {
    if (abierto === s.id) {
      setAbierto(null)
      return
    }
    setAbierto(s.id)
    setRespuesta('')
    setHilo(await fetchHiloReporte(s.id))
  }

  // Responder y mover el estado van JUNTOS a proposito: responder sin cambiar el
  // estado es como se llena una bandeja de pendientes que ya estan atendidos.
  const responder = async (s, estado) => {
    if (enviando) return
    setEnviando(true)
    try {
      await responderComoAdmin(s.id, respuesta, estado)
      setRespuesta('')
      setHilo(await fetchHiloReporte(s.id))
      cargar()
      toast(estado === 'resuelto' ? 'Respondido y marcado resuelto ✓' : 'Respuesta enviada ✓')
    } catch (e) {
      toast(e.message, 'error')
    } finally {
      setEnviando(false)
    }
  }

  if (error) return <Card className="p-4 text-sm text-danger">Error: {error}</Card>
  if (!filas) return <Card className="p-4 text-sm text-slate-500">Cargando mensajes…</Card>

  const estadoDe = (s) => s.estado ?? (s.atendida ? 'resuelto' : 'nuevo')
  const abiertos = filas.filter((s) => !['resuelto', 'cerrado'].includes(estadoDe(s)))
  const visibles = filtro === 'abiertos' ? abiertos : filas

  return (
    <div className="space-y-3">
      <div className="flex items-center justify-between gap-3">
        <p className="text-sm text-slate-500">
          {abiertos.length} sin resolver de {filas.length} en total.
        </p>
        <Select label="" name="filtro" value={filtro} onChange={(e) => setFiltro(e.target.value)}>
          <option value="abiertos">Sin resolver</option>
          <option value="todos">Todos</option>
        </Select>
      </div>

      {visibles.length === 0 ? (
        <Card className="p-6 text-center text-sm text-slate-500">
          ✅ No hay mensajes {filtro === 'abiertos' ? 'sin resolver' : ''}.
        </Card>
      ) : (
        visibles.map((s) => {
          const estado = ESTADOS_REPORTE[estadoDe(s)] ?? ESTADOS_REPORTE.nuevo
          const quien = s.usuario?.nombre_completo || s.usuario?.email || s.email || 'Anónimo'
          return (
            <Card key={s.id} className="p-4 space-y-2">
              <div className="flex items-start justify-between gap-3">
                <div className="min-w-0">
                  <Badge variant="blue" className="mr-2">
                    {ETIQUETA_TIPO_SUG[s.tipo] ?? '💬 Otro'}
                  </Badge>
                  <span className="text-xs text-slate-500">{quien}</span>
                </div>
                <div className="flex shrink-0 items-center gap-2">
                  <Badge variant={estado.variant}>{estado.etiqueta}</Badge>
                  <span className="text-xs text-slate-400">{formatoFecha(s.created_at)}</span>
                </div>
              </div>

              <p className="whitespace-pre-wrap text-sm text-slate-700">{s.mensaje}</p>

              {/* Lo que la app capturo sola: evita las tres idas y vueltas de
                  «¿en que pantalla?», «¿que nivel?», «¿desde el celular?». */}
              {s.contexto && (
                <p className="rounded-lg bg-surface px-2.5 py-1.5 text-[11px] text-slate-500">
                  {resumenContexto(s.contexto)}
                </p>
              )}

              <div className="flex flex-wrap items-center gap-3 text-xs">
                <button
                  type="button"
                  onClick={() => abrirHilo(s)}
                  className="font-medium text-primary hover:underline"
                >
                  {abierto === s.id ? 'Ocultar conversación' : 'Responder'}
                </button>
                {hrefWhatsAppSoporte(s) && (
                  <a
                    href={hrefWhatsAppSoporte(s)}
                    target="_blank"
                    rel="noopener noreferrer"
                    className="font-medium text-[#25D366] hover:underline"
                  >
                    Responder por WhatsApp
                  </a>
                )}
                {s.email && (
                  <a href={`mailto:${s.email}`} className="text-slate-500 hover:underline">
                    {s.email}
                  </a>
                )}
              </div>

              {abierto === s.id && (
                <div className="space-y-2 border-t border-border pt-3">
                  {hilo.map((m) => (
                    <div
                      key={m.id}
                      className={`rounded-xl px-3 py-2 text-sm ${
                        m.es_admin
                          ? 'border border-primary/30 bg-primary/5 text-slate-700'
                          : 'bg-surface text-slate-600'
                      }`}
                    >
                      <p className="mb-0.5 text-[11px] font-semibold text-slate-500">
                        {m.es_admin ? 'Equipo' : quien} · {formatoFecha(m.created_at)}
                      </p>
                      <p className="whitespace-pre-wrap">{m.mensaje}</p>
                    </div>
                  ))}
                  <textarea
                    className={TEXTAREA_CLS}
                    rows={3}
                    value={respuesta}
                    onChange={(e) => setRespuesta(e.target.value)}
                    placeholder="Tu respuesta al maestro. La verá en la app, en Ayuda."
                  />
                  <div className="flex flex-wrap gap-2">
                    <Button
                      size="sm"
                      onClick={() => responder(s, 'en_curso')}
                      loading={enviando}
                      disabled={!respuesta.trim()}
                    >
                      Responder
                    </Button>
                    <Button
                      size="sm"
                      variant="secondary"
                      onClick={() => responder(s, 'resuelto')}
                      loading={enviando}
                    >
                      {respuesta.trim() ? 'Responder y resolver' : 'Marcar resuelto'}
                    </Button>
                  </div>
                </div>
              )}
            </Card>
          )
        })
      )}
    </div>
  )
}

// ── Banco de adaptaciones (CRUD) ──────────────────────────────────────
const filaVacia = () => ({
  tipo_nee: 'Otro',
  subtipo: '',
  ambito: 'significativa',
  categoria: 'metodologia',
  nivel: '',
  area: '',
  etiqueta: '',
  adaptacion: '',
  criterio: '',
  orden: 0,
})

function BancoAdaptaciones() {
  const { confirmar } = useToast()
  const idBase = useId()
  const [filas, setFilas] = useState(null)
  const [error, setError] = useState('')
  const [editando, setEditando] = useState(null) // fila o null
  const [guardando, setGuardando] = useState(false)

  const cargar = () => {
    fetchAdaptacionesAdmin()
      .then(setFilas)
      .catch((e) => setError(e.message))
  }
  useEffect(cargar, [])

  const guardar = async () => {
    setGuardando(true)
    try {
      const payload = {
        ...editando,
        nivel: editando.nivel || null,
        orden: Number(editando.orden) || 0,
      }
      if (payload.id) {
        const { id, ...resto } = payload
        await actualizarAdaptacion(id, resto)
      } else {
        await crearAdaptacion(payload)
      }
      setEditando(null)
      cargar()
    } catch (e) {
      setError(e.message)
    } finally {
      setGuardando(false)
    }
  }

  const borrar = async (id) => {
    const ok = await confirmar({
      titulo: 'Eliminar adaptación',
      mensaje: '¿Eliminar esta adaptación del banco? Esta acción no se puede deshacer.',
      textoConfirmar: 'Eliminar',
      peligro: true,
    })
    if (!ok) return
    await eliminarAdaptacion(id)
    cargar()
  }

  if (error) return <Card className="p-4 text-sm text-danger">Error: {error}</Card>
  if (!filas) return <Card className="p-4 text-sm text-slate-500">Cargando banco…</Card>

  return (
    <div className="space-y-3">
      <button
        type="button"
        onClick={() => setEditando(filaVacia())}
        className="w-full rounded-xl bg-primary text-white py-2.5 text-sm font-medium hover:bg-primary-dark"
      >
        + Nueva adaptación
      </button>

      <p className="text-xs text-slate-500">{filas.length} piezas en el banco</p>

      {filas.map((f) => (
        <Card key={f.id} className="p-3 flex items-start justify-between gap-3">
          <div className="min-w-0">
            <div className="flex items-center gap-2 flex-wrap">
              <Badge variant="blue">{f.tipo_nee}</Badge>
              <span className="text-[10px] uppercase font-semibold text-slate-400">
                {f.categoria} · {f.ambito}
              </span>
            </div>
            <p className="mt-1 text-sm font-semibold text-slate-800">{f.etiqueta}</p>
            <p className="text-xs text-slate-500 line-clamp-2">{f.adaptacion}</p>
          </div>
          <div className="flex flex-col gap-1 shrink-0">
            <button
              type="button"
              onClick={() => setEditando(f)}
              className="text-xs font-medium text-primary hover:underline"
            >
              Editar
            </button>
            <button
              type="button"
              onClick={() => borrar(f.id)}
              className="text-xs font-medium text-danger hover:underline"
            >
              Eliminar
            </button>
          </div>
        </Card>
      ))}

      <Modal
        open={!!editando}
        onClose={() => setEditando(null)}
        title={editando?.id ? 'Editar adaptación' : 'Nueva adaptación'}
      >
        {editando && (
          <div className="space-y-3 max-h-[70vh] overflow-y-auto -mx-1 px-1">
            <div className="grid grid-cols-2 gap-3">
              <Select
                label="Tipo de NEE"
                name="tipo_nee"
                value={editando.tipo_nee}
                onChange={(e) => setEditando({ ...editando, tipo_nee: e.target.value })}
              >
                {TIPOS_NEE.map((t) => (
                  <option key={t} value={t}>
                    {t}
                  </option>
                ))}
              </Select>
              <Input
                label="Subtipo"
                name="subtipo"
                value={editando.subtipo}
                onChange={(e) => setEditando({ ...editando, subtipo: e.target.value })}
                placeholder="visual, dislexia…"
              />
              <Select
                label="Ámbito"
                name="ambito"
                value={editando.ambito}
                onChange={(e) => setEditando({ ...editando, ambito: e.target.value })}
              >
                {AMBITOS.map((a) => (
                  <option key={a} value={a}>
                    {a}
                  </option>
                ))}
              </Select>
              <Select
                label="Categoría"
                name="categoria"
                value={editando.categoria}
                onChange={(e) => setEditando({ ...editando, categoria: e.target.value })}
              >
                {CATEGORIAS.map((c) => (
                  <option key={c} value={c}>
                    {c}
                  </option>
                ))}
              </Select>
              <Select
                label="Nivel (opcional)"
                name="nivel"
                value={editando.nivel ?? ''}
                onChange={(e) => setEditando({ ...editando, nivel: e.target.value })}
              >
                <option value="">Todos</option>
                {NIVELES.map((n) => (
                  <option key={n} value={n}>
                    {n}
                  </option>
                ))}
              </Select>
              <Input
                label="Área (opcional)"
                name="area"
                value={editando.area}
                onChange={(e) => setEditando({ ...editando, area: e.target.value })}
              />
            </div>
            <Input
              label="Etiqueta"
              name="etiqueta"
              value={editando.etiqueta}
              onChange={(e) => setEditando({ ...editando, etiqueta: e.target.value })}
              placeholder="Título corto para el selector"
            />
            <div>
              <label
                htmlFor={`${idBase}-adaptacion`}
                className="block text-sm font-medium text-slate-700 mb-1.5"
              >
                Adaptación
              </label>
              <textarea
                id={`${idBase}-adaptacion`}
                className={TEXTAREA_CLS}
                rows={3}
                value={editando.adaptacion}
                onChange={(e) => setEditando({ ...editando, adaptacion: e.target.value })}
              />
            </div>
            <div>
              <label
                htmlFor={`${idBase}-criterio`}
                className="block text-sm font-medium text-slate-700 mb-1.5"
              >
                Criterio de evaluación
              </label>
              <textarea
                id={`${idBase}-criterio`}
                className={TEXTAREA_CLS}
                rows={2}
                value={editando.criterio}
                onChange={(e) => setEditando({ ...editando, criterio: e.target.value })}
              />
            </div>
            <Input
              label="Orden"
              name="orden"
              type="number"
              value={editando.orden}
              onChange={(e) => setEditando({ ...editando, orden: e.target.value })}
            />
            <div className="flex gap-2 pt-1">
              <button
                type="button"
                onClick={() => setEditando(null)}
                className="flex-1 rounded-xl border border-border py-2.5 text-sm font-medium text-slate-600"
              >
                Cancelar
              </button>
              <button
                type="button"
                onClick={guardar}
                disabled={guardando || !editando.etiqueta || !editando.adaptacion}
                className="flex-1 rounded-xl bg-primary text-white py-2.5 text-sm font-medium hover:bg-primary-dark disabled:opacity-60"
              >
                {guardando ? 'Guardando…' : 'Guardar'}
              </button>
            </div>
          </div>
        )}
      </Modal>
    </div>
  )
}

/**
 * Perú (prueba piloto, 27-12-2026): la entrada mientras no se abre al público.
 * Nada de esto lo ve un maestro (lib/peru/pais.js).
 */
function PeruPrueba() {
  const [metas, setMetas] = useState(null)
  const [error, setError] = useState(null)
  useEffect(() => {
    import('../lib/peru/metricasQueries.js')
      .then((m) => m.fetchMetasPeru())
      .then(setMetas, (e) => setError(e.message))
  }, [])
  return (
    <Card className="space-y-3 p-4">
      <h2 className="text-base font-bold text-slate-800">🇵🇪 PDCFaster en Perú: prueba</h2>
      <p className="text-sm text-slate-600">
        Sesión de aprendizaje de Primaria (Comunicación y Matemática) con el CNEB, en Word. Sólo la
        ves tú: no está abierta a docentes, no cobra y no guarda nada en la base.
      </p>
      <Link
        to="/peru/sesion"
        className="inline-block rounded-xl bg-primary px-4 py-2 text-sm font-semibold text-white"
      >
        Abrir la sesión de Perú
      </Link>{' '}
      <Link
        to="/peru"
        className="inline-block rounded-xl border border-primary px-4 py-2 text-sm font-semibold text-primary"
      >
        Ver la página de inicio en soles
      </Link>
      <div className="space-y-1 border-t border-border pt-3">
        <p className="text-sm font-semibold text-slate-700">Metas de la prueba (6 semanas)</p>
        {error && <p className="text-sm text-danger">No se pudieron leer las métricas: {error}</p>}
        {!metas && !error && <p className="text-sm text-slate-500">Cargando…</p>}
        {metas && (
          <ul className="space-y-0.5 text-sm text-slate-700">
            <li>
              {metas.cumple.crean ? '✅' : '⏳'} Docentes que crearon al menos 1 sesión:{' '}
              <strong>{metas.crean}</strong> de 300 ({metas.sesiones} sesiones en total)
            </li>
            <li>
              {metas.cumple.vuelven ? '✅' : '⏳'} Vuelven a crear otra en 2 semanas:{' '}
              <strong>{Math.round(metas.tasaVuelven * 100)} %</strong> ({metas.vuelven}) · meta 40 %
            </li>
            <li>
              {metas.cumple.pagan ? '✅' : '⏳'} Docentes que pagaron:{' '}
              <strong>{metas.pagan}</strong> de 30 (el cobro aún no está activo)
            </li>
          </ul>
        )}
        <p className="text-xs text-slate-500">
          Mientras Perú esté oculto, sólo cuentan tus propias pruebas.
        </p>
      </div>
    </Card>
  )
}
