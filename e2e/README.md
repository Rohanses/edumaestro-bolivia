# Pruebas E2E (Playwright)

Cubren el **flujo crítico** de la app end-to-end, en un navegador real:

> iniciar sesión → crear un PDC (elegir área/temas, autocompletar el plan) →
> guardarlo en el historial → **descargar el Word** → eliminarlo.

Es la red de seguridad de todo lo que los unit tests de `src/**` no alcanzan
(componentes, ruteo, sesión, integración con Supabase y generación del `.docx`).

## Cómo correrlas

```bash
npm run test:e2e
```

Playwright levanta solo el dev server de Vite (`npm run dev` en el puerto 5173),
así que solo hace falta:

1. `.env.local` con `VITE_SUPABASE_URL` y `VITE_SUPABASE_ANON_KEY` (lo mismo que
   para desarrollar).
2. La **cuenta de pruebas** en Supabase (ver abajo). Ya está creada en el
   proyecto; el script `supabase/scripts/crear-cuenta-e2e.sql` la recrea si hace
   falta (idempotente).

Para ver el navegador: `npm run test:e2e -- --headed`.

## Cuenta de pruebas

- Email: `e2e.playwright@pdcfaster.com` · plan **pro** hasta 2099 (genera PDCs sin
  gastar créditos ni ensuciar la contabilidad real) · email confirmado de fábrica.
- Las credenciales se pueden sobreescribir por entorno (`E2E_EMAIL`,
  `E2E_PASSWORD`); el default deja correr el test sin configurar nada localmente.
- Es una cuenta **desechable y dedicada**: no contiene datos reales. El test
  borra el PDC que crea, así que no acumula basura.

## Nota sobre CI

Hoy el test **no** corre en el pipeline de deploy (que solo compila y sube por
FTP). Para integrarlo haría falta instalar el navegador en el runner
(`npx playwright install --with-deps chromium`) y exponer las variables de
Supabase; queda como paso siguiente. Mientras tanto, correrlo en local antes de
tocar el flujo de creación de PDC.
