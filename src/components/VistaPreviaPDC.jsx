import Modal from './ui/Modal.jsx'
import SelectorFormatoPDC from './SelectorFormatoPDC.jsx'
import Button from './ui/Button.jsx'
import { ENCABEZADOS_NIVEL } from '../constants/sep.js'
import { validarCoherenciaArea } from '../lib/coherenciaPDC.js'

/**
 * Vista previa fiel del PDC antes de descargar el .docx.
 * Renderiza exactamente la misma estructura que docxGenerator.js: cabecera del
 * nivel, datos referenciales, objetivo holístico, una tabla principal por área
 * con las 6 columnas oficiales, y la tabla de adaptaciones curriculares.
 *
 * Props:
 *  - open / onClose: control del modal
 *  - datos: { nivel, grado, trimestre, num_pdc, periodos_semana, fechas,
 *             distrito, unidad_educativa, director, maestro,
 *             objetivoHolistico, areas: [{ area, objetivoAprendizaje, semanas, criterios }] }
 *  - onConfirmar: callback "Confirmar y descargar"
 *  - advertencia: texto opcional (borrador incompleto) mostrado arriba en ámbar
 */
export default function VistaPreviaPDC({
  open,
  onClose,
  datos,
  onConfirmar,
  advertencia = '',
  formato,
  onFormato,
}) {
  if (!datos) return null
  const areas = datos.areas?.length
    ? datos.areas
    : [
        {
          area: datos.area,
          objetivoAprendizaje: datos.objetivoAprendizaje,
          semanas: datos.semanas ?? [],
          criterios: datos.criterios ?? { ser: [], saber: [], hacer: [] },
        },
      ]
  const objetivoHolistico = datos.objetivoHolistico?.trim() || ''
  // Holístico sin repetir: si todas las áreas comparten el mismo, va una vez arriba.
  const distintosHolisticos = [
    ...new Set(areas.map((a) => a.objetivoHolistico?.trim() || objetivoHolistico).filter(Boolean)),
  ]
  const holisticoUnico = distintosHolisticos.length <= 1
  // La nota de adaptaciones generales es única del plan: va en la PRIMERA área con
  // contenido (no en una área vacía agregada sin llenar).
  const areaTieneContenido = (a) =>
    Boolean(a.objetivoAprendizaje?.trim()) ||
    (a.semanas ?? []).some((s) => s?.contenido?.trim() || s?.momentos?.trim())
  const idxNotaAdapt = Math.max(0, areas.findIndex(areaTieneContenido))
  const adaptGeneral = datos.adaptaciones?.general?.trim() || ''
  const adaptSignificativas = (datos.adaptaciones?.significativas ?? []).filter(
    (e) => e && (e.contenido || e.tipo || e.adaptacion || e.criterio),
  )
  const tipoNEE = (e) => (e.tipo === 'Otro' ? e.tipoOtro || 'Otro' : e.tipo || '')

  // Revisión de coherencia (recursos↔momentos, valoración, criterios, etc.)
  const obsPorArea = areas.map((a) =>
    validarCoherenciaArea(a, { periodosSemana: datos.periodos_semana }),
  )
  const todas = obsPorArea.flat()
  const errores = todas.filter((o) => o.tipo === 'error').length
  const avisos = todas.filter((o) => o.tipo === 'aviso').length

  const filaDatos = (et1, v1, et2, v2) => (
    <tr>
      <td className="border border-slate-300 bg-blue-100 px-2 py-1.5 font-semibold w-[18%]">
        {et1}
      </td>
      <td className="border border-slate-300 px-2 py-1.5 w-[32%]">{v1 || ''}</td>
      <td className="border border-slate-300 bg-blue-100 px-2 py-1.5 font-semibold w-[18%]">
        {et2}
      </td>
      <td className="border border-slate-300 px-2 py-1.5 w-[32%]">{v2 || ''}</td>
    </tr>
  )

  return (
    <Modal open={open} onClose={onClose} title="Vista previa del PDC" size="xl">
      <div className="max-h-[75vh] overflow-y-auto -mx-1 px-1">
        <p className="text-xs text-slate-500 mb-3">
          Así se verá tu PDC en Word. Revisa antes de descargar.
        </p>

        {advertencia && (
          <div className="mb-3 rounded-xl border border-amber-300 bg-amber-50 p-3 text-sm text-amber-900">
            {advertencia}
          </div>
        )}

        {/* ── Revisión de coherencia ─────────────────────────────── */}
        <div className="mb-4 rounded-xl border border-border bg-card/60 p-3 text-sm">
          {todas.length === 0 ? (
            <p className="flex items-center gap-2 font-medium text-success">
              <span aria-hidden="true">✓</span> Sin observaciones de coherencia.
            </p>
          ) : (
            <>
              <p className="mb-2 font-medium text-slate-700">
                Revisión de coherencia:{' '}
                {errores > 0 && <span className="text-danger">{errores} a corregir</span>}
                {errores > 0 && avisos > 0 && ' · '}
                {avisos > 0 && <span className="text-amber-600">{avisos} sugerencia(s)</span>}
              </p>
              {obsPorArea.map((obs, idx) =>
                obs.length === 0 ? null : (
                  <div key={idx} className="mb-2 last:mb-0">
                    {areas.length > 1 && (
                      <p className="text-xs font-semibold text-slate-500">
                        {areas[idx].area || `Área ${idx + 1}`}
                      </p>
                    )}
                    <ul className="space-y-1">
                      {obs.map((o, i) => (
                        <li
                          key={i}
                          className={`flex items-start gap-2 ${o.tipo === 'error' ? 'text-danger' : 'text-amber-600'}`}
                        >
                          <span aria-hidden="true">{o.tipo === 'error' ? '⚠' : 'ℹ'}</span>
                          <span>{o.mensaje}</span>
                        </li>
                      ))}
                    </ul>
                  </div>
                ),
              )}
            </>
          )}
        </div>

        {/* ── Vista previa imitando el .docx ─────────────────────── */}
        <div className="bg-card border-2 border-slate-200 rounded-xl p-5 text-[12px] leading-snug text-slate-900 font-serif">
          <h2 className="text-center font-bold text-sm mb-1">
            {ENCABEZADOS_NIVEL[datos.nivel] || ''}
          </h2>
          <h3 className="text-center font-bold text-sm mb-4">
            PLAN DE DESARROLLO CURRICULAR N° {datos.num_pdc || 1}
          </h3>

          <p className="font-bold mb-2">1. Datos referenciales</p>
          <table className="w-full border-collapse mb-4 text-[11px]">
            <tbody>
              {filaDatos('Distrito', datos.distrito, 'Unidad Educativa', datos.unidad_educativa)}
              {datos.nivel !== 'Secundaria' &&
                filaDatos('Director/a', datos.director, 'Maestra/o', datos.maestro)}
              {datos.nivel === 'Secundaria' &&
                filaDatos('Maestra/o', datos.maestro, 'Área', areas[0]?.area || datos.area || '')}
              {datos.nivel !== 'Secundaria' &&
                filaDatos(
                  datos.esGlobalizado ? 'Nivel' : 'Área',
                  datos.esGlobalizado
                    ? 'Inicial en Familia Comunitaria'
                    : areas.length === 1
                      ? areas[0]?.area || ''
                      : `${areas.length} áreas`,
                  'Grado y paralelo',
                  datos.grado,
                )}
              {filaDatos(
                'Trimestre',
                datos.trimestre ? `${datos.trimestre}° Trimestre` : '',
                'Carga horaria',
                datos.periodos_semana ? `${datos.periodos_semana} períodos/semana` : '',
              )}
              <tr>
                <td className="border border-slate-300 bg-blue-100 px-2 py-1.5 font-semibold">
                  Período
                </td>
                <td
                  className="border border-slate-300 px-2 py-1.5"
                  colSpan={datos.esGlobalizado ? 1 : 3}
                >
                  Del: {datos.fecha_inicio || '___________'} &nbsp;&nbsp; Al:{' '}
                  {datos.fecha_fin || '___________'}
                </td>
                {datos.esGlobalizado && (
                  <>
                    <td className="border border-slate-300 bg-blue-100 px-2 py-1.5 font-semibold">
                      {String(datos.campos || '').includes(' / ') ? 'Campos' : 'Campo'}
                    </td>
                    <td className="border border-slate-300 px-2 py-1.5">{datos.campos || ''}</td>
                  </>
                )}
              </tr>
            </tbody>
          </table>

          <p className="font-bold mb-1">2. Desarrollo</p>

          {(holisticoUnico || datos.esGlobalizado) && (
            <>
              <p className="font-semibold mb-1">
                Objetivo holístico{datos.nivel === 'Inicial' ? ' de nivel' : ''}
              </p>
              <p className="mb-3 text-justify whitespace-pre-line">
                {distintosHolisticos[0] || objetivoHolistico}
              </p>
              {datos.esGlobalizado && datos.objetivoPeriodo?.trim() && (
                <>
                  <p className="font-semibold mb-1">Objetivo del periodo</p>
                  <p className="mb-3 text-justify whitespace-pre-line">{datos.objetivoPeriodo}</p>
                </>
              )}
            </>
          )}

          {datos.esGlobalizado ? (
            <TablaGlobalizado
              semanas={datos.semanasGlobalizado ?? []}
              campos={datos.camposGlobalizado ?? ''}
              general={adaptGeneral}
            />
          ) : (
            areas.map((a, idx) => (
              <div key={idx} className="mb-5">
                {areas.length > 1 && (
                  <p className="font-bold mb-2 text-blue-900">
                    Área de saberes y conocimientos: {a.area || `Área ${idx + 1}`}
                  </p>
                )}
                {!holisticoUnico && (
                  <>
                    <p className="font-semibold mb-1">Objetivo holístico</p>
                    <p className="mb-3 text-justify whitespace-pre-line">
                      {a.objetivoHolistico?.trim() || objetivoHolistico}
                    </p>
                  </>
                )}
                <TablaPrincipal
                  area={a}
                  general={adaptGeneral}
                  incluirAdaptacion={idx === idxNotaAdapt}
                />
              </div>
            ))
          )}

          <p className="font-bold text-center bg-blue-900 text-white py-1.5 rounded-t-md text-[11px]">
            ADAPTACIONES CURRICULARES SIGNIFICATIVAS
          </p>
          <table className="w-full border-collapse text-[10px]">
            <thead>
              <tr>
                <th className="border border-slate-300 bg-blue-100 px-1.5 py-1 w-[22%]">
                  CONTENIDO
                </th>
                <th className="border border-slate-300 bg-blue-100 px-1.5 py-1 w-[24%]">
                  Discapacidad/TEA/talento/otros
                </th>
                <th className="border border-slate-300 bg-blue-100 px-1.5 py-1">Adaptación</th>
                <th className="border border-slate-300 bg-blue-100 px-1.5 py-1 w-[22%]">
                  Criterio de evaluación
                </th>
              </tr>
            </thead>
            <tbody>
              {adaptSignificativas.length > 0
                ? adaptSignificativas.map((e, i) => (
                    <tr key={i} className="align-top">
                      <td className="border border-slate-300 px-1.5 py-2 whitespace-pre-line">
                        {e.contenido}
                      </td>
                      <td className="border border-slate-300 px-1.5 py-2 whitespace-pre-line">
                        <span className="font-semibold">Estudiante {i + 1}:</span> {tipoNEE(e)}
                      </td>
                      <td className="border border-slate-300 px-1.5 py-2 whitespace-pre-line">
                        {e.adaptacion}
                      </td>
                      <td className="border border-slate-300 px-1.5 py-2 whitespace-pre-line">
                        {e.criterio}
                      </td>
                    </tr>
                  ))
                : [1, 2].map((n) => (
                    <tr key={n}>
                      <td className="border border-slate-300 px-1.5 py-3"></td>
                      <td className="border border-slate-300 px-1.5 py-3">Estudiante {n}:</td>
                      <td className="border border-slate-300 px-1.5 py-3"></td>
                      <td className="border border-slate-300 px-1.5 py-3"></td>
                    </tr>
                  ))}
            </tbody>
          </table>
        </div>
      </div>

      <div className="space-y-3 border-t border-border pt-4 mt-4">
        {/* El formato se elige aquí y no en el paso de datos: la pregunta sólo
            tiene sentido cuando el maestro ya ve su plan armado. */}
        {onFormato && (
          <SelectorFormatoPDC nivel={datos.nivel} valor={formato} onCambiar={onFormato} />
        )}
        <div className="flex flex-wrap justify-end gap-2">
          <Button variant="secondary" onClick={onClose}>
            ← Volver al editor
          </Button>
          <Button onClick={onConfirmar}>⬇️ Descargar .docx</Button>
        </div>
      </div>
    </Modal>
  )
}

