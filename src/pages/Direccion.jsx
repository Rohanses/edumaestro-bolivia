import { useState } from 'react'
import { useCarga } from '../hooks/useCarga.js'
import { useEstudiantesDireccion } from '../hooks/useEstudiantesDireccion.js'
import Button from '../components/ui/Button.jsx'
import Card from '../components/ui/Card.jsx'
import Input from '../components/ui/Input.jsx'
import { useToast } from '../components/ui/Toast.jsx'
import { useAuth } from '../hooks/useAuth.js'
import Puerta from '../components/direccion/Puerta.jsx'
import Salida from '../components/direccion/Salida.jsx'
import RecojoSecretaria from '../components/direccion/RecojoSecretaria.jsx'
import Licencias from '../components/direccion/Licencias.jsx'
import Conducta from '../components/direccion/Conducta.jsx'
import Personal from '../components/direccion/Personal.jsx'
import MisCursos from '../components/direccion/MisCursos.jsx'
import {
  Configuracion,
  Estudiantes,
  PanelDia,
  Reportes,
} from '../components/direccion/Secciones.jsx'
import {
  colegioPorSie,
  configuracion,
  crearUnidad,
  misUnidades,
} from '../lib/direccion/consultas.js'
import { normalizarSie, sieValido } from '../lib/direccion/personal.js'
import { nombreCurso } from '../lib/direccion/reglas.js'
import { descargarPdf } from '../lib/descargarArchivo.js'

/**
 * MÓDULO DIRECCIÓN (24-12-2026). Parte 1: puerta con QR sin internet, panel
 * del día, estudiantes con carnet y reportes en CSV. Parte 2: licencias y
 * conducta con citaciones. Parte 3: salida y recojo de niños.
 * Diseño: https://claude.ai/artifact/5wQnadY1DZj5ZfNZ33cCVs
 *
 * Por ahora sólo entra el administrador (RutaAdmin en App.jsx): las tablas
 * todavía no están en la base y el dueño decide cuándo se abre a directores.
 * Cada pestaña aparece según el rol en ESA unidad educativa; las reglas de
 * verdad están en la base (RLS), esto sólo evita mostrar botones que fallarían.
 */
const PESTANAS = [
  { id: 'puerta', titulo: '🚪 Puerta', roles: ['director', 'secretaria', 'regente', 'portero'] },
  { id: 'salida', titulo: '👋 Salida', roles: ['director', 'secretaria', 'regente', 'portero'] },
  { id: 'hoy', titulo: '📋 Hoy', roles: ['director', 'secretaria', 'regente'] },
  { id: 'licencias', titulo: '📝 Licencias', roles: ['director', 'secretaria', 'regente'] },
  // El docente ya puede registrar conducta en la base, pero todavía no lee la
  // lista de estudiantes del colegio: su pestaña llega cuando se conecte la
  // asistencia de la puerta con su Cuaderno (paso 3 del diseño).
  { id: 'conducta', titulo: '⭐ Conducta', roles: ['director', 'regente'] },
  { id: 'recojo', titulo: '🧒 Recojo', roles: ['director', 'secretaria'] },
  { id: 'estudiantes', titulo: '🎒 Estudiantes', roles: ['director', 'secretaria'] },
  { id: 'reportes', titulo: '📊 Reportes', roles: ['director', 'secretaria', 'regente'] },
  { id: 'config', titulo: '⚙️ Configuración', roles: ['director', 'secretaria'] },
  // Datos por colegio, paso 3 (30-12-2026): el personal entra con un código.
  { id: 'personal', titulo: '👥 Personal', roles: ['director'] },
  // Paso 4: el docente ve sólo a los estudiantes de los cursos que le asignan.
  { id: 'miscursos', titulo: '📚 Mis cursos', roles: ['docente'] },
]

export default function Direccion() {
  const { user } = useAuth()
  const [version, setVersion] = useState(0)
  const [ueId, setUeId] = useState(null)
  const { data: unidades, error } = useCarga(`direccion-unidades:${user.id}|${version}`, () =>
    misUnidades(user.id),
  )
  const cargar = () => setVersion((v) => v + 1)
  const ue = unidades?.find((u) => u.id === ueId) ?? unidades?.[0] ?? null

  if (error) return <Aviso texto={`No se pudo abrir Dirección: ${error.message}`} />
  if (!unidades) return <Aviso texto="Cargando…" />
  if (!ue) return <NuevaUnidad userId={user.id} onCreada={cargar} />
  return (
    <div className="max-w-3xl mx-auto p-4 space-y-4">
      <header className="flex items-center justify-between gap-2 flex-wrap">
        <h1 className="text-xl font-bold">Dirección · {ue.nombre}</h1>
        {unidades.length > 1 && (
          <select
            aria-label="Unidad educativa"
            className="rounded-xl border border-border bg-card/70 px-3 py-2 text-sm"
            value={ue.id}
            onChange={(e) => setUeId(e.target.value)}
          >
            {unidades.map((u) => (
              <option key={u.id} value={u.id}>
                {u.nombre}
              </option>
            ))}
          </select>
        )}
      </header>
      <Unidad key={ue.id} ue={ue} userId={user.id} />
    </div>
  )
}

