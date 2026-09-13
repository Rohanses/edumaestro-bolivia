import { useEffect, useMemo, useState } from 'react'
import { useNavigate } from 'react-router-dom'
import { usePDC } from '../hooks/usePDC.js'
import { useAuth } from '../hooks/useAuth.js'
import { track } from '../lib/analytics.js'
import { AREAS_POR_NIVEL, NIVELES, TRIMESTRES } from '../constants/sep.js'
import { CAMPOS_MODULAR } from '../constants/modular.js'
import { AREAS_GUARDADAS_ESPECIAL } from '../constants/especial.js'
import { descargarPDCGuardado } from './Dashboard.jsx'
import { clonarPDCComoBorrador } from '../lib/clonarPDC.js'
import { borradorSiguiente } from '../lib/siguientePDC.js'
import { compartirPDCPorWhatsApp } from '../lib/compartirWhatsApp.js'
import EvaluacionModal from '../components/EvaluacionModal.jsx'
import { useToast } from '../components/ui/Toast.jsx'
import Card from '../components/ui/Card.jsx'
import Select from '../components/ui/Select.jsx'
import Modal from '../components/ui/Modal.jsx'
import Button from '../components/ui/Button.jsx'
import Badge from '../components/ui/Badge.jsx'

const COLOR_NIVEL = {
  Inicial: 'amber',
  Primaria: 'green',
  Secundaria: 'blue',
  Multigrado: 'green',
  Modular: 'purple',
  Especial: 'teal',
}
// En el nivel Modular el "área" guardada es el CAMPO de saberes.
const AREAS_ESPECIAL = AREAS_GUARDADAS_ESPECIAL
const TODAS_LAS_AREAS = [
  ...new Set([
    ...Object.values(AREAS_POR_NIVEL).flat(),
    ...Object.keys(CAMPOS_MODULAR),
    ...AREAS_ESPECIAL,
  ]),
]

const TONO_ACCION = {
  primary: 'text-primary hover:bg-primary/10',
  slate: 'text-slate-600 hover:bg-slate-100',
  success: 'text-success hover:bg-success/10',
  danger: 'text-danger hover:bg-danger/10',
}

/** Acción del Historial: ícono + etiqueta visible (intuitiva sin depender de tooltip). */
function AccionBtn({ etiqueta, onClick, tono = 'primary', cargando = false, children }) {
  return (
    <button
      type="button"
      onClick={onClick}
      disabled={cargando}
      title={etiqueta}
      aria-label={etiqueta}
      className={`flex flex-col items-center gap-0.5 rounded-lg px-2 py-1 text-[10px] font-medium disabled:opacity-60 ${TONO_ACCION[tono]}`}
    >
      {cargando ? (
        <span className="h-4.5 w-4.5 rounded-full border-2 border-current border-t-transparent animate-spin" />
      ) : (
        children
      )}
      <span>{etiqueta}</span>
    </button>
  )
}

