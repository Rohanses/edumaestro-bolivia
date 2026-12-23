// Los «¿por qué?» de multiplicar y dividir: los usa la escalera sin cargar los generadores.

export function porqueDiv(p, a, x) {
  const t = a * x
  if (t === p) return ''
  return t < p
    ? `Si a cada uno le tocaran ${x}: ${a} × ${x} = ${t}. Todavía sobran ${p - t}, así que le tocan más.`
    : `Si a cada uno le tocaran ${x}: ${a} × ${x} = ${t}. Harían falta ${t - p} más de los que hay, así que le tocan menos.`
}
export function porquePrueba(p, a, x) {
  const t = a * x
  return `Prueba: ${a} × ${x} = ${t}. ${t < p ? `Es menos que ${p}, tiene que ser un número más grande.` : `Es más que ${p}, tiene que ser un número más chico.`}`
}
export function porqueSaltos(p, a, x) {
  const t = a * x
  return `Con ${x} saltos de ${a} llegas a ${t}. ${t < p ? `Todavía no llegas a ${p}: faltan saltos.` : `Te pasas de ${p}: son menos saltos.`}`
}
export function porqueMul(f, c, x) {
  return `${f} filas de ${c} es ${Array(f).fill(c).join(' + ')} = ${f * c}, no ${x}.`
}