function Unidad({ ue, userId }) {
  const { toast } = useToast()
  const visibles = PESTANAS.filter((p) => p.roles.some((r) => ue.roles.includes(r)))
  const [pestana, setPestana] = useState(visibles[0]?.id)
  const soloPuerta = !ue.roles.some((r) => ['director', 'secretaria', 'regente'].includes(r))
  const [version, setVersion] = useState(0)
  const { data: config, error } = useCarga(`direccion-config:${ue.id}|${version}`, async () => {
    try {
      return await configuracion(ue.id)
    } catch (e) {
      // El portero no puede leer la configuración: su puerta trabaja con el
      // padrón, que ya trae la hora de entrada de cada turno.
      if (soloPuerta) return { gestion: null, gestiones: [], turnos: [], cursos: [] }
      throw e
    }
  })
  const recargar = () => setVersion((v) => v + 1)

  if (error) return <Aviso texto={error.message} />
  if (!config) return <Aviso texto="Cargando…" />
  return (
    <>
      <nav className="flex gap-2 overflow-x-auto" aria-label="Secciones de Dirección">
        {visibles.map((p) => (
          <Button
            key={p.id}
            size="sm"
            variant={p.id === pestana ? 'primary' : 'secondary'}
            onClick={() => setPestana(p.id)}
            aria-current={p.id === pestana ? 'page' : undefined}
          >
            {p.titulo}
          </Button>
        ))}
      </nav>
      {pestana === 'personal' && <Personal ue={ue} config={config} />}
      {pestana === 'miscursos' && <MisCursos ue={ue} config={config} />}
      {pestana === 'puerta' && <Puerta ue={ue} userId={userId} turnos={config.turnos} />}
      {pestana === 'salida' && <Salida ue={ue} userId={userId} />}
      {!['puerta', 'salida', 'config', 'personal', 'miscursos'].includes(pestana) && (
        <ConEstudiantes ue={ue} config={config} pestana={pestana} toast={toast} />
      )}
      {pestana === 'config' && <Configuracion ue={ue} config={config} recargar={recargar} />}
    </>
  )
}

function ConEstudiantes({ ue, config, pestana, toast }) {
  const datos = useEstudiantesDireccion(ue, config)
  if (datos.error) return <Aviso texto={datos.error} />
  async function carnets(cursoId, estudiantes) {
    try {
      const { carnetsPdf } = await import('../lib/direccion/carnetsPdf.js')
      const curso = nombreCurso(config.cursos.find((c) => c.id === cursoId))
      const doc = await carnetsPdf({
        unidad: ue.nombre,
        gestion: config.gestion?.anio,
        grupos: [{ curso, estudiantes }],
      })
      descargarPdf(doc, `carnets-${curso.replace(/[^\w]+/g, '-')}.pdf`)
    } catch (e) {
      toast(e.message, 'error')
    }
  }
  const corrige = ue.roles.some((r) => ['director', 'secretaria'].includes(r))
  if (pestana === 'hoy') return <PanelDia ue={ue} datos={datos} puedeCorregir={corrige} />
  if (pestana === 'recojo') return <RecojoSecretaria ue={ue} datos={datos} />
  if (pestana === 'licencias') return <Licencias ue={ue} datos={datos} />
  if (pestana === 'conducta') return <Conducta ue={ue} datos={datos} />
  if (pestana === 'estudiantes')
    return <Estudiantes ue={ue} config={config} datos={datos} onCarnets={carnets} />
  return <Reportes ue={ue} config={config} datos={datos} />
}

function NuevaUnidad({ userId, onCreada }) {
  const { toast } = useToast()
  // Datos por colegio, paso 3: el SIE identifica al colegio. Si ya está
  // registrado, no se crea otro: se pide el código a su dirección.
  const [yaExiste, setYaExiste] = useState(null)
  async function crear(e) {
    e.preventDefault()
    const f = new FormData(e.currentTarget)
    const sie = normalizarSie(f.get('sie'))
    if (!sieValido(sie)) return toast('El código SIE tiene 8 dígitos.', 'error')
    try {
      const existe = await colegioPorSie(sie)
      if (existe) return setYaExiste(existe)
      await crearUnidad(
        {
          nombre: String(f.get('nombre')).trim(),
          codigo_sie: sie,
          distrito: String(f.get('distrito')).trim(),
          departamento: String(f.get('departamento')).trim(),
        },
        userId,
      )
      onCreada()
    } catch (err) {
      toast(err.message, 'error')
    }
  }
  return (
    <div className="max-w-md mx-auto p-4">
      <Card className="p-5">
        <h1 className="text-lg font-bold mb-1">Registrar la unidad educativa</h1>
        <p className="text-sm text-slate-600 mb-4">
          Quedas como director o directora. Luego sumas al personal.
        </p>
        {yaExiste ? (
          <p className="mb-3 rounded-xl bg-accent/10 p-3 text-sm text-slate-700">
            <b>{yaExiste.nombre}</b> ya está registrada en pdcfaster.{' '}
            {yaExiste.con_director
              ? 'Pide a su dirección un código y entra en «Unirme a mi colegio».'
              : 'Escríbenos por WhatsApp para que te pasemos la dirección.'}
          </p>
        ) : null}
        <form onSubmit={crear} className="space-y-3">
          <Input name="nombre" label="Nombre de la unidad educativa" required />
          <Input
            name="sie"
            label="Código SIE"
            helper="Los 8 dígitos del Ministerio: así nadie registra tu colegio dos veces."
            inputMode="numeric"
            required
          />
          <Input name="distrito" label="Distrito" />
          <Input name="departamento" label="Departamento" />
          <Button type="submit" className="w-full">
            Registrar
          </Button>
        </form>
      </Card>
    </div>
  )
}

const Aviso = ({ texto }) => <p className="p-6 text-center text-sm text-slate-600">{texto}</p>
