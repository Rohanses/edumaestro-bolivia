// @vitest-environment happy-dom
import { useState } from 'react'
import { afterEach, describe, expect, it, vi } from 'vitest'
import { cleanup, fireEvent, render, screen } from '../test/domTesting.js'
// El componente no toca la red; analytics arrastra el cliente de Supabase.
vi.mock('../lib/analytics.js', () => ({ track: () => {} }))
import DiagnosticoInicio from './DiagnosticoInicio.jsx'

afterEach(cleanup)

const curso = {
  id: 'c3',
  level: 'Primaria',
  grade: '3°',
  parallel: 'A',
  label: '3° A',
  students: [{ name: 'ANA QUISPE' }, { name: 'LUIS MAMANI' }],
}

function ConEstado() {
  const [refuerzo, setRefuerzo] = useState({})
  return <DiagnosticoInicio abierto cursos={[curso, { id: 'i', level: 'Inicial', grade: '1', students: [] }]} refuerzo={refuerzo} onRefuerzo={setRefuerzo} />
}

describe('diagnóstico de inicio en el cuaderno', () => {
  it('dice qué mide y ofrece los tres papeles', () => {
    render(<ConEstado />)
    expect(screen.getByText(/3.° de Primaria · mide lo de 2.° de Primaria/)).toBeTruthy()
    expect(screen.getByText('📄 Cuadernillo')).toBeTruthy()
    expect(screen.getByText('🔘 Hojas de respuestas')).toBeTruthy()
    expect(screen.getByText('📘 Guía del maestro')).toBeTruthy()
  })

  it('a mano: el puntaje da el nivel y el estudiante aparece en su grupo', () => {
    render(<ConEstado />)
    fireEvent.click(screen.getByRole('tab', { name: /Registrar/ }))
    fireEvent.change(document.querySelector('[aria-label="Lectura de ANA QUISPE"]'), { target: { value: '1' } })
    expect(document.querySelector('[title="No logrado"]')).toBeTruthy()
    fireEvent.click(screen.getByRole('tab', { name: /Grupos/ }))
    expect(screen.getByText(/No logrado · Apoyo intensivo \(1\)/)).toBeTruthy()
    expect(screen.getByText('ANA QUISPE')).toBeTruthy()
  })
})
