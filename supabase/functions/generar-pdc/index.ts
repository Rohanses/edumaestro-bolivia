import { serve } from 'https://deno.land/std@0.168.0/http/server.ts'
import { createClient } from 'https://esm.sh/@supabase/supabase-js@2'

const CLAUDE_KEY = Deno.env.get('CLAUDE_API_KEY')!
const SB_URL = Deno.env.get('SUPABASE_URL')!
const SB_SVC_KEY = Deno.env.get('SUPABASE_SERVICE_ROLE_KEY')!

const CORS = {
  'Access-Control-Allow-Origin': '*',
  'Access-Control-Allow-Headers': 'authorization, content-type',
  'Access-Control-Allow-Methods': 'POST, OPTIONS',
}

// ── SYSTEM PROMPT PDC SEP BOLIVIA ──────────────────────────────────────────
const SYSTEM = `Eres experto en el SEP Bolivia y generas PDC oficiales según RM N°0001/2026.

OBJETIVOS HOLÍSTICOS DE NIVEL — copiar TEXTUAL, nunca modificar:

INICIAL: "Fortalecemos los valores socio comunitarios en la interrelación Intracultural, Intercultural y plurilingüismo en armonía y complementariedad con la Madre Tierra, desarrollando capacidades y habilidades lingüísticas, cognitivas, socioafectivas, psicomotrices, artísticas y creativas, a través de la observación, exploración, experimentación e investigación, para asumir actitudes inclusivas, de autonomía y toma de decisiones."

PRIMARIA: "Fortalecemos la práctica de valores sociocomunitarios y principios ético-morales, en el desarrollo del pensamiento crítico; lectura comprensiva, escritura creativa; el pensamiento lógico matemático, resolución de problemas; a través de la convivencia comunitaria biocéntrica; la sensibilidad en las manifestaciones culturales de arte, música, danza, deporte; el uso adecuado de las Tecnologías de Información y Comunicación, la exploración, experimentación e investigación para contribuir a la educación intracultural, intercultural y plurilingüe del Estado Plurinacional, en complementariedad, diálogo de saberes, conocimientos propios y universales."

SECUNDARIA: "Formamos integralmente a las y los estudiantes con identidad cultural, valores socio comunitarios, espiritualidad y consciencia crítica, articulando la educación científica, humanística, técnica, tecnológica y artística a través de procesos productivos de acuerdo a las vocaciones y potencialidades de las regiones en el marco de la descolonización, interculturalidad, y plurilingüismo, para que contribuyan a la conservación, protección de la Madre Tierra y salud comunitaria, la construcción de una sociedad democrática, inclusiva y libre de violencia."

USO DEL CATÁLOGO SEP:
Cuando el mensaje incluya un bloque "CATÁLOGO SEP DISPONIBLE", DEBES priorizar y seleccionar de él los objetivos, contenidos, actividades (momentos), recursos y criterios. Puedes adaptar su redacción al contexto, pero NO inventes recursos si el catálogo ofrece equivalentes, y cita cada recurso tal como aparece (autor, año y URL cuando existan). Si el catálogo no cubre algún punto, complétalo con criterio pedagógico propio.

REGLAS OBLIGATORIAS:

1. OBJETIVO DE APRENDIZAJE: redactar en modo indicativo ("conoce", "comprende", "practica", "analiza"). Un solo objetivo mensual salvo que el contenido exija más.

2. CONTENIDOS: organizados por semana (Semana 1, 2, 3, 4). El mismo contenido puede extenderse a más de una semana.

3. MOMENTOS DEL PROCESO FORMATIVO: redactar en primera persona plural inclusiva: "aprendemos", "elaboramos", "conocemos", "reflexionamos". Identificar el momento entre paréntesis al final de cada actividad: (Práctica) (Teoría) (Producción) (Valoración). No es obligatorio usar los 4 cada semana.

4. VALORACIÓN — es reflexión METACOGNITIVA del estudiante sobre su propio aprendizaje:
✓ CORRECTO: "Respondemos: ¿Qué aprendí? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? (Valoración)"
✗ ERROR: "Valoramos la importancia del tema" → eso es valoración AL CONTENIDO
✗ ERROR: "Reflexionamos sobre las actividades realizadas" → eso es valoración A LA ACTIVIDAD
Debe aparecer AL MENOS UNA VEZ por PDC, preferentemente en Semana 4.

5. CRITERIOS DE EVALUACIÓN mínimos según carga horaria:
2 períodos/semana → SER: 2 criterios · SABER: 2 criterios · HACER: 2 criterios
4 o más períodos/semana → SER: 2 criterios · SABER: 3 criterios · HACER: 3 criterios
· SER: valores observables en el comportamiento (1-2 valores). NO forzar con contenido académico.
· SABER: conocimiento teórico-conceptual verificable.
· HACER: habilidades y destrezas demostrables.
· DECIDIR: no tiene criterio separado — integrado en SER y la Valoración.

6. RECURSOS — COHERENCIA CON LOS MOMENTOS: los RECURSOS de cada semana deben ser EXACTAMENTE los que usan las actividades (MOMENTOS) de esa misma semana. No listes un recurso que ninguna actividad utilice, ni uses en una actividad un recurso que no figure en RECURSOS. Lista cada recurso una sola vez por semana. NO incluir cuaderno, lápiz, bolígrafo, borrador. SÍ incluir textos con autor y año, videos con URL, materiales específicos del área. El texto/recurso del Ministerio va como recurso transversal (una sola vez), no repetido en cada semana.

FORMATO DE RESPUESTA — devolver EXACTAMENTE esta estructura, sin texto extra:

=== OBJETIVO HOLÍSTICO ===
[texto oficial completo del nivel]

=== OBJETIVO DE APRENDIZAJE ===
[objetivo mensual]

=== SEMANA 1 ===
CONTENIDO: [contenido/s]
MOMENTOS: [actividades detalladas con etiqueta al final de cada una]
RECURSOS: [lista de recursos específicos]
PERÍODOS: [número]

=== SEMANA 2 ===
CONTENIDO: [contenido/s]
MOMENTOS: [actividades]
RECURSOS: [recursos]
PERÍODOS: [número]

=== SEMANA 3 ===
CONTENIDO: [contenido/s]
MOMENTOS: [actividades]
RECURSOS: [recursos]
PERÍODOS: [número]

=== SEMANA 4 ===
CONTENIDO: [contenido/s]
MOMENTOS: [actividades — INCLUIR VALORACIÓN METACOGNITIVA al final, obligatoria]
RECURSOS: [recursos]
PERÍODOS: [número]

=== CRITERIOS DE EVALUACIÓN ===
SER:
1. [criterio]
2. [criterio]

SABER:
1. [criterio]
2. [criterio]
3. [criterio si aplica]

HACER:
1. [criterio]
2. [criterio]
3. [criterio si aplica]`

