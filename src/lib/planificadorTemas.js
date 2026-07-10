/**
 * Reparto de las semanas del plan entre los temas elegidos, PROPORCIONAL a sus
 * períodos sugeridos (decisión del usuario). Cada tema recibe mínimo 1 semana.
 * Método de mayores residuos (Hamilton) sobre el sobrante tras el mínimo.
 *
 * @param temas  [{ periodos_sugeridos? }]
 * @param totalSemanas  por defecto 4
 * @returns número de semanas por tema (mismo orden), sumando totalSemanas
 */
export function repartirSemanas(temas, totalSemanas = 4) {
  const n = temas.length
  if (n === 0) return []
  if (n >= totalSemanas) return temas.map(() => 1) // 1 c/u (el caller recorta si n>total)

  const pesos = temas.map((t) => Math.max(1, Number(t?.periodos_sugeridos) || 1))
  const sumaPesos = pesos.reduce((a, b) => a + b, 0)
  const restante = totalSemanas - n // ya dimos 1 a cada uno
  const cuotas = pesos.map((p) => (restante * p) / sumaPesos)
  const extra = cuotas.map((c) => Math.floor(c))
  let asignado = extra.reduce((a, b) => a + b, 0)

  const porResiduo = cuotas
    .map((c, i) => ({ i, r: c - Math.floor(c) }))
    .sort((a, b) => b.r - a.r)
  let k = 0
  while (asignado < restante) {
    extra[porResiduo[k % n].i] += 1
    asignado += 1
    k += 1
  }
  return temas.map((_, i) => 1 + extra[i])
}

// ── Progresión en ESPIRAL cuando un tema abarca varias semanas ──────────────
// En el MESCP cada clase recorre los 4 momentos (Práctica → Teoría → Producción
// → Valoración); por eso NO basta rebanar la secuencia en un momento por semana
// (dejaría semanas sin práctica o sin valoración). En su lugar, cada semana
// conserva los 4 momentos COMPLETOS y lo que avanza es la FASE del proceso:
// Exploración → Desarrollo → Aplicación → Cierre. El momento "propio" de cada
// fase usa el texto redactado de la secuencia; los demás se sintetizan con
// plantillas ancladas al título del tema. Ninguna semana se repite.

const NOMBRE_MOMENTO = {
  practica: 'Práctica',
  teoria: 'Teoría',
  produccion: 'Producción',
  valoracion: 'Valoración',
}

const FASES = {
  exploracion: {
    rotulo: 'Exploración',
    base: 'practica',
    plantillas: {
      teoria: (t) =>
        `Conversamos sobre lo que ya sabemos de ${t}: dónde lo vimos en nuestra vida y comunidad, qué palabras clave conocemos y qué metas nos proponemos para el mes.`,
      produccion: (t) =>
        `Registramos nuestro punto de partida en ${t} (lo que ya sabemos o podemos hacer), para comparar nuestro avance al cierre del mes.`,
      valoracion: () =>
        `¿Qué descubrimos hoy al explorar el tema? ¿Cómo lo exploramos? ¿Para qué nos servirá en nuestra comunidad? ¿Qué se nos hizo difícil al comenzar? Valoramos el punto de partida de cada compañero, sin comparaciones.`,
    },
  },
  desarrollo: {
    rotulo: 'Desarrollo',
    base: 'teoria',
    plantillas: {
      practica: (t) =>
        `Realizamos ejercicios guiados sobre ${t}, repitiendo los procedimientos clave con la orientación del docente y la ayuda entre compañeros (ayni).`,
      produccion: (t) =>
        `Elaboramos un apunte, esquema o demostración breve de ${t} con lo trabajado hasta hoy, que nos servirá de guía para aplicarlo la próxima semana.`,
      valoracion: () =>
        `¿Qué aprendimos hoy del tema? ¿Cómo lo aprendimos al profundizarlo? ¿Para qué nos sirve dominar sus fundamentos? ¿Qué dudas nos quedan por resolver? Asumimos la práctica constante como camino del aprendizaje.`,
    },
  },
  aplicacion: {
    rotulo: 'Aplicación',
    base: 'produccion',
    plantillas: {
      practica: (t) =>
        `Aplicamos lo aprendido de ${t} en una situación real o simulada, tomando decisiones propias y corrigiendo errores sobre la marcha.`,
      teoria: (t) =>
        `Repasamos los puntos clave de ${t} a partir de los aciertos y errores de la práctica: qué funcionó, qué debemos ajustar y por qué.`,
      valoracion: () =>
        `¿Qué logramos hoy al aplicar el tema? ¿Cómo resolvimos las dificultades? ¿Para qué nos sirve usarlo en situaciones reales? ¿Qué nos falta pulir para el cierre? Valoramos el error como parte del aprendizaje.`,
    },
  },
  cierre: {
    rotulo: 'Cierre y demostración',
    base: 'valoracion',
    plantillas: {
      practica: (t) =>
        `Preparamos y ensayamos la demostración final de ${t}, integrando todo lo trabajado en las semanas anteriores.`,
      teoria: (t) =>
        `Sistematizamos el recorrido del mes en ${t}: de la exploración inicial al dominio actual, reconociendo lo aprendido y su utilidad para la comunidad.`,
      produccion: (t) =>
        `Presentamos nuestra demostración o producto final de ${t} ante los compañeros y comparamos nuestro avance con el punto de partida registrado.`,
    },
  },
}

