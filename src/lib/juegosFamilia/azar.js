// Azar de los juegos: lo usan los generadores y las pantallas comunes.

export const rnd = (a, b) => a + Math.floor(Math.random() * (b - a + 1))
export const pick = (arr) => arr[rnd(0, arr.length - 1)]
export const mezclar = (arr) => {
  const a = arr.slice()
  for (let i = a.length - 1; i > 0; i--) {
    const j = rnd(0, i)
    ;[a[i], a[j]] = [a[j], a[i]]
  }
  return a
}
export const esc = (s) =>
  String(s).replace(
    /[&<>"]/g,
    (c) => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;' })[c],
  )