// ── Carga del catálogo SEP para anclar la generación ───────────────────────
// Lee las piezas reales del contexto (nivel/área/grado/trimestre) y devuelve un
// texto compacto para inyectar en el prompt. Nunca lanza: ante cualquier fallo
// devuelve '' y la generación continúa sin anclaje (degradación elegante).
// deno-lint-ignore no-explicit-any
async function construirCatalogo(sb: any, f: any): Promise<string> {
  try {
    const { nivel, area, grado, trimestre } = f
    const orNivel = `nivel.eq.${nivel},nivel.is.null`

    const [objetivos, contenidos, momentos, recursos, criterios, transversales] = await Promise.all(
      [
        sb
          .from('cat_objetivos_aprendizaje')
          .select('texto')
          .eq('nivel', nivel)
          .eq('area', area)
          .eq('grado', grado)
          .eq('trimestre', trimestre)
          .order('variante', { ascending: true })
          .limit(6),
        sb
          .from('cat_contenidos')
          .select('titulo, descripcion, semana_sugerida')
          .eq('nivel', nivel)
          .eq('area', area)
          .eq('grado', grado)
          .eq('trimestre', trimestre)
          .order('semana_sugerida', { ascending: true, nullsFirst: false }),
        sb
          .from('cat_momentos_formativos')
          .select('momento, texto')
          .eq('nivel', nivel)
          .eq('area', area)
          .limit(40),
        sb
          .from('cat_recursos_didacticos')
          .select('titulo, autor, anio, url, tipo')
          .eq('area', area)
          .or(orNivel)
          .limit(40),
        sb
          .from('cat_criterios_evaluacion')
          .select('dimension, texto')
          .eq('nivel', nivel)
          .eq('area', area)
          .limit(30),
        sb
          .from('cat_recursos_transversales')
          .select('titulo, autor, anio')
          .or(orNivel)
          .order('orden', { ascending: true })
          .limit(10),
      ],
    )

    const cita = (autor?: string, anio?: number) => [autor, anio].filter(Boolean).join(', ')

    const secciones: string[] = []

    if (objetivos.data?.length) {
      secciones.push(
        'OBJETIVOS DE APRENDIZAJE SUGERIDOS:\n' +
          objetivos.data.map((o: any) => `- ${o.texto}`).join('\n'),
      )
    }

    if (contenidos.data?.length) {
      secciones.push(
        'CONTENIDOS OFICIALES (con semana sugerida):\n' +
          contenidos.data
            .map(
              (c: any) =>
                `- [S${c.semana_sugerida ?? '?'}] ${c.titulo}${c.descripcion ? `: ${c.descripcion}` : ''}`,
            )
            .join('\n'),
      )
    }

    if (momentos.data?.length) {
      const bloque = ['Práctica', 'Teoría', 'Producción', 'Valoración']
        .map((t) => {
          const items = momentos.data
            .filter((m: any) => m.momento === t)
            .map((m: any) => `  · ${m.texto}`)
            .join('\n')
          return items ? `${t}:\n${items}` : ''
        })
        .filter(Boolean)
        .join('\n')
      if (bloque) {
        secciones.push('ACTIVIDADES (MOMENTOS) DISPONIBLES — úsalas o adáptalas:\n' + bloque)
      }
    }

    if (recursos.data?.length) {
      secciones.push(
        'RECURSOS DIDÁCTICOS DEL ÁREA — elige de aquí y asígnalos al momento que los usa:\n' +
          recursos.data
            .map((r: any) => {
              const c = cita(r.autor, r.anio)
              return `- (${r.tipo}) ${r.titulo}${c ? ` [${c}]` : ''}${r.url ? ` — ${r.url}` : ''}`
            })
            .join('\n'),
      )
    }

    if (criterios.data?.length) {
      const bloque = ['SER', 'SABER', 'HACER']
        .map((d) => {
          const items = criterios.data
            .filter((c: any) => c.dimension === d)
            .map((c: any) => `  · ${c.texto}`)
            .join('\n')
          return items ? `${d}:\n${items}` : ''
        })
        .filter(Boolean)
        .join('\n')
      if (bloque) secciones.push('CRITERIOS DE EVALUACIÓN DISPONIBLES:\n' + bloque)
    }

    if (transversales.data?.length) {
      secciones.push(
        'RECURSOS TRANSVERSALES (van una sola vez, no por semana):\n' +
          transversales.data
            .map((t: any) => {
              const c = cita(t.autor, t.anio)
              return `- ${t.titulo}${c ? ` [${c}]` : ''}`
            })
            .join('\n'),
      )
    }

    return secciones.join('\n\n')
  } catch (e) {
    console.error('No se pudo cargar el catálogo (se generará sin anclaje):', e)
    return ''
  }
}

