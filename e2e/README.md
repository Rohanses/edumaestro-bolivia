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
- **Las credenciales NO están en el repositorio.** Se leen de `E2E_EMAIL` y
  `E2E_PASSWORD`, y sin ellas el test no corre. Antes la contraseña estaba
  escrita en el spec como valor por defecto, «para poder correr el test en local
  sin configurar nada»: es una cuenta real de producción, y quien clonara el
  repositorio se la llevaba puesta.
- Es una cuenta **desechable y dedicada**: no contiene datos reales. El test
  borra el PDC que crea, así que no acumula basura.

## En CI

Corre en GitHub Actions vía `.github/workflows/e2e.yml`, en cada push a `main` y
en los PR (instala Chromium en el runner y levanta el dev server de Vite).

Está **separado a propósito** del workflow `CI` (lint + test + build): como el
E2E toca Supabase real y la cuenta de pruebas, un hipo de red no debe bloquear
el deploy, que solo depende de `CI`. Este workflow avisa si el flujo crítico se
rompió, sin frenar despliegues. En CI hay 2 reintentos por si acaso.

### Configurar las credenciales

En **CI**, como secrets del repositorio —el mismo sitio que las del FTP—:

```sh
gh secret set E2E_EMAIL      # e2e.playwright@pdcfaster.com
gh secret set E2E_PASSWORD   # la pide sin mostrarla en pantalla
```

En **local**, en `.env.local` (ignorado por git):

```sh
E2E_EMAIL=e2e.playwright@pdcfaster.com
E2E_PASSWORD=...
```

Si faltan, en CI el E2E falla —ahí tienen que estar, y saltárselo en silencio
dejaría el flujo crítico sin red sin que nadie lo note— y en local se omite con
un aviso de cómo configurarlo.

Las variables `VITE_SUPABASE_*` sí van inline en el workflow: la publishable key
es pública y viaja en el bundle de todas formas; quien protege los datos es RLS.
