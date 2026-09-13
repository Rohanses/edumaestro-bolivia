/**
 * ¿Esta contraseña ya circula en filtraciones de otros sitios?
 *
 * POR QUÉ EN LA APP Y NO EN SUPABASE. Supabase trae este mismo control como un
 * interruptor —«Leaked password protection»—, pero sólo en el plan Pro, y la
 * organización está en el gratuito. Así que se hace aquí, en las tres pantallas
 * donde se elige contraseña: registro, restablecer y cambiar desde el perfil.
 * Protege a todo el que usa la app; no frena a quien llame a la API de Supabase
 * a mano, que para eso haría falta el plan Pro.
 *
 * CÓMO, SIN QUE LA CONTRASEÑA SALGA DEL EQUIPO (k-anonimidad). Se calcula su
 * SHA-1 y sólo se envían los CINCO primeros caracteres del hash a Have I Been
 * Pwned. El servicio devuelve los ~800 sufijos filtrados que empiezan igual y la
 * comparación se hace aquí. HIBP no ve la contraseña ni el hash completo.
 *
 * SI EL SERVICIO NO RESPONDE, SE DEJA PASAR. Sin señal, caído o lento, devuelve
 * `null` y el formulario sigue. De las altas de agosto, más de la mitad nunca
 * llegó a su primer PDC: trabar el registro por un servicio ajeno cuesta más que
 * el riesgo que evita.
 */

export const API_CONTRASENAS_FILTRADAS = 'https://api.pwnedpasswords.com'

/** SHA-1 en hexadecimal y MAYÚSCULAS, que es como responde HIBP. */
export async function sha1Hex(texto) {
  const bytes = await globalThis.crypto.subtle.digest('SHA-1', new TextEncoder().encode(texto))
  return [...new Uint8Array(bytes)]
    .map((b) => b.toString(16).padStart(2, '0'))
    .join('')
    .toUpperCase()
}

/**
 * Cuántas veces aparece `sufijo` en una respuesta de `/range/{prefijo}`.
 *
 * Cada línea es `SUFIJO:VECES`. Las de relleno (`Add-Padding`) llegan con 0 y no
 * cuentan: existen sólo para que el tamaño de la respuesta no delate el prefijo.
 */
export function vecesEnRespuesta(cuerpo, sufijo) {
  const buscado = sufijo.toUpperCase()
  for (const linea of cuerpo.split(/\r?\n/)) {
    const [suf, veces] = linea.trim().split(':')
    if (suf?.toUpperCase() === buscado) return Number(veces) || 0
  }
  return 0
}

/**
 * Veces que la contraseña aparece en filtraciones: 0 si no aparece, `null` si no
 * se pudo comprobar (y entonces no se bloquea nada).
 */
export async function vecesFiltrada(password, { fetchImpl = globalThis.fetch, esperaMs = 4000 } = {}) {
  if (!password) return null
  const control = typeof AbortController === 'function' ? new AbortController() : null
  const reloj = control ? setTimeout(() => control.abort(), esperaMs) : null
  try {
    const hash = await sha1Hex(password)
    const res = await fetchImpl(`${API_CONTRASENAS_FILTRADAS}/range/${hash.slice(0, 5)}`, {
      headers: { 'Add-Padding': 'true' },
      signal: control?.signal,
    })
    if (!res.ok) return null
    return vecesEnRespuesta(await res.text(), hash.slice(5))
  } catch {
    return null
  } finally {
    if (reloj) clearTimeout(reloj)
  }
}

/** El mensaje para el maestro, o `null` si no hay nada que avisar. */
export function avisoContrasenaFiltrada(veces) {
  if (!veces) return null
  const cuantas = veces.toLocaleString('es-BO')
  return (
    `Esta contraseña ya apareció ${cuantas} ${veces === 1 ? 'vez' : 'veces'} en filtraciones ` +
    'de otros sitios de internet, y quien tiene esas listas puede probarla en tu cuenta. ' +
    'Elige otra que no uses en ningún otro lado.'
  )
}

/**
 * Los errores de contraseña que devuelve Supabase llegan en inglés y se
 * mostraban tal cual. Se traducen los que puede ver un maestro; el resto sigue
 * igual para no esconder un fallo que no conocemos.
 */
export function traducirErrorContrasena(err) {
  const msg = err?.message ?? ''
  if (err?.code === 'weak_password' || /weak|pwned|easy to guess/i.test(msg)) {
    return 'Esa contraseña es demasiado fácil de adivinar o ya circula en filtraciones. Elige otra.'
  }
  if (/should be different from the old/i.test(msg)) {
    return 'La contraseña nueva tiene que ser distinta de la anterior.'
  }
  if (/at least \d+ characters/i.test(msg)) {
    return 'La contraseña debe tener al menos 6 caracteres.'
  }
  return msg
}