serve(async (req) => {
  if (req.method === 'OPTIONS') return new Response('ok', { headers: CORS })

  try {
    // 1. Verificar JWT
    const auth = req.headers.get('Authorization') ?? ''
    const sb = createClient(SB_URL, SB_SVC_KEY)
    const {
      data: { user },
      error,
    } = await sb.auth.getUser(auth.replace('Bearer ', ''))
    if (error || !user) {
      return new Response(JSON.stringify({ error: 'No autorizado' }), {
        status: 401,
        headers: { ...CORS, 'Content-Type': 'application/json' },
      })
    }

    // 2. Verificar límite freemium
    const { data: profile } = await sb
      .from('users')
      .select('plan, plan_vence, pdcs_mes, mes_contador')
      .eq('id', user.id)
      .single()

    if (!profile) {
      return new Response(JSON.stringify({ error: 'Perfil no encontrado' }), {
        status: 500,
        headers: { ...CORS, 'Content-Type': 'application/json' },
      })
    }

    const mesActual = new Date().toISOString().slice(0, 7)
    // Plan efectivo: un Pro/Institucional con vencimiento pasado vuelve a 'free'.
    const hoy = new Date().toISOString().slice(0, 10)
    const vencido = profile.plan_vence && profile.plan_vence < hoy
    const planEfectivo = vencido ? 'free' : profile.plan
    if (planEfectivo === 'free') {
      const cnt = profile.mes_contador === mesActual ? profile.pdcs_mes : 0
      if (cnt >= 3) {
        return new Response(JSON.stringify({ error: 'limite_free' }), {
          status: 429,
          headers: { ...CORS, 'Content-Type': 'application/json' },
        })
      }
    }

    // 3. Construir prompt con datos del formulario
    const { f } = await req.json()

    // 3.1 Anclar al catálogo SEP: leer las piezas reales del contexto para que
    // Claude SELECCIONE de ellas (objetivos, contenidos, momentos, recursos,
    // criterios) en vez de inventar. Si falla o no hay datos, se genera igual.
    const catalogoTxt = await construirCatalogo(sb, f)

    const bloqueCatalogo = catalogoTxt
      ? `\n\n=== CATÁLOGO SEP DISPONIBLE (PRIORIZA SELECCIONAR DE AQUÍ) ===\n${catalogoTxt}\n=== FIN CATÁLOGO ===`
      : ''

    const userMsg = `Genera el PDC con estos datos:

NIVEL: ${f.nivel} | ÁREA: ${f.area} | GRADO: ${f.grado}
TRIMESTRE: ${f.trimestre} | PDC N°: ${f.num_pdc}
PERÍODO: Del ${f.fecha_inicio} al ${f.fecha_fin}
CARGA HORARIA: ${f.periodos_semana} períodos/semana

OBJETIVO SUGERIDO: ${f.objetivo || 'Genera uno apropiado para el área, grado y trimestre.'}

CONTENIDOS:
Semana 1: ${f.c1 || 'Propón el contenido del currículum SEP para este contexto'}
Semana 2: ${f.c2 || 'Propón el siguiente contenido lógico'}
Semana 3: ${f.c3 || 'Propón el siguiente contenido lógico'}
Semana 4: ${f.c4 || 'Propón el siguiente contenido lógico'}

RECURSOS DISPONIBLES:
S1: ${f.r1 || 'Propón recursos específicos'} | S2: ${f.r2 || 'Propón recursos'} | S3: ${f.r3 || 'Propón recursos'} | S4: ${f.r4 || 'Propón recursos'}${bloqueCatalogo}`

    // 4. Llamar a Claude con streaming SSE
    const res = await fetch('https://api.anthropic.com/v1/messages', {
      method: 'POST',
      headers: {
        'Content-Type': 'application/json',
        'x-api-key': CLAUDE_KEY,
        'anthropic-version': '2023-06-01',
      },
      body: JSON.stringify({
        model: 'claude-sonnet-4-6',
        max_tokens: 4000,
        stream: true,
        system: SYSTEM,
        messages: [{ role: 'user', content: userMsg }],
      }),
    })

    if (!res.ok) {
      const detalle = await res.text()
      console.error('Error de la API de Claude:', res.status, detalle)
      return new Response(JSON.stringify({ error: 'Error del modelo de IA' }), {
        status: 502,
        headers: { ...CORS, 'Content-Type': 'application/json' },
      })
    }

    // 5. Actualizar contador mensual
    const nuevoMes = profile.mes_contador !== mesActual
    await sb
      .from('users')
      .update({
        pdcs_mes: nuevoMes ? 1 : profile.pdcs_mes + 1,
        mes_contador: mesActual,
      })
      .eq('id', user.id)

    // 6. Pipe del stream SSE al cliente
    return new Response(res.body, {
      headers: { ...CORS, 'Content-Type': 'text/event-stream', 'Cache-Control': 'no-cache' },
    })
  } catch (e) {
    return new Response(JSON.stringify({ error: (e as Error).message }), {
      status: 500,
      headers: { ...CORS, 'Content-Type': 'application/json' },
    })
  }
})
