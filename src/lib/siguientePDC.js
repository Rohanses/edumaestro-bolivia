import { DESTINO_OTRO } from './pdcsDelCuaderno.js'
import { NUMEROS_PDC, TRIMESTRES } from '../constants/sep.js'
import {
  esCeaTecnica,
  esPlanSemestral,
  moduloSiguiente,
  romanoDelModulo,
  textoSemestre,
} from './ceaSemestral.js'
import {
  esCeaHumanistica,
  moduloHumanistica,
  moduloSiguienteHumanistica,
  rotuloDocumento,
} from './ceaHumanistica.js'

/**
 * «Siguiente PDC»: el PDC que viene después de uno ya hecho.
 *
 * POR QUÉ. Un trimestre pide tres PDC por área, pero de 407 maestros que
 * hicieron uno sólo 157 hicieron un segundo y 49 un tercero (2026-09-13). El
 * segundo PDC obligaba a repetir todo el paso 1 —nivel, áreas, grado, unidad
 * educativa, director, formato— para cambiar sólo el número.
 *
 * QUÉ SE COPIA Y QUÉ NO. Se copia lo que no cambia de un PDC al siguiente: los
 * datos del documento, las áreas, las adaptaciones (los estudiantes son los
 * mismos), el formato y la hoja. NO se copian los temas, los objetivos ni las
 * semanas: el siguiente PDC trae otros temas (`ventanaDelPdc` los elige por el
 * número) y copiarlos entregaría el mismo plan con otro número. Para eso ya
 * está «Clonar».
 */

/** Los niveles cuyo PDC se arma en NuevoPDC. Los de formato propio tienen su editor. */
const NIVELES_REGULARES = ['Inicial', 'Primaria', 'Secundaria', 'BTH', 'CEA']

export const admiteSiguiente = (pdc) =>
  NIVELES_REGULARES.includes(pdc?.nivel) ||
  (pdc?.nivel === 'Multigrado' && Boolean(pdc?.pdc_areas?.multigrado))

/** Dónde vive el borrador de cada editor y a qué página lleva. */
export const BORRADOR_MULTIGRADO = 'edumaestro:borrador-pdc-multigrado'
export const rutaDelBorrador = (b) =>
  b?.tipo === 'multigrado' ? '/nuevo-pdc-multigrado' : '/nuevo-pdc'
export const claveDelBorrador = (b) =>
  b?.tipo === 'multigrado' ? BORRADOR_MULTIGRADO : 'edumaestro:borrador-pdc'

/**
 * El siguiente PDC multigrado (05-10-2026): los mismos años, áreas, matrícula,
 * forma de presentar los años, eje de diferenciación, datos de la unidad y
 * adaptaciones. El núcleo común NO se copia: cada PDC parte de otra
 * experiencia de la comunidad, y copiarlo entregaría el mismo plan.
 */
export function siguienteMultigrado(m, siguiente) {
  if (!m || !siguiente) return null
  return {
    tipo: 'multigrado',
    datos: {
      nivel: 'Multigrado',
      anios: m.anios ?? [],
      matricula: m.matricula ?? {},
      areas_iniciales: m.areas_iniciales ?? (m.areas ?? []).map((a) => a.area),
      modo_agrupamiento: m.modo_agrupamiento ?? 'anio',
      ...siguiente,
      fecha_inicio: '',
      fecha_fin: '',
      distrito: m.distrito ?? '',
      unidad_educativa: m.unidad_educativa ?? '',
      maestro: m.maestro ?? '',
      director: m.director ?? '',
      curriculo_regionalizado: m.curriculo_regionalizado ?? '',
      lenguas: m.lenguas ?? '',
    },
    pdc: {
      nucleo: '',
      productoComun: '',
      objetivoHolistico: m.objetivoHolistico ?? '',
      eje: m.eje,
      areas: [],
      porColumna: {},
      adaptaciones: m.adaptaciones ?? { general: '', significativas: [] },
    },
    orientacion: m.orientacion ?? 'horizontal',
    siguienteDe: { num_pdc: Number(m.num_pdc) || 1, trimestre: Number(m.trimestre) || 1 },
    ts: Date.now(),
  }
}

