import { defineConfig } from 'vitest/config'

// Configuración propia de Vitest (no carga vite.config.js para evitar el plugin
// PWA en las pruebas). El módulo de coherencia es JS puro: entorno 'node'.
export default defineConfig({
  test: {
    environment: 'node',
    include: ['src/**/*.test.{js,jsx}'],
  },
})
