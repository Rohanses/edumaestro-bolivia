import { defineConfig, devices } from '@playwright/test'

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