/**
 * El número y el trimestre que siguen. Después del último PDC del trimestre se
 * pasa al primero del siguiente; después del último del año no hay siguiente.
 * Cuántos PDC entran en un trimestre lo decide cada unidad educativa, así que
 * es sólo la propuesta: el maestro la ve en el paso 1 y la puede cambiar.
 */
export function numeroSiguiente({ trimestre, num_pdc }) {
  const t = Number(trimestre) || 1
  const n = Number(num_pdc) || 1
  const ultimoNumero = NUMEROS_PDC[NUMEROS_PDC.length - 1]
  if (n < ultimoNumero) return { trimestre: t, num_pdc: n + 1 }
  const ultimoTrimestre = TRIMESTRES[TRIMESTRES.length - 1]
  if (t < ultimoTrimestre) return { trimestre: t + 1, num_pdc: NUMEROS_PDC[0] }
  return null
}

/**
 * Lo que sigue según cómo se planifica: en CEA por módulos (técnica y
 * humanística), el módulo siguiente; en lo demás, el N° y el trimestre.
 */
export const periodoSiguiente = (p) =>
  esCeaTecnica(p)
    ? moduloSiguiente(p)
    : esCeaHumanistica(p)
      ? moduloSiguienteHumanistica(p)
      : numeroSiguiente(p)

/** Las áreas de un PDC guardado, en su orden. */
const areasDe = (p) => {
  const lista = Array.isArray(p.pdc_areas) ? p.pdc_areas.map((a) => a?.area).filter(Boolean) : []
  return lista.length > 0 ? lista : [p.area].filter(Boolean)
}

/**
 * El borrador del siguiente PDC a partir de uno GUARDADO (fila de `pdcs`), en el
 * formato que restaura NuevoPDC. `null` si no hay siguiente o el nivel no aplica.
 * `paraCuaderno`: lo pide el cuaderno, y entonces es suyo.
 */
export function borradorSiguiente(p, { paraCuaderno = false } = {}) {
  if (!admiteSiguiente(p) || esPlanSemestral(p)) return null
  const siguiente = periodoSiguiente(p)
  if (!siguiente) return null
  if (p.nivel === 'Multigrado') return siguienteMultigrado(p.pdc_areas.multigrado, siguiente)
  return {
    datos: {
      nivel: p.nivel,
      areas_iniciales: areasDe(p),
      grado: p.grado || '',
      ...siguiente,
      periodos_semana: Number(p.periodos_semana) || 4,
      // Las fechas son de otro período: las pone el maestro.
      fecha_inicio: '',
      fecha_fin: '',
      distrito: p.distrito || '',
      unidad_educativa: p.unidad_educativa || '',
      director: p.director || '',
      maestro: p.maestro || '',
      // Desde Mis PDC o el Inicio es libre y no entra al cuaderno, aunque el
      // anterior fuera suyo. Para el cuaderno, el que sigue se arma desde el
      // cuaderno (`paraCuaderno`), con la misma calidad (dueño, 30-12-2026:
      // «que solo se arme para el cuaderno desde el cuaderno y con la misma
      // cualidad»; lib/pdcsDelCuaderno.js).
      destino: paraCuaderno ? 'mios' : DESTINO_OTRO,
      // CEA técnico: el semestre y el módulo van escritos en el documento.
      ...(esCeaTecnica(p)
        ? {
            semestre: textoSemestre(siguiente.trimestre),
            modulo_numero: `MÓDULO ${romanoDelModulo(p.grado, siguiente.num_pdc)}`,
          }
        : esCeaHumanistica(p)
          ? {
              semestre: textoSemestre(siguiente.trimestre),
              modulo_numero: rotuloDocumento(
                moduloHumanistica(areasDe(p)[0], p.grado, siguiente.num_pdc),
              ),
            }
          : {}),
    },
    // Sin áreas armadas: al entrar al editor se crean con su objetivo por
    // defecto y se pregunta con qué temas armar el plan.
    pdc: { areas: [], adaptaciones: p.adaptaciones ?? { general: '', significativas: [] } },
    formato: p.formato_salida?.id ?? null,
    orientacion: p.formato_salida?.orientacion ?? 'vertical',
    siguienteDe: { num_pdc: Number(p.num_pdc) || 1, trimestre: Number(p.trimestre) || 1 },
    ts: Date.now(),
  }
}
