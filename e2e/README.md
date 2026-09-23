# Pruebas E2E (Playwright)

Diez specs. **Cuatro necesitan la cuenta de pruebas** y seis no (usan harness o
pantallas públicas), así que la falta de credenciales sólo apaga esos cuatro.

Los cuatro cubren el **flujo crítico** de la app end-to-end, en un navegador
real:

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

Si faltan, se omiten **sólo los cuatro specs que necesitan la cuenta**
(`flujo-critico`, `inicial-globalizado`, `orientacion`,
`creditos-y-actualizacion`). Los otros seis corren igual y dan señal de verdad,
y el workflow avisa de lo que quedó sin cubrir: un `::warning::` en el job y un
resumen al abrir el run.

> **Antes esto reventaba en CI a propósito**, para que faltar los secrets no
> pasara desapercibido. Salió al revés: lanzar en el cuerpo del módulo tumba la
> corrida ENTERA de Playwright, no sólo ese archivo, así que del 13 al 23 de
> septiembre de 2026 no corrió **ninguna** prueba —ni las seis que no necesitan
> cuenta— y el check pasó diez días en rojo fijo. Un check siempre rojo deja de
> mirarse, y encima escondía que el resto tampoco se estaba probando. Si vuelves
> a tocar `exigirCredenciales()`, que no lance: avisa.

Las variables `VITE_SUPABASE_*` sí van inline en el workflow: la publishable key
es pública y viaja en el bundle de todas formas; quien protege los datos es RLS.
