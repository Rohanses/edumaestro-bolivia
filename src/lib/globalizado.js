// ─────────────────────────────────────────────────────────────────────────────
// Salida GLOBALIZADA de Inicial (formato oficial). No hay editor ni modo aparte:
// se reutiliza el editor de campos/temas normal (panel de materias + autocompletar) y
// AQUÍ se transforma lo elegido (pdc.areas) en las filas de la tabla oficial de 5
// columnas: Campos y áreas · Perfiles de salida · Momentos · Recursos · Criterios.
//
// Regla de armado de las 4 semanas (decisión del usuario 2026-08-09):
//   · 1 campo   → 4 semanas con sus 1–4 temas (como el modo por área de siempre).
//   · 2–4 campos → 1 semana por campo (su primer tema/secuencia); N campos = N filas.
//
// Evaluación de Inicial = CUALITATIVA (criterios SER/SABER/HACER como descriptores,
// sin puntajes; RM 0001/2026). Perfiles de salida: pendiente de cargar del documento
// oficial que enviará el usuario (por ahora quedan en blanco, se llenan a mano).
// ─────────────────────────────────────────────────────────────────────────────

import { AREAS_POR_NIVEL, OBJETIVOS_HOLISTICOS } from '../constants/sep.js'
import {
  CAMPO_A_COMPONENTE,
  COMPONENTE_NOMBRE,
  PERFILES_INICIAL,
} from '../constants/perfilesInicial.js'
import { semanaAFormato } from './pdcFormato.js'

/** Los 4 campos de Inicial (orden curricular). */
export const CAMPOS_INICIAL = AREAS_POR_NIVEL.Inicial

/**
 * Perfil de salida para la semana de un campo: mapea el campo a su componente de
 * desarrollo más afín y devuelve sus perfiles de salida oficiales del año de
 * escolaridad (1°/2°), rotulados con el nombre del componente. Vacío si no aplica.
 */
export function perfilDeSalida(campo, grado) {
  const componente = CAMPO_A_COMPONENTE[campo]
  if (!componente) return ''
  const porGrado = PERFILES_INICIAL[grado] ?? PERFILES_INICIAL['1°']
  const bullets = porGrado?.[componente] ?? []
  if (!bullets.length) return ''
  return `${COMPONENTE_NOMBRE[componente]}:\n${bullets.map((b) => `• ${b}`).join('\n')}`
}

const agruparCriterios = (criteriosSec = []) => ({
  ser: criteriosSec.filter((c) => c.dimension === 'SER').map((c) => c.texto),
  saber: criteriosSec.filter((c) => c.dimension === 'SABER').map((c) => c.texto),
  hacer: criteriosSec.filter((c) => c.dimension === 'HACER').map((c) => c.texto),
})

/** Convierte (campo, semana del editor) en una fila de la tabla oficial. */
function filaDeSemana(campo, semana, grado) {
  const plano = semanaAFormato(semana ?? {})
  return {
    campo,
    rotulo: campo,
    perfil: perfilDeSalida(campo, grado),
    ...plano, // contenido, momentos, recursos, periodos
    criterios: agruparCriterios(semana?.secuencia?.criterios ?? []),
  }
}

/**
 * Arma las filas de la tabla globalizada a partir de los campos/temas elegidos.
 * @param areas  pdc.areas = [{ area, objetivo, objetivoHolistico, temas, semanas:[{contenido, secuencia, periodos}] }]
 * @param grado  para el perfil de salida (cuando se cargue del documento)
 */
export function construirSemanasGlobalizado(areas = [], grado) {
  const filas = []
  if (areas.length === 1) {
    // 1 campo → sus 4 semanas (con 1–4 temas).
    const a = areas[0]
    ;(a.semanas ?? []).forEach((s) => filas.push(filaDeSemana(a.area, s, grado)))
  } else {
    // 2–4 campos → 1 semana por campo (la primera con secuencia, o la primera).
    areas.forEach((a) => {
      const s = (a.semanas ?? []).find((x) => x.secuencia) ?? (a.semanas ?? [])[0] ?? null
      filas.push(filaDeSemana(a.area, s, grado))
    })
  }
  return filas
}

/**
 * Texto de la 1.ª columna ("Campos y sus áreas de saberes y conocimientos"): cada
 * campo una vez (en mayúsculas) seguido de sus temas, sin repetir.
 */
export function resumenCampos(filas = []) {
  const lineas = []
  const camposVistos = new Set()
  const temasVistos = new Set()
  for (const f of filas) {
    if (f.campo && !camposVistos.has(f.campo)) {
      camposVistos.add(f.campo)
      lineas.push(String(f.campo).toUpperCase())
    }
    if (f.contenido && !temasVistos.has(f.contenido)) {
      temasVistos.add(f.contenido)
      lineas.push(f.contenido)
    }
  }
  return lineas.join('\n')
}

/** Objetivos integrados del PDC de Inicial (holístico de nivel + del periodo). */
export function objetivosGlobalizado(areas = []) {
  const holistico =
    areas.map((a) => a.objetivoHolistico?.trim()).find(Boolean) || OBJETIVOS_HOLISTICOS.Inicial || ''
  const periodo = areas.map((a) => a.objetivo?.texto?.trim()).find(Boolean) || ''
  return { holistico, periodo }
}