function TablaPrincipal({ area, general, incluirAdaptacion = true }) {
  const sem = area.semanas ?? []
  const criterios = area.criterios ?? { ser: [], saber: [], hacer: [] }
  const objetivo = area.objetivoAprendizaje || ''

  const renderCriterios = () => {
    const bloque = (titulo, items) =>
      items?.length ? (
        <div key={titulo} className="mb-1.5">
          <p className="font-semibold">{titulo}:</p>
          {items.map((c, i) => (
            <p key={i} className="pl-2">
              {i + 1}. {c}
            </p>
          ))}
        </div>
      ) : null
    return (
      <>
        {bloque('SER', criterios.ser)}
        {bloque('SABER', criterios.saber)}
        {bloque('HACER', criterios.hacer)}
      </>
    )
  }

  return (
    <table className="w-full border-collapse text-[10px] table-fixed">
      <thead>
        <tr>
          <th className="border border-slate-300 bg-blue-900 text-white px-1.5 py-1 w-[14%]">
            Objetivo de aprendizaje
          </th>
          <th className="border border-slate-300 bg-blue-900 text-white px-1.5 py-1 w-[16%]">
            Contenidos
          </th>
          <th className="border border-slate-300 bg-blue-900 text-white px-1.5 py-1 w-[30%]">
            Momentos del proceso formativo
          </th>
          <th className="border border-slate-300 bg-blue-900 text-white px-1.5 py-1 w-[17%]">
            Recursos
          </th>
          <th className="border border-slate-300 bg-blue-900 text-white px-1.5 py-1 w-[6%]">
            Períodos
          </th>
          <th className="border border-slate-300 bg-blue-900 text-white px-1.5 py-1 w-[17%]">
            Criterios de evaluación
          </th>
        </tr>
      </thead>
      <tbody>
        {[0, 1, 2, 3].map((i) => {
          const s = sem[i] || { contenido: '', momentos: '', recursos: '', periodos: '' }
          return (
            <tr key={i} className="align-top">
              {i === 0 && (
                <td
                  className="border border-slate-300 px-1.5 py-1.5 text-justify whitespace-pre-line"
                  rowSpan={4}
                >
                  {objetivo}
                </td>
              )}
              <td className="border border-slate-300 px-1.5 py-1.5 whitespace-pre-line">
                <p className="font-bold italic">Semana {i + 1}</p>
                {s.contenido}
              </td>
              <td className="border border-slate-300 px-1.5 py-1.5 whitespace-pre-line">
                {s.momentos}
              </td>
              <td className="border border-slate-300 px-1.5 py-1.5 whitespace-pre-line">
                {s.recursos}
              </td>
              <td className="border border-slate-300 px-1.5 py-1.5 text-center align-middle">
                {s.periodos}
              </td>
              {i === 0 && (
                <td className="border border-slate-300 px-1.5 py-1.5" rowSpan={4}>
                  {renderCriterios()}
                </td>
              )}
            </tr>
          )
        })}
        {incluirAdaptacion && (
          <tr>
            <td
              className="border border-slate-300 bg-slate-100 px-1.5 py-1.5 font-semibold"
              colSpan={6}
            >
              Adaptaciones curriculares:{' '}
              <span className="font-normal italic">
                (Estudiantes con dificultades en el aprendizaje generales y específicos, ritmos
                distintos y otros)
              </span>
              {general && (
                <span className="block font-normal not-italic mt-1 whitespace-pre-line">
                  {general}
                </span>
              )}
            </td>
          </tr>
        )}
      </tbody>
    </table>
  )
}