export default function Historial() {
  const { user } = useAuth()
  const { pdcs, loading, fetchPDCs, deletePDC } = usePDC()
  const navigate = useNavigate()
  const { toast, confirmar } = useToast()
  const [filtros, setFiltros] = useState({ nivel: '', area: '', trimestre: '' })
  const [aEliminar, setAEliminar] = useState(null)
  const [eliminando, setEliminando] = useState(false)
  const [aClonar, setAClonar] = useState(null)
  const [aEvaluar, setAEvaluar] = useState(null)
  const [descargandoId, setDescargandoId] = useState(null)
  const [compartiendoId, setCompartiendoId] = useState(null)

  // Descarga con feedback: generar el .docx tarda (carga diferida de `docx`),
  // así que el botón muestra un spinner y avisa si algo falla.
  const onDescargar = async (p) => {
    if (descargandoId) return
    setDescargandoId(p.id)
    try {
      await descargarPDCGuardado(p)
      // Sin esto el embudo medía mal: quien guardaba y bajaba el Word después
      // desde aquí contaba como «guardó pero nunca descargó».
      track('docx_descargado_historial', { nivel: p.nivel })
      toast('⬇️ Descargando tu PDC en Word', 'info')
    } catch (e) {
      toast(`No se pudo descargar: ${e.message}`, 'error')
    } finally {
      setDescargandoId(null)
    }
  }

  // Compartir por WhatsApp es GRATIS: el PDC ya gastó su crédito al guardarse
  // (modelo de créditos: los derivados no cuestan). En móvil envía el .docx por
  // la hoja nativa; en escritorio descarga y abre WhatsApp con el mensaje.
  const onCompartir = async (p) => {
    if (compartiendoId) return
    setCompartiendoId(p.id)
    try {
      const resultado = await compartirPDCPorWhatsApp(p)
      if (resultado === 'descargado') {
        toast('Se descargó el Word y abrimos WhatsApp: adjunta el archivo en el chat.', 'info')
      } else if (resultado === 'compartido') {
        toast('📄 Documento enviado a WhatsApp', 'exito')
      }
    } catch (e) {
      toast(`No se pudo compartir: ${e.message}`, 'error')
    } finally {
      setCompartiendoId(null)
    }
  }

  // El siguiente PDC abre el paso 1 con todo puesto menos los temas. Si había un
  // borrador sin guardar se pregunta antes: se reemplaza.
  const abrirSiguiente = async (p) => {
    const b = borradorSiguiente(p)
    if (!b) return
    if (localStorage.getItem('edumaestro:borrador-pdc')) {
      const ok = await confirmar({
        titulo: `Crear el PDC N° ${b.datos.num_pdc}`,
        mensaje: 'Tienes un PDC sin terminar en el editor y se va a reemplazar. ¿Seguimos?',
        textoConfirmar: 'Sí, crear',
      })
      if (!ok) return
    }
    localStorage.setItem('edumaestro:borrador-pdc', JSON.stringify(b))
    track('pdc_siguiente_abierto', { desde: 'historial', nivel: p.nivel })
    navigate('/nuevo-pdc')
  }

  const confirmarClonar = () => {
    if (!aClonar) return
    // PDC modular: su payload completo vive en pdc_areas.modular → se restaura
    // como borrador del editor modular (clave propia) y se abre ese flujo.
    if (aClonar.nivel === 'Modular' && aClonar.pdc_areas?.modular) {
      const m = aClonar.pdc_areas.modular
      localStorage.setItem(
        'edumaestro:borrador-pdc-modular',
        JSON.stringify({
          datos: m,
          pdc: {
            objetivoHolistico: m.objetivoHolistico ?? '',
            areas: m.areas ?? [],
            adaptaciones: m.adaptaciones ?? { general: '', significativas: [] },
          },
          ts: Date.now(),
        }),
      )
      setAClonar(null)
      navigate('/nuevo-pdc-modular')
      return
    }
    if (aClonar.nivel === 'Multigrado' && aClonar.pdc_areas?.multigrado) {
      const m = aClonar.pdc_areas.multigrado
      localStorage.setItem(
        'edumaestro:borrador-pdc-multigrado',
        JSON.stringify({
          datos: m,
          pdc: {
            nucleo: m.nucleo ?? '',
            productoComun: m.productoComun ?? '',
            objetivoHolistico: m.objetivoHolistico ?? '',
            eje: m.eje ?? 'pregunta',
            areas: m.areas ?? [],
            porColumna: m.porColumna ?? {},
            adaptaciones: m.adaptaciones ?? { general: '', significativas: [] },
          },
          ts: Date.now(),
        }),
      )
      setAClonar(null)
      navigate('/nuevo-pdc-multigrado')
      return
    }
    if (aClonar.nivel === 'Especial' && aClonar.pdc_areas?.especial) {
      const e = aClonar.pdc_areas.especial
      localStorage.setItem(
        'edumaestro:borrador-pdc-especial',
        JSON.stringify({
          datos: e,
          pdc: {
            objetivoHolistico: e.objetivoHolistico ?? '',
            objetivoTrimestre: e.objetivoTrimestre ?? '',
            areas: e.areas ?? [],
            adaptaciones: e.adaptaciones ?? { general: '', significativas: [] },
          },
          ts: Date.now(),
        }),
      )
      setAClonar(null)
      navigate('/nuevo-pdc-especial')
      return
    }
    clonarPDCComoBorrador(aClonar)
    setAClonar(null)
    navigate('/nuevo-pdc')
  }

  useEffect(() => {
    fetchPDCs({ userId: user?.id })
  }, [fetchPDCs, user?.id])

  // Un PDC puede cubrir varias áreas (el maestro de aula que además dicta
  // Educación Física, por ejemplo). La columna `area` guarda sólo la primera
  // por retrocompatibilidad, así que la lista completa se lee de `pdc_areas`.
  const areasDePdc = (p) => {
    const lista = Array.isArray(p.pdc_areas) ? p.pdc_areas.map((a) => a?.area).filter(Boolean) : []
    return lista.length > 0 ? lista : [p.area].filter(Boolean)
  }

  // En la lista no cabe el nombre de seis áreas, así que se muestra la primera
  // y un contador; el detalle completo va en el tooltip.
  const etiquetaAreas = (p) => {
    const lista = areasDePdc(p)
    if (lista.length <= 1) return lista[0] ?? ''
    return (
      <span title={lista.join(' · ')}>
        {lista[0]} <span className="font-normal text-slate-500">+{lista.length - 1}</span>
      </span>
    )
  }

  // `_local` lo pone `respaldoLocal.leerPDCs()`: la lista vino del respaldo.
  const deRespaldo = pdcs.length > 0 && pdcs.every((p) => p._local)
  const guardadoEn =
    deRespaldo && pdcs[0]._guardadoEn
      ? new Date(pdcs[0]._guardadoEn).toLocaleDateString('es-BO', {
          day: 'numeric',
          month: 'long',
        })
      : null

  const filtrados = useMemo(
    () =>
      pdcs.filter(
        (p) =>
          (!filtros.nivel || p.nivel === filtros.nivel) &&
          // Coincide si CUALQUIERA de sus áreas es la buscada; si no, un PDC
          // multi-área desaparecería al filtrar por su segunda área.
          (!filtros.area || areasDePdc(p).includes(filtros.area)) &&
          (!filtros.trimestre || String(p.trimestre) === filtros.trimestre),
      ),
    [pdcs, filtros],
  )

  // El filtro de área se encadena al nivel: solo lista las áreas de ese nivel
  // (todas si no hay nivel elegido) y se limpia si deja de pertenecer. En el
  // nivel Modular las "áreas" son los campos de saberes.
  const areasDeNivel = (nivel) =>
    nivel === 'Modular'
      ? Object.keys(CAMPOS_MODULAR)
      : nivel === 'Especial'
        ? AREAS_ESPECIAL
        : nivel === 'Multigrado'
          ? AREAS_POR_NIVEL.Primaria
          : (AREAS_POR_NIVEL[nivel] ?? [])
  const areasFiltrables = filtros.nivel ? areasDeNivel(filtros.nivel) : TODAS_LAS_AREAS

  const onFiltro = (e) => {
    const { name, value } = e.target
    setFiltros((prev) => {
      const next = { ...prev, [name]: value }
      if (name === 'nivel' && next.area) {
        const validas = value ? areasDeNivel(value) : TODAS_LAS_AREAS
        if (!validas.includes(next.area)) next.area = ''
      }
      return next
    })
  }

  const confirmarEliminar = async () => {
    if (!aEliminar) return
    setEliminando(true)
    try {
      await deletePDC(aEliminar.id)
      setAEliminar(null)
    } finally {
      setEliminando(false)
    }
  }

  // Las 6 acciones de un PDC, reutilizadas en la tabla (escritorio) y en las
  // tarjetas (móvil) para mantener una sola fuente de verdad.
  const acciones = (p) => (
    <>
      <AccionBtn
        etiqueta="Descargar"
        cargando={descargandoId === p.id}
        onClick={() => onDescargar(p)}
      >
        <svg
          className="h-4.5 w-4.5"
          fill="none"
          viewBox="0 0 24 24"
          stroke="currentColor"
          strokeWidth={2}
        >
          <path
            strokeLinecap="round"
            strokeLinejoin="round"
            d="M3 16.5v2.25A2.25 2.25 0 0 0 5.25 21h13.5A2.25 2.25 0 0 0 21 18.75V16.5M16.5 12 12 16.5m0 0L7.5 12m4.5 4.5V3"
          />
        </svg>
      </AccionBtn>
      {/* La evaluación derivada aún no aplica a los formatos con parrilla propia */}
      {!['Modular', 'Especial', 'Multigrado'].includes(p.nivel) && (
        <AccionBtn etiqueta="Materiales" onClick={() => setAEvaluar(p)}>
          <svg
            className="h-4.5 w-4.5"
            fill="none"
            viewBox="0 0 24 24"
            stroke="currentColor"
            strokeWidth={2}
          >
            <path
              strokeLinecap="round"
              strokeLinejoin="round"
              d="M9 12h3.75M9 15h3.75M9 18h3.75m3 .75H18a2.25 2.25 0 0 0 2.25-2.25V6.108c0-1.135-.845-2.098-1.976-2.192a48.424 48.424 0 0 0-1.123-.08m-5.801 0c-.065.21-.1.433-.1.664 0 .414.336.75.75.75h4.5a.75.75 0 0 0 .75-.75 2.25 2.25 0 0 0-.1-.664m-5.8 0A2.251 2.251 0 0 1 13.5 2.25H15c1.012 0 1.867.668 2.15 1.586m-5.8 0c-.376.023-.75.05-1.124.08C9.095 4.01 8.25 4.973 8.25 6.108V8.25m0 0H4.875c-.621 0-1.125.504-1.125 1.125v11.25c0 .621.504 1.125 1.125 1.125h9.75c.621 0 1.125-.504 1.125-1.125V9.375c0-.621-.504-1.125-1.125-1.125H8.25Z"
            />
          </svg>
        </AccionBtn>
      )}
      {borradorSiguiente(p) && (
        <AccionBtn
          etiqueta={`PDC ${borradorSiguiente(p).datos.num_pdc} →`}
          onClick={() => abrirSiguiente(p)}
        >
          <svg
            className="h-4.5 w-4.5"
            fill="none"
            viewBox="0 0 24 24"
            stroke="currentColor"
            strokeWidth={2}
          >
            <path strokeLinecap="round" strokeLinejoin="round" d="M12 4.5v15m7.5-7.5h-15" />
          </svg>
        </AccionBtn>
      )}
      <AccionBtn etiqueta="Clonar" tono="slate" onClick={() => setAClonar(p)}>
        <svg
          className="h-4.5 w-4.5"
          fill="none"
          viewBox="0 0 24 24"
          stroke="currentColor"
          strokeWidth={2}
        >
          <path
            strokeLinecap="round"
            strokeLinejoin="round"
            d="M15.75 17.25v3.375c0 .621-.504 1.125-1.125 1.125h-9.75a1.125 1.125 0 0 1-1.125-1.125V7.875c0-.621.504-1.125 1.125-1.125H6.75a9.06 9.06 0 0 1 1.5.124m7.5 10.376h3.375c.621 0 1.125-.504 1.125-1.125V11.25c0-4.46-3.243-8.161-7.5-8.876a9.06 9.06 0 0 0-1.5-.124H9.375c-.621 0-1.125.504-1.125 1.125v3.5m7.5 10.375H9.375a1.125 1.125 0 0 1-1.125-1.125v-9.25m12 6.625v-1.875a3.375 3.375 0 0 0-3.375-3.375h-1.5a1.125 1.125 0 0 1-1.125-1.125v-1.5a3.375 3.375 0 0 0-3.375-3.375H9.75"
          />
        </svg>
      </AccionBtn>
      <AccionBtn
        etiqueta="WhatsApp"
        tono="success"
        cargando={compartiendoId === p.id}
        onClick={() => onCompartir(p)}
      >
        <svg className="h-4.5 w-4.5" viewBox="0 0 24 24" fill="currentColor">
          <path d="M17.472 14.382c-.297-.149-1.758-.867-2.03-.967-.273-.099-.471-.148-.67.15-.197.297-.767.966-.94 1.164-.173.199-.347.223-.644.075-.297-.15-1.255-.463-2.39-1.475-.883-.788-1.48-1.761-1.653-2.059-.173-.297-.018-.458.13-.606.134-.133.298-.347.446-.52.149-.174.198-.298.298-.497.099-.198.05-.371-.025-.52-.075-.149-.669-1.612-.916-2.207-.242-.579-.487-.5-.669-.51-.173-.008-.371-.01-.57-.01-.198 0-.52.074-.792.372s-1.04 1.016-1.04 2.479 1.065 2.876 1.213 3.074c.149.198 2.096 3.2 5.077 4.487.709.306 1.262.489 1.694.626.712.226 1.36.194 1.872.118.571-.085 1.758-.719 2.006-1.413.248-.694.248-1.289.173-1.413-.074-.124-.272-.198-.57-.347m-5.421 7.403h-.004a9.87 9.87 0 0 1-5.031-1.378l-.361-.214-3.741.982.998-3.648-.235-.374a9.86 9.86 0 0 1-1.51-5.26c.001-5.45 4.436-9.884 9.888-9.884 2.64 0 5.122 1.03 6.988 2.898a9.825 9.825 0 0 1 2.893 6.994c-.003 5.45-4.437 9.884-9.885 9.884m8.413-18.297A11.815 11.815 0 0 0 12.05 0C5.495 0 .16 5.335.157 11.892c0 2.096.547 4.142 1.588 5.945L.057 24l6.305-1.654a11.882 11.882 0 0 0 5.683 1.448h.005c6.554 0 11.89-5.335 11.893-11.893a11.821 11.821 0 0 0-3.48-8.413Z" />
        </svg>
      </AccionBtn>
      <AccionBtn etiqueta="Eliminar" tono="danger" onClick={() => setAEliminar(p)}>
        <svg
          className="h-4.5 w-4.5"
          fill="none"
          viewBox="0 0 24 24"
          stroke="currentColor"
          strokeWidth={2}
        >
          <path
            strokeLinecap="round"
            strokeLinejoin="round"
            d="m14.74 9-.346 9m-4.788 0L9.26 9m9.968-3.21c.342.052.682.107 1.022.166m-1.022-.165L18.16 19.673a2.25 2.25 0 0 1-2.244 2.077H8.084a2.25 2.25 0 0 1-2.244-2.077L4.772 5.79m14.456 0a48.108 48.108 0 0 0-3.478-.397m-12 .562c.34-.059.68-.114 1.022-.165m0 0a48.11 48.11 0 0 1 3.478-.397m7.5 0v-.916c0-1.18-.91-2.164-2.09-2.201a51.964 51.964 0 0 0-3.32 0c-1.18.037-2.09 1.022-2.09 2.201v.916m7.5 0a48.667 48.667 0 0 0-7.5 0"
          />
        </svg>
      </AccionBtn>
    </>
  )

  return (
    <div className="space-y-5">
      <h1 className="text-xl font-semibold text-slate-900">Historial de PDCs</h1>

      {/* Lo que se está viendo salió del respaldo del equipo, no del servidor.
          Se dice para que nadie crea que perdió un PDC que guardó en otro lado:
          descargar funciona igual, y no vuelve a cobrar créditos. */}
      {deRespaldo && (
        <Card className="border-amber-200 bg-amber-50 p-3 text-sm text-amber-800">
          <strong className="font-semibold">Sin conexión.</strong> Estos son los PDC guardados en
          este equipo{guardadoEn ? ` el ${guardadoEn}` : ''}. Puedes descargarlos en Word; si
          creaste alguno desde otro equipo, aparecerá cuando vuelva la señal.
        </Card>
      )}

      {/* Filtros */}
      <div className="grid grid-cols-3 gap-3">
        <Select
          name="nivel"
          value={filtros.nivel}
          onChange={onFiltro}
          aria-label="Filtrar por nivel"
        >
          <option value="">Nivel: todos</option>
          {[...NIVELES, 'Multigrado', 'Modular', 'Especial'].map((n) => (
            <option key={n} value={n}>
              {n}
            </option>
          ))}
        </Select>
        <Select name="area" value={filtros.area} onChange={onFiltro} aria-label="Filtrar por área">
          <option value="">Área: todas</option>
          {areasFiltrables.map((a) => (
            <option key={a} value={a}>
              {a}
            </option>
          ))}
        </Select>
        <Select
          name="trimestre"
          value={filtros.trimestre}
          onChange={onFiltro}
          aria-label="Filtrar por trimestre"
        >
          <option value="">Trimestre: todos</option>
          {TRIMESTRES.map((t) => (
            <option key={t} value={t}>
              {t}° trimestre
            </option>
          ))}
        </Select>
      </div>

      {loading ? (
        <Card className="h-48 animate-pulse bg-slate-100" />
      ) : filtrados.length === 0 ? (
        <Card className="p-10 text-center">
          <p className="font-medium text-slate-700 mb-1">
            {pdcs.length === 0 ? 'Aún no tienes ningún PDC' : 'Sin resultados'}
          </p>
          <p className="text-sm text-slate-500">
            {pdcs.length === 0
              ? 'Crea tu primer Plan de Desarrollo Curricular en minutos.'
              : 'Ningún PDC coincide con los filtros seleccionados.'}
          </p>
          {pdcs.length === 0 && (
            <Button className="mt-4" onClick={() => navigate('/nuevo-pdc')}>
              Crear mi primer PDC
            </Button>
          )}
        </Card>
      ) : (
        <>
          {/* Escritorio: tabla */}
          <Card className="hidden overflow-x-auto md:block">
            <table className="w-full text-sm">
              <thead>
                <tr className="border-b border-border text-left text-xs uppercase tracking-wide text-slate-500">
                  <th className="px-4 py-3 font-medium">Área</th>
                  <th className="px-4 py-3 font-medium">Grado</th>
                  <th className="px-4 py-3 font-medium">Nivel</th>
                  <th className="px-4 py-3 font-medium">Trimestre</th>
                  <th className="px-4 py-3 font-medium">N° PDC</th>
                  <th className="px-4 py-3 font-medium">Fecha</th>
                  <th className="px-4 py-3 font-medium text-right">Acciones</th>
                </tr>
              </thead>
              <tbody>
                {filtrados.map((p) => (
                  <tr key={p.id} className="border-b border-border last:border-0 hover:bg-surface">
                    <td className="px-4 py-3 font-medium text-slate-800">{etiquetaAreas(p)}</td>
                    <td className="px-4 py-3 text-slate-600">{p.grado}</td>
                    <td className="px-4 py-3">
                      <Badge variant={COLOR_NIVEL[p.nivel] ?? 'gray'}>{p.nivel}</Badge>
                    </td>
                    <td className="px-4 py-3 text-slate-600">{p.trimestre}°</td>
                    <td className="px-4 py-3 text-slate-600">PDC {p.num_pdc}</td>
                    <td className="px-4 py-3 text-slate-500">
                      {new Date(p.created_at).toLocaleDateString('es-BO')}
                    </td>
                    <td className="px-4 py-3">
                      <div className="flex justify-end gap-0.5">{acciones(p)}</div>
                    </td>
                  </tr>
                ))}
              </tbody>
            </table>
          </Card>

          {/* Móvil: tarjetas */}
          <div className="space-y-3 md:hidden">
            {filtrados.map((p) => (
              <Card key={p.id} className="p-4">
                <div className="flex items-start justify-between gap-2">
                  <div>
                    <p className="font-semibold text-slate-800">{etiquetaAreas(p)}</p>
                    <p className="mt-0.5 text-xs text-slate-500">
                      {p.grado} · {p.trimestre}° trimestre · PDC {p.num_pdc}
                    </p>
                  </div>
                  <Badge variant={COLOR_NIVEL[p.nivel] ?? 'gray'}>{p.nivel}</Badge>
                </div>
                <p className="mt-1 text-xs text-slate-400">
                  {new Date(p.created_at).toLocaleDateString('es-BO')}
                </p>
                <div className="mt-3 flex flex-wrap gap-1 border-t border-border pt-3">
                  {acciones(p)}
                </div>
              </Card>
            ))}
          </div>
        </>
      )}

      {/* Generar evaluación */}
      <EvaluacionModal open={!!aEvaluar} onClose={() => setAEvaluar(null)} pdc={aEvaluar} />

      {/* Confirmación de clonado */}
      <Modal open={!!aClonar} onClose={() => setAClonar(null)} title="Clonar PDC como borrador">
        <p className="text-sm text-slate-600 mb-2">
          Vamos a abrir un PDC nuevo con la estructura de:
        </p>
        <p className="text-sm font-semibold text-slate-900 mb-3">
          {aClonar?.area} · {aClonar?.grado} · T{aClonar?.trimestre} · PDC {aClonar?.num_pdc}
        </p>
        <p className="text-xs text-slate-500 mb-4">
          Las fechas del nuevo período las pones tú. Si tenías un borrador sin guardar, se
          reemplazará.
        </p>
        <div className="flex gap-2">
          <Button variant="secondary" className="flex-1" onClick={() => setAClonar(null)}>
            Cancelar
          </Button>
          <Button className="flex-1" onClick={confirmarClonar}>
            Abrir borrador
          </Button>
        </div>
      </Modal>

      {/* Confirmación de eliminación */}
      <Modal open={!!aEliminar} onClose={() => setAEliminar(null)} title="Eliminar PDC">
        <p className="text-sm text-slate-600 mb-4">
          ¿Seguro que quieres eliminar el PDC de <strong>{aEliminar?.area}</strong> (
          {aEliminar?.grado}, {aEliminar?.trimestre}° trimestre)? Esta acción no se puede deshacer.
        </p>
        <div className="flex gap-2">
          <Button variant="secondary" className="flex-1" onClick={() => setAEliminar(null)}>
            Cancelar
          </Button>
          <Button
            variant="danger"
            className="flex-1"
            loading={eliminando}
            onClick={confirmarEliminar}
          >
            Eliminar
          </Button>
        </div>
      </Modal>
    </div>
  )
}
