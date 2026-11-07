// Muestra de un mes real: cuadernillo + guía del maestro de 4° (vóley).
import { writeFileSync } from 'node:fs'
import { guiasDelMes } from '../../src/lib/guiasClase/index.js'
import { crearCuadernilloPdf, crearGuiaMaestroPdf } from '../../src/lib/cuadernilloPdf.js'
const dir = process.argv[2]
const temas = ['Voleibol: el saque bajo', 'Voleibol: voleo de dedos y antebrazo', 'Voleibol: voleo alto, bajo y saques', 'Mini torneo de vóley: cooperación y normas']
const clases = temas.map((tema, i) => ({ numero: i + 1, fecha: `2026-03-0${2 + i * 2}`, tema }))
const area = 'Educación Física'
const guias = guiasDelMes({ clases, area, grado: '4' })
const nombres = ['ALANOCA MAMANI, Ana', 'CHOQUE QUISPE, Luis', 'FLORES CONDORI, Sofía', 'GUTIÉRREZ ROJAS, Mateo', 'HUANCA TICONA, Valeria', 'LIMACHI APAZA, Diego', 'MAMANI COLQUE, Rosa', 'PAREDES VARGAS, Joel']
const curso = { id: 'c1', label: '4° A', grade: '4', students: nombres.map((name, i) => ({ name, rude: String(i + 1) })) }
const config = { area, institucion: 'U.E. Simón Bolívar', maestro: 'Prof. de ejemplo', gestion: '2026' }
const c = await crearCuadernilloPdf({ config, curso, clases, guias, mes: 'PDC 1 · Marzo' })
writeFileSync(`${dir}/cuadernillo-4o-voley-marzo.pdf`, Buffer.from(c.output('arraybuffer')))
const g = await crearGuiaMaestroPdf({ config, curso, clases, guias })
writeFileSync(`${dir}/guia-maestro-4o-voley-marzo.pdf`, Buffer.from(g.output('arraybuffer')))
console.log(c.getNumberOfPages(), g.getNumberOfPages())