// Tabla de desarrollo GLOBALIZADO (Inicial): una fila por semana con su rótulo
// (campo o componente), la primera columna agrupa los campos con rowSpan, y los
// criterios son cualitativos (sin puntajes).
function TablaGlobalizado({ semanas, campos = '', general }) {
  const n = semanas.length || 1
  const criteriosDe = (c) => {
    const bloque = (titulo, items) =>
      items?.length ? (
        <div key={titulo} className="mb-1.5">
          <p className="font-semibold">{titulo}:</p>
          {items.map((x, i) => (
            <p key={i} className="pl-2">
              {i + 1}. {x}
            </p>
          ))}
        </div>
      ) : null
    return (
      <>
        {bloque('SER', c?.ser)}
        {bloque('SABER', c?.saber)}
        {bloque('HACER', c?.hacer)}
      </>
    )
  }

  return (
    <table className="w-full border-collapse text-[10px] table-fixed mb-5">
      <thead>
        <tr>
          <th className="border border-slate-300 bg-blue-900 text-white px-1.5 py-1 w-[22%]">
            Campos y sus áreas de saberes y conocimientos
          </th>
          <th className="border border-slate-300 bg-blue-900 text-white px-1.5 py-1 w-[17%]">
            Perfiles de salida
          </th>
          <th className="border border-slate-300 bg-blue-900 text-white px-1.5 py-1 w-[32%]">
            Momentos del proceso formativo
          </th>
          <th className="border border-slate-300 bg-blue-900 text-white px-1.5 py-1 w-[14%]">
            Recursos
          </th>
          <th className="border border-slate-300 bg-blue-900 text-white px-1.5 py-1 w-[15%]">
            Criterios de evaluación
          </th>
        </tr>
      </thead>
      <tbody>
        {semanas.map((s, i) => (
          <tr key={i} className="align-top">
            {i === 0 && (
              <td
                className="border border-slate-300 px-1.5 py-1.5 whitespace-pre-line"
                rowSpan={n}
              >
                {campos}
              </td>
            )}
            <td className="border border-slate-300 px-1.5 py-1.5 whitespace-pre-line">
              {s.perfil}
            </td>
            <td className="border border-slate-300 px-1.5 py-1.5 whitespace-pre-line">
              <p className="font-bold">
                Semana {i + 1} · {s.rotulo}
              </p>
              {s.momentos}
            </td>
            <td className="border border-slate-300 px-1.5 py-1.5 whitespace-pre-line">
              {s.recursos}
            </td>
            <td className="border border-slate-300 px-1.5 py-1.5">{criteriosDe(s.criterios)}</td>
          </tr>
        ))}
        <tr>
          <td
            className="border border-slate-300 bg-slate-100 px-1.5 py-1.5 font-semibold"
            colSpan={5}
          >
            Adaptaciones curriculares:{' '}
            <span className="font-normal italic">
              (Estudiantes con dificultades en el aprendizaje generales y específicos, ritmos
              distintos y otros)
            </span>
            {general && (
              <span className="block font-normal not-italic mt-1 whitespace-pre-line">
                {general}
              </span>
            )}
          </td>
        </tr>
      </tbody>
    </table>
  )
}