function gruposDeFases(n) {
  if (n === 2)
    return [
      { fases: ['exploracion', 'desarrollo'], rotulo: 'Exploración y desarrollo' },
      { fases: ['aplicacion', 'cierre'], rotulo: 'Aplicación y cierre' },
    ]
  if (n === 3)
    return [
      { fases: ['exploracion'], rotulo: 'Exploración' },
      { fases: ['desarrollo'], rotulo: 'Desarrollo' },
      { fases: ['aplicacion', 'cierre'], rotulo: 'Aplicación y cierre' },
    ]
  return ['exploracion', 'desarrollo', 'aplicacion', 'cierre'].map((f) => ({
    fases: [f],
    rotulo: FASES[f].rotulo,
  }))
}

/** Nombre del tema listo para incrustar en las plantillas («Título» sin punto). */
function nombreTema(tituloTema, secuencia) {
  const crudo = (tituloTema ?? '').trim() || (secuencia?.titulo ?? '').trim()
  const limpio = crudo.replace(/\.\s*$/, '')
  return limpio ? `«${limpio}»` : 'el tema'
}

/**
 * Expande UNA secuencia en `n` semanas de avance en espiral: cada semana lleva
 * los 4 momentos completos (una clase MESCP entera), pero enfocados en una fase
 * distinta del proceso (Exploración → Desarrollo → Aplicación → Cierre). El
 * momento propio de la fase conserva el texto redactado de la secuencia; los
 * demás se sintetizan con plantillas parametrizadas por el título del tema.
 * Cada semana conserva los criterios y recursos de la secuencia, y su título
 * indica el avance ("Semana k de n · Fase").
 */
export function expandirEnEspiral(secuencia, n, tituloTema) {
  if (!secuencia) return Array(Math.max(1, n)).fill(null)
  if (n <= 1) return [secuencia]
  const grupos = gruposDeFases(Math.min(n, 4))
  const tema = nombreTema(tituloTema, secuencia)

  return grupos.map((grupo, i) => {
    const etapa = { ...secuencia }
    const basesDelGrupo = grupo.fases.map((f) => FASES[f].base)

    for (const clave of Object.keys(NOMBRE_MOMENTO)) {
      if (basesDelGrupo.includes(clave) && secuencia[clave]) {
        etapa[clave] = secuencia[clave] // texto redactado, en su fase natural
        continue
      }
      // Sintetizar: primera fase del grupo que tenga plantilla para este momento
      // (y si ninguna, cualquier fase del proceso que la tenga).
      const fasesCandidatas = [...grupo.fases, 'exploracion', 'desarrollo', 'aplicacion', 'cierre']
      const fase = fasesCandidatas.find((f) => FASES[f].plantillas[clave])
      etapa[clave] = fase
        ? {
            momento: NOMBRE_MOMENTO[clave],
            texto: FASES[fase].plantillas[clave](tema),
            sintetico: true,
          }
        : (secuencia[clave] ?? null)
    }

    const base = (secuencia.titulo ?? '').replace(/\.\s*$/, '')
    etapa.titulo = base
      ? `${base} — Semana ${i + 1} de ${grupos.length}: ${grupo.rotulo}.`
      : `Semana ${i + 1} de ${grupos.length}: ${grupo.rotulo}.`
    etapa.etapa = {
      numero: i + 1,
      total: grupos.length,
      fase: grupo.rotulo,
      momentos: [...basesDelGrupo],
    }
    return etapa
  })
}

/**
 * Construye los 4 slots de semana a partir de los temas planificados. Cada tema
 * ocupa semanas CONSECUTIVAS con sus mejores secuencias DISTINTAS; si tiene
 * menos secuencias que semanas, la secuencia se desarrolla EN ESPIRAL (cada
 * semana con los 4 momentos completos, avanzando por fases Exploración →
 * Desarrollo → Aplicación → Cierre) en lugar de repetirse igual cada semana.
 *
 * @param planTemas [{ contenido, secuencias: [secCompleta...], periodos? }]
 * @param totalSemanas por defecto 4
 * @returns [{ contenido, secuencia, periodos }] de longitud totalSemanas
 */
export function construirSemanas(planTemas, totalSemanas = 4) {
  const counts = repartirSemanas(planTemas, totalSemanas)
  const slots = []
  planTemas.forEach((t, ti) => {
    const cnt = counts[ti] ?? 0
    if (cnt <= 0) return
    const distintas = (t.secuencias ?? []).filter(Boolean)

    let secuenciasSemana
    if (distintas.length === 0) {
      secuenciasSemana = Array(cnt).fill(null)
    } else if (distintas.length >= cnt) {
      secuenciasSemana = distintas.slice(0, cnt)
    } else {
      // Menos secuencias que semanas: cada secuencia toma un bloque consecutivo
      // de semanas y se desarrolla en espiral dentro de su bloque.
      secuenciasSemana = []
      const base = Math.floor(cnt / distintas.length)
      let resto = cnt % distintas.length
      for (const sec of distintas) {
        const semanasBloque = base + (resto > 0 ? 1 : 0)
        if (resto > 0) resto -= 1
        secuenciasSemana.push(...expandirEnEspiral(sec, semanasBloque, t.contenido?.titulo))
      }
    }

    for (const sec of secuenciasSemana) {
      slots.push({
        contenido: t.contenido,
        secuencia: sec,
        periodos: sec?.duracion_periodos ?? t.periodos ?? null,
      })
    }
  })
  while (slots.length < totalSemanas)
    slots.push({ contenido: null, secuencia: null, periodos: null })
  return slots.slice(0, totalSemanas)
}
