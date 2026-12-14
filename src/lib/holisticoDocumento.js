import { OBJETIVOS_HOLISTICOS } from '../constants/sep.js'

/**
 * Qué objetivos holísticos imprime el PDC y con qué rótulo.
 *
 * Las plantillas oficiales del PDC 2026 (Inicial, Primaria y Secundaria) abren
 * «2. Desarrollo» con el «Objetivo holístico de nivel», un texto fijo del
 * Ministerio, y no traen un holístico por área. El dueño decidió (2026-12-12)
 * seguir la plantilla —el de nivel arriba, tal cual— y conservar debajo el
 * holístico del área que arma la app, rotulado aparte, porque es el que ayuda al
 * maestro a aterrizar el tema.
 *
 * Devuelve:
 *  - deNivel: { rotulo, texto } — siempre arriba.
 *  - delAreaUnico: { rotulo, texto } | null — si todas las áreas comparten uno, una vez arriba.
 *  - delArea(area): { rotulo, texto } | null — el de cada área cuando difieren.
 *
 * Para un nivel sin texto oficial se cae al comportamiento anterior: un solo
 * «Objetivo holístico» con lo que traiga el plan.
 */
export function holisticosDelDocumento({ nivel, objetivoHolistico, areas = [] }) {
  const oficial = (OBJETIVOS_HOLISTICOS[nivel] ?? '').trim()
  const general = (objetivoHolistico ?? '').trim()
  const lista = areas.length ? areas : [{}]

  if (!oficial) {
    const textos = [
      ...new Set(lista.map((a) => a.objetivoHolistico?.trim() || general).filter(Boolean)),
    ]
    const unico = textos.length <= 1
    const rotulo = 'Objetivo holístico'
    return {
      deNivel: unico && textos[0] ? { rotulo, texto: textos[0] } : null,
      delAreaUnico: null,
      delArea: (a) => (unico ? null : { rotulo, texto: a.objetivoHolistico?.trim() || general }),
    }
  }

  const igualAlOficial = (t) => t.replace(/\s+/g, ' ') === oficial.replace(/\s+/g, ' ')
  const textoDe = (a) => {
    const t = a.objetivoHolistico?.trim() || general
    return t && !igualAlOficial(t) ? t : ''
  }
  const textos = [...new Set(lista.map(textoDe))]
  const unico = textos.length <= 1
  const rotulo = 'Objetivo holístico del área'
  return {
    deNivel: { rotulo: 'Objetivo holístico de nivel', texto: oficial },
    delAreaUnico: unico && textos[0] ? { rotulo, texto: textos[0] } : null,
    delArea: (a) => {
      if (unico) return null
      const t = textoDe(a)
      return t ? { rotulo, texto: t } : null
    },
  }
}
