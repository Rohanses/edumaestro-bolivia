import { defineConfig, devices } from '@playwright/test'
import { loadEnv } from 'vite'

// LAS CREDENCIALES DE `.env.local` HAY QUE CARGARLAS A MANO. El README decía
// desde el principio que se ponen ahí, pero Playwright no lee ese archivo —lo
// lee Vite, y sólo para el dev server—, así que en una máquina local los specs
// que necesitan cuenta se omitían en silencio por mucho que estuvieran puestas
// (23-09-2026). Se copian sólo estas dos, y sólo si no vienen ya del entorno:
// en CI mandan los secrets.
const local = loadEnv('', process.cwd(), '')
process.env.E2E_EMAIL ||= local.E2E_EMAIL ?? ''
process.env.E2E_PASSWORD ||= local.E2E_PASSWORD ?? ''

// Pruebas E2E del flujo crítico contra el dev server de Vite.
// Requiere `.env.local` con VITE_SUPABASE_URL y VITE_SUPABASE_ANON_KEY (Vite las
// lee al levantar el server) y una cuenta de pruebas en Supabase (ver e2e/).
export default defineConfig({
  testDir: './e2e',
  // El flujo real toca Supabase (login, catálogo, guardar): damos aire.
  timeout: 90_000,
  expect: { timeout: 15_000 },
  fullyParallel: false,
  workers: 1,
  // En CI reintenta ante hipos de red/Supabase; falla si quedó un `.only`.
  retries: process.env.CI ? 2 : 0,
  forbidOnly: !!process.env.CI,
  reporter: process.env.CI ? [['github'], ['list']] : [['list']],
  use: {
    baseURL: 'http://localhost:5173',
    trace: 'on-first-retry',
    screenshot: 'only-on-failure',
  },
  projects: [{ name: 'chromium', use: { ...devices['Desktop Chrome'] } }],
  webServer: {
    command: 'npm run dev',
    url: 'http://localhost:5173',
    reuseExistingServer: !process.env.CI,
    timeout: 120_000,
  },
})
