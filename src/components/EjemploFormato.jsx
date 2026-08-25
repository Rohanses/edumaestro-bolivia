import Modal from './ui/Modal.jsx'
import Button from './ui/Button.jsx'
import { FORMATOS_PDC } from '../constants/formatosPDC.js'
import { TablaPrincipal } from './VistaPreviaPDC.jsx'

/**
 * El formato, en grande y con contenido de ejemplo.
 *
 * Por qué existe: la miniatura del selector cabe en una tarjeta, y ahí las
 * columnas son barritas de pocos píxeles que no se leen. El maestro elegía a
 * ciegas entre A y B.
 *
 * Dibuja la MISMA `TablaPrincipal` que la vista previa y que el .docx, con las
 * columnas y anchos de `FORMATOS_PDC`: un ejemplo que se desfase del documento
 * sería peor que no tener ejemplo. Lo que cambia respecto al papel es sólo el
 * tamaño de la letra —para que se lea en pantalla— y el largo de los textos.
 *
 * La caja tiene alto máximo y scroll propio: sin eso la tabla estiraba el modal
 * más allá de la ventana y el botón de cerrar quedaba fuera de la pantalla, sin
 * forma de volver.
 *
 * El contenido es fijo e igual para todo el mundo: no consulta el catálogo ni
 * gasta créditos.
 */

// Textos cortos a propósito: aquí se viene a ver QUÉ COLUMNAS trae el documento,
// no a leer un plan. Con los textos largos de un PDC real la tabla se volvía una
// pared ilegible.
const AREA_EJEMPLO = {
  area: 'Área de ejemplo',
  objetivoAprendizaje:
    'Analizamos las unidades de medida desde situaciones de la vida comunitaria, para resolver problemas de nuestro entorno.',
  semanas: [1, 2, 3, 4].map((n) => ({
    contenido: `Tema ${n} elegido del catálogo`,
    momentos:
      'PRÁCTICA: medimos el aula con pasos.\nTEORÍA: comparamos con el texto.\nVALORACIÓN: ¿para qué sirve medir?\nPRODUCCIÓN: hacemos el plano.',
    recursos: 'Cinta métrica, papelógrafos',
    periodos: '4',
  })),
  criterios: {
    ser: ['Asume con responsabilidad el trabajo en equipo'],
    saber: ['Explica las unidades de medida'],
    hacer: ['Elabora el plano a escala'],
  },
  perfilSalida:
    '• Resuelve problemas de su entorno aplicando las unidades de medida\n• Elabora representaciones a escala de espacios de su comunidad',
}

export default function EjemploFormato({ formatoId, open, onClose, onElegir }) {
  const formato = FORMATOS_PDC[formatoId]
  if (!formato) return null

  return (
    <Modal
      open={open}
      onClose={onClose}
      title={`Formato ${formato.letra} · ${formato.nombre}`}
      size="xl"
    >
      <p className="mb-1 text-sm text-slate-600">{formato.resumen}</p>
      <p className="mb-3 text-xs text-slate-500">
        Estas son exactamente las columnas que tendrá tu documento de Word. Los textos son de
        ejemplo y la letra va más grande que en el papel, para que se lea en pantalla.
      </p>

      <div className="max-h-[55vh] overflow-auto rounded-xl bg-slate-300/40 p-3">
        <div className="min-w-[760px] bg-white p-4 font-serif text-[13px] leading-snug text-[#0f172a] shadow">
          {formatoId === 'globalizado' ? (
            <p className="p-4 text-center text-sm text-slate-500">
              Este formato usa la tabla oficial de Inicial: una fila por semana, con los campos
              agrupados en la primera columna. Lo verás completo en la vista previa.
            </p>
          ) : (
            <TablaPrincipal
              area={AREA_EJEMPLO}
              formatoId={formatoId}
              general=""
              incluirAdaptacion={false}
              legible
            />
          )}
        </div>
      </div>

      <div className="mt-4 flex flex-wrap justify-end gap-2 border-t border-border pt-4">
        <Button variant="secondary" onClick={onClose}>
          Cerrar
        </Button>
        {onElegir && <Button onClick={onElegir}>Usar este formato</Button>}
      </div>
    </Modal>
  )
}
