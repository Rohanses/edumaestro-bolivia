# 🛠️ Guía de desarrollo — EduMaestro Bolivia

Documento maestro para **seguir modificando la app** con seguridad. Si vas a tocar algo, empieza aquí.

> **App en producción:** https://pdcfaster.com
> **Repo:** https://github.com/Rohanses/edumaestro-bolivia (rama `main`)
> **Despliegue:** automático — cada `git push` a `main` recompila y publica.
>
> 👉 **¿Retomando el proyecto o configurando algo?** Lee primero
> [`CONFIGURACION-Y-RETOMA.md`](CONFIGURACION-Y-RETOMA.md): ruta clara de Hostinger (el problema de
> carpetas, resuelto), puntos de configuración (activar cuentas, contactos, materiales) y estado actual.

---

## Índice
1. [Qué es la app](#1-qué-es-la-app)
2. [Stack](#2-stack)
3. [Estructura del proyecto](#3-estructura-del-proyecto)
4. [Correr en local](#4-correr-en-local)
5. [⭐ Flujo de trabajo para hacer cambios](#5--flujo-de-trabajo-para-hacer-cambios)
6. [Cómo funciona el despliegue](#6-cómo-funciona-el-despliegue)
7. [Base de datos (Supabase)](#7-base-de-datos-supabase)
8. [Edge Function (IA)](#8-edge-function-ia)
9. [Autenticación y roles](#9-autenticación-y-roles)
10. [Panel de administración](#10-panel-de-administración)
11. [Planes y pagos](#11-planes-y-pagos)
12. [Dónde viven las credenciales](#12-dónde-viven-las-credenciales)
13. [⚠️ Trampas conocidas](#13--trampas-conocidas)
14. [Convenciones de código](#14-convenciones-de-código)
15. [Pendientes / próximos pasos](#15-pendientes--próximos-pasos)
16. [Cheat sheet de comandos](#16-cheat-sheet-de-comandos)
17. [Aspectos legales](#17-aspectos-legales)

---

## 1. Qué es la app
PWA para docentes bolivianos que genera **Planes de Desarrollo Curricular (PDC)** del Sistema
Educativo Plurinacional, alineados a la **RM N°0001/2026**. Selecciona del catálogo SEP (nivel·área·
grado·trimestre), arma el plan, lo ancla con IA (Claude) y exporta a Word. Funciona 100% en el
navegador; el "backend" es Supabase (datos, auth) + una Edge Function (IA).

## 2. Stack
| Capa | Tecnología |
|---|---|
| Frontend | React 19 · Vite 6 · Tailwind v4 · React Router v7 |
| Backend | Supabase (PostgreSQL + Auth + Edge Functions) |
| IA | Claude API (`claude-sonnet-4-6`, streaming SSE) — dentro de la Edge Function |
| Documentos | `docx` v9 (genera el .docx en el navegador) |
| PWA | vite-plugin-pwa + Workbox |
| Hosting | **Hostinger** (estático) · **GitHub Actions** (CI/CD) · **Supabase** (backend) |

## 3. Estructura del proyecto
```
edumaestro-bolivia/
├─ .github/workflows/deploy.yml   ← CI/CD: build + subida FTP a Hostinger
├─ public/.htaccess               ← enrutado SPA + HTTPS (se copia a dist/)
├─ src/
│  ├─ App.jsx                     ← rutas (incluye guards RutaProtegida/RutaPublica/RutaAdmin)
│  ├─ main.jsx
│  ├─ hooks/
│  │  ├─ useAuth.js               ← contexto de auth: signIn/signUp/Google/reset/updatePassword
│  │  ├─ usePDC.js, useStream.js, useCatalogoSEP.js
│  ├─ lib/
│  │  ├─ supabase.js              ← cliente Supabase (lee VITE_* env)
│  │  ├─ adminQueries.js          ← queries del panel admin (usuarios, pagos, métricas, moderación)
│  │  ├─ pagosQueries.js          ← lado docente: config de pago + subir comprobante
│  │  ├─ planes.js                ← planEfectivo/planVigente/formatoFecha
│  │  ├─ catalogoQueries.js, evaluacion.js, docxGenerator.js, objetivoHolistico.js, …
│  ├─ pages/
│  │  ├─ Login.jsx, Register.jsx, RestablecerPassword.jsx
│  │  ├─ Dashboard.jsx, NuevoPDC.jsx, Historial.jsx, Perfil.jsx
│  │  └─ Admin.jsx                ← panel admin (pestañas)
│  └─ components/                 ← UI (ui/*), HazteProCard, BotonGoogle, EditorPDCTabla, etc.
├─ supabase/
│  ├─ schema.sql, catalogo-schema.sql, schema-secuencias.sql, schema-v2.sql
│  ├─ adaptaciones-schema.sql, admin-schema.sql, admin-pagos-schema.sql
│  ├─ migrations/                 ← migraciones fechadas
│  ├─ seeds/                      ← catálogo SEP (datos)
│  └─ functions/generar-pdc/index.ts   ← Edge Function (IA + gate freemium)
├─ scripts/                       ← utilidades (.ps1/.mjs) para aplicar SQL, cargar seeds, etc.
└─ docs/                          ← esta guía, DESPLIEGUE.md, análisis pedagógico, plan técnico
```

## 4. Correr en local
Requisitos: **Node ≥ 20**.
```sh
npm install
# crea .env.local con las 2 variables (ver sección 5)
npm run dev          # abre http://localhost:5173 (Vite elige el puerto libre)
```
Otros: `npm run build` (compila a `dist/`), `npm run lint`, `npm test`.

### Variables de entorno (`.env.local`)
Solo **dos**, y son **públicas** (la anon/publishable key viaja en el bundle; RLS protege los datos):
```env
VITE_SUPABASE_URL=https://rxoytgfxibpdzdxgynkb.supabase.co
VITE_SUPABASE_ANON_KEY=sb_publishable_...
```
> Son variables de **compilación**: Vite las incrusta al hacer `build`. En el deploy automático van
> hardcode en `.github/workflows/deploy.yml` (por eso no hay que configurar nada en Hostinger).

### Probar la app dentro de una sesión de Claude Code en la nube

En el contenedor de Claude Code (web/desktop) **todo el tráfico sale por un proxy de egreso** con
lista blanca y TLS re-terminado. Sin los tres ajustes de abajo, el navegador no llega a Supabase y
el flujo completo (login → guardar → descargar) es imposible de probar. Resuelto el 2026-08-16;
si vuelve a fallar, este es el orden de diagnóstico.

**1. Permitir Supabase en la política de red del entorno.** El entorno por defecto se crea con
acceso **Trusted**, que solo deja pasar registros de paquetes y GitHub. En
[claude.ai/code](https://claude.ai/code) → selector de entornos → ícono de ajustes del entorno →
**Network access** = `Custom` → en **Allowed domains**, una línea por dominio:

```text
*.supabase.co
```

El comodín `*.` es obligatorio: poner `supabase.co` a secas **no** cubre el subdominio del
proyecto. Marca **«Also include default list of common package managers»** o perderás npm.
El cambio aplica en caliente; no siempre hace falta abrir sesión nueva.

Comprobación rápida (un `401` es éxito: el túnel se abrió y solo falta la apikey):
```sh
curl -sS -o /dev/null -w '%{http_code}\n' https://rxoytgfxibpdzdxgynkb.supabase.co/rest/v1/
```

**2. Chromium no hereda la configuración del proxy.** Playwright hay que lanzarlo pasándole el
proxy y el binario preinstalado del contenedor (el `@playwright/test` del repo espera otro build):

```js
chromium.launch({
  args: ['--no-sandbox', '--ssl-version-max=tls1.2'],
  executablePath: '/opt/pw-browsers/chromium-1194/chrome-linux/chrome',
  proxy: { server: process.env.HTTPS_PROXY, bypass: 'localhost,127.0.0.1' },
})
```

**3. Los dos motivos por los que resetea la conexión.** Si sale `ERR_CONNECTION_RESET` o
`ERR_CERT_AUTHORITY_INVALID` contra *cualquier* host (pruébalo también contra `docker.io`: si
falla ahí, no es cosa de Supabase):

- **CA desactualizado.** El proxy regenera su CA al reiniciar y el almacén NSS del navegador queda
  viejo. Reimpórtalo:
  ```sh
  apt-get update -qq && apt-get install -y libnss3-tools
  certutil -d sql:$HOME/.pki/nssdb -A -t "C,," -n ccr-proxy -i /root/.ccr/agent-proxy-ca.crt
  ```
- **TLS 1.3.** El MITM del proxy resetea el handshake TLS 1.3 de Chromium. De ahí
  `--ssl-version-max=tls1.2` en el snippet de arriba. **No** se desactiva la verificación del
  certificado: sigue validándose contra el CA importado.

> `npm run test:e2e` usa el mismo Chromium, así que dentro del contenedor necesita los mismos
> ajustes. En tu máquina y en GitHub Actions no hay proxy: corre tal cual.

**Cuenta de pruebas** (ya existe, plan pro hasta 2099): `e2e.playwright@pdcfaster.com`. La
contraseña **no está en el repositorio**: sale de `E2E_PASSWORD` —secret del repositorio en
CI, `.env.local` en tu máquina—. Cómo configurarla, en [`e2e/README.md`](../e2e/README.md).

## 5. ⭐ Flujo de trabajo para hacer cambios
**Este es el día a día.** Modificar la app y publicarla:
```sh
# 1. Edita el código en src/ y pruébalo en local
npm run dev

# 2. (recomendado) revisa que compila y pasa el linter
npm run build
npm run lint

# 3. Sube los cambios → esto PUBLICA automáticamente en pdcfaster.com
git add -A
git commit -m "describe el cambio"
git push origin main
```
En ~1–2 minutos el cambio está vivo. Puedes ver el progreso en
**GitHub → repo → pestaña Actions → "Desplegar a Hostinger"**.

> **Cambios solo de base de datos** (no de código): se aplican en Supabase (sección 7), no por push.

## 6. Cómo funciona el despliegue
- **Disparador:** `git push` a `main`.
- **Workflow:** [`.github/workflows/deploy.yml`](../.github/workflows/deploy.yml) →
  `npm ci` → `npm run build` → sube `dist/` a Hostinger con `SamKirkland/FTP-Deploy-Action`.
- **Destino (document root real):** `/home/u612828336/public_html` — pdcfaster.com es el dominio
  **principal**, así que su raíz es `public_html` directo (NO bajo `dominios/`). La cuenta FTP
  `u612828336.pdcfaster.com` entra directo ahí, por eso `server-dir: ./`.
- **Secrets** (GitHub → Settings → Secrets and variables → Actions):
  `FTP_SERVER` (IP), `FTP_USERNAME`, `FTP_PASSWORD`.
- **Enrutado SPA:** `public/.htaccess` (rewrite a `index.html` + fuerza HTTPS + `DirectoryIndex`).
  Sin él, recargar en `/historial` o `/restablecer` daría 404.

**Forzar un deploy sin cambios de código:** GitHub → Actions → "Desplegar a Hostinger" → *Run workflow*
(o `gh workflow run deploy.yml`).

## 7. Base de datos (Supabase)
- **Proyecto ref:** `rxoytgfxibpdzdxgynkb`. Dashboard: https://supabase.com/dashboard/project/rxoytgfxibpdzdxgynkb
- **Orden de los esquemas** (ya aplicados en prod): `schema.sql` → `catalogo-schema.sql` →
  `schema-secuencias.sql` → `schema-v2.sql` → `adaptaciones-schema.sql` → `admin-schema.sql` →
  `admin-pagos-schema.sql`. Los seeds del catálogo están en `supabase/seeds/`.
- **Seguridad:** RLS en todas las tablas. La función `is_admin()` (SECURITY DEFINER) gatea lo del
  panel admin. El trigger `proteger_rol_plan` impide que un docente se auto-cambie `rol`/`plan`/`plan_vence`.

### Aplicar una migración / cambio de DB nuevo
1. Escribe el SQL **idempotente** en `supabase/` (usa `IF NOT EXISTS`, `DROP POLICY IF EXISTS`, etc.).
2. Aplícalo de una de estas formas:
   - **Dashboard:** SQL Editor → pega el SQL → Run. (Lo más simple.)
   - **Script:** patrón en `scripts/aplicar-pagos-schema.ps1` (usa la Management API con un
     `SUPABASE_ACCESS_TOKEN` personal; **revócalo después de usarlo**).
3. Versiona el `.sql` en el repo (`git push`).

## 8. Edge Function (IA)
- `supabase/functions/generar-pdc/index.ts`: valida el JWT, arma el prompt anclado al catálogo SEP
  y llama a Claude con streaming SSE.
- ⚠️ **Actualmente NO se invoca:** el flujo de PDC es 100% por catálogo (no usa IA). Su antiguo gate
  freemium quedó obsoleto y el límite ahora lo aplica un **trigger en la DB** (ver §11). El código
  cliente que la llamaba (`useStream.js`, `StreamBox.jsx`, `lib/claude.js`) es **código muerto**: o se
  borra, o se reactiva si se reintroduce generación con IA.
- **Redesplegar** (requiere CLI de Supabase + login):
  ```sh
  supabase functions deploy generar-pdc --no-verify-jwt
  ```
  Secretos del backend (NO van al frontend): `CLAUDE_API_KEY` (`supabase secrets set ...`).
  `SUPABASE_URL` y `SUPABASE_SERVICE_ROLE_KEY` se inyectan solos.

## 9. Autenticación y roles
- Métodos: **correo + contraseña** (con código OTP), **Google** y **recuperación de contraseña**.
- Páginas: `Login.jsx`, `Register.jsx`, `RestablecerPassword.jsx` (ruta `/restablecer`).
  "Cambiar contraseña" también está en `Perfil.jsx`.
- **Config de Auth en Supabase** (Authentication → URL Configuration):
  - Site URL: `https://pdcfaster.com`
  - Redirect URLs: `https://pdcfaster.com/**` + `http://localhost:5173/**` + `5199` (para dev).
  - Proveedor **Google** activado; redirect en Google Cloud =
    `https://rxoytgfxibpdzdxgynkb.supabase.co/auth/v1/callback`.
- **Roles** (`users.rol`): `docente` (default), `director` (Fase 2, sin UI aún), `admin`.
  - Cuenta admin: **abogadexxx@gmail.com**.
  - Promover a admin: cambiar `rol` en la tabla `users` (solo otro admin puede, vía panel o SQL).

## 10. Panel de administración
- Ruta **`/admin`**, gateada por `rol='admin'` (`RutaAdmin` en `App.jsx`); enlace ⚙️ condicional en el `Layout`.
- Pestañas (en `src/pages/Admin.jsx`): **📊 Métricas**, **👥 Usuarios** (buscar, cambiar plan/meses),
  **💳 Pagos** (aprobar/rechazar comprobantes + editar QR/precio/instrucciones), **🛡️ Moderación**,
  **♿ Adaptaciones** (CRUD del banco).
- Las escrituras admin van directo desde el cliente (anon key) protegidas por **RLS + `is_admin()`**.

## 11. Planes y pagos
- Modelo vigente: **créditos** con saldo sin caducidad y **2 de bienvenida** al registrarse. El
  modelo freemium de "3 PDC/mes" quedó obsoleto en 2026-07-02.
- **Paquetes (tabla `cat_paquetes`, editables en `/admin → Pagos`):** Esencial ⚡10 Bs. 15 ·
  Completo ⚡20 Bs. 25 (destacado, el precio de siempre) · Máximo ⚡50 Bs. 50. La escala baja el
  Bs./crédito con el tamaño (1,50 → 1,25 → 1,00) y `src/lib/paquetes.test.js` la fija: si un
  cambio de precio rompe la progresión, el que compra más pagaría más por crédito.
- ⚠️ **El maestro elige la tarjeta, NO el precio.** `comprobantes_pago` es una tabla donde el
  propio docente inserta su fila (RLS), y desde que los créditos se acreditan al instante, un
  `creditos` que viniera del cliente sería dinero regalado. El trigger `fijar_importe_comprobante`
  recalcula créditos y monto desde `cat_paquetes` e ignora lo que llegue.
- `app_config.pro_precio_mes` sigue existiendo como **precio de respaldo**: es lo que vale un
  comprobante sin paquete (los anteriores al catálogo o los que llegan por otra vía).
- **Legado:** un plan Pro/Institucional **vigente** sigue ilimitado hasta vencer
  (`users.plan_vence`); al vencer pasa al modelo de créditos (lógica en `src/lib/planes.js`).
- **Cuánto cuesta un PDC (desde 2026-08-16):** depende de cuántas **materias** lleve —
  la primera vale 1 y cada adicional media, con **tope de 4**:

  | Materias | 1 | 2-3 | 4-5 | 6 o más |
  |---|---|---|---|---|
  | Créditos | 1 | 2 | 3 | 4 |

  Antes todo PDC costaba 1, sin importar si llevaba una materia o diez. Cobrar 1 **por** materia
  se descartó: habría subido el precio ×3 sólo a Primaria e Inicial —donde una misma maestra
  dicta todas las materias del grado— sin tocar a Secundaria, que siempre lleva una.
- **Dónde vive el cobro:** el trigger `BEFORE INSERT` en `pdcs` (`limitar_pdc_free`) descuenta
  `costo_creditos_pdc(NEW.pdc_areas)`. Es la **fuente de verdad inviolable**; el frontend sólo
  anticipa el número. Sin saldo suficiente lanza `sin_creditos` y la app **abre el modal de
  recarga encima** (`useRecarga()`), sin sacar al maestro del PDC a medias.
  Ver `supabase/migrations/2026-08-16-creditos-por-materia.sql`.
- ⚠️ **Al tocar el costo hay que cambiar DOS lugares a la vez:** `costo_creditos_pdc()` en la DB y
  `costoCreditosPDC()` en `src/lib/planes.js`. Si divergen, la app promete un precio y la DB cobra
  otro. Los tests de `src/lib/planes.test.js` fijan la tabla de verdad del lado JS.
- ⚠️ **Contar materias tiene trampa:** `pdcs.pdc_areas` tiene dos formas — *array* (PDC regular
  multi-área) y *objeto* con las áreas anidadas bajo una clave raíz (`modular`, `especial`,
  `multigrado`). Contar sólo el array daba 1 a esas filas, cobrando de menos (Modular llega a 4
  áreas, Especial a 5, Multigrado a 10). `materias_de_pdc()` resuelve ambas y **no** asume los
  nombres de las claves, para que un flujo nuevo no vuelva a cobrar mal por olvido.
- **Gratis siempre:** evaluaciones, actividades por tema, cuadernillo y re-descargas de un PDC ya
  guardado. No insertan en `pdcs`, así que no pasan por el gate. Las herramientas que sí cobran sin
  insertar (p. ej. el Cuaderno) usan la RPC `gastar_creditos(cantidad, concepto)`.
- **Revertir el cobro por materias:** `limitar_pdc_free_v1()` conserva el cobro fijo de 1 crédito;
  basta reapuntar el trigger `trg_limitar_pdc_free` a esa función.
- **Orden de despliegue obligatorio:** primero el **frontend** (que muestra el costo y valida el
  saldo contra él) y **después** la migración que activa el cobro. Al revés, la app diría "puedes
  generar" con saldo insuficiente y la maestra perdería el trabajo al guardar.
- **Flujo de pago (manual):** el modal de recarga (`components/RecargaProvider.jsx`) lleva tres
  pasos —elegir paquete → pagar el QR → subir el comprobante— y se abre desde el menú «Créditos»,
  la píldora del saldo, el aviso de saldo agotado y el muro al guardar. Los créditos entran **al
  subir** (trigger `anticipar_creditos_comprobante`, tope 60); el admin confirma después en
  `/admin → Pagos` y `admin_aprobar_comprobante` acredita sólo lo que el anticipo no cubrió.
- **Ningún bloqueo por saldo manda a otra página:** guardar, descargar o exportar sin créditos
  abre el modal de recarga ahí mismo (`abrirRecarga('bloqueo-sin-creditos')`). Hasta el
  2026-10-12 eran avisos que decían «Recarga en Suscripción» y no abrían nada: de 44 maestros
  activos sin saldo, 30 nunca llegaron a ver la recarga.
- **Volver del banco:** al pasar al QR se recuerda el paquete (`lib/pagoPendiente.js`, 48 h en
  localStorage). Si el celular cerró la app mientras el maestro pagaba, al volver ve una barra
  «¿Ya pagaste?» que lo lleva directo a subir el comprobante. El precio sigue fijándolo la base.
- Configurable desde el panel (tabla `app_config`): **QR de pago**, **precio**, **instrucciones**.
- Buckets Storage: `comprobantes` (privado) y `publico` (el QR).

## 12. Dónde viven las credenciales
| Qué | Dónde | Notas |
|---|---|---|
| Supabase URL + anon key | `.env.local` (local) y `deploy.yml` (CI) | **públicas** |
| FTP de Hostinger | GitHub → Secrets (`FTP_*`) | cuenta `u612828336.pdcfaster.com` → `/home/u612828336/public_html`. Si cambias su contraseña, actualiza el secret `FTP_PASSWORD` |
| `CLAUDE_API_KEY` | Supabase secrets (Edge Function) | **nunca** en el frontend |
| `SUPABASE_ACCESS_TOKEN` | personal, temporal | solo para migraciones por API; **revocar tras usar** |
| `service_role` key | Supabase (server) | **nunca** exponer en el cliente |

## 13. ⚠️ Trampas conocidas
- **FTP de Hostinger "jailed" (resuelto 2026-06-30):** había varias cuentas FTP y carpetas duplicadas.
  La cuenta vieja del deploy caía **enjaulada (chroot)** en un `public_html` **anidado**
  (`/home/u612828336/public_html/public_html`), y existían duplicados `dominios/` (español) y `domains/`
  (inglés) además de la raíz `public_html` real. Síntoma engañoso: **el deploy salía VERDE pero el sitio
  no cambiaba** (los archivos no llegaban al docroot servido). **Fix:** usar la cuenta
  `u612828336.pdcfaster.com`, que entra directo al docroot real `/home/u612828336/public_html`, con
  `server-dir: ./`. **Cómo diagnosticar** si vuelve a pasar:
  1. Compara `curl -sI https://pdcfaster.com/` (`Last-Modified`) y el hash del entry `index-*.js` del
     HTML en vivo contra tu `dist/` recién compilado. Si el sitio sirve un hash viejo, no se publicó.
  2. Conéctate por FTP a ver dónde aterriza el login: `curl -u USER:PASS ftp://45.132.157.63/`.
     El login debe caer en el docroot servido (ahí mismo deben estar el `index.html`/`assets/` del sitio).
- **Tests que importan Supabase revientan en CI (no en tu máquina):** `src/lib/supabase.js` llama a
  `createClient()` **al cargar el módulo**. En **Node 20** —la versión que fija `.nvmrc` y usa CI—
  `@supabase/realtime-js` falla con `Node.js 20 detected without native WebSocket support`, porque
  el WebSocket nativo llegó en Node 22. Si tu Node local es 22, el test pasa en local y **falla en
  CI**, que además deja el deploy en `skipped`. Un test de funciones puras que importe (aunque sea
  en cadena) `catalogoQueries.js` debe cortar la cadena:
  ```js
  vi.mock('./catalogoQueries.js', () => ({ fetchContenidos: vi.fn(), autoCompletarPorTemas: vi.fn() }))
  ```
  Para reproducir CI tal cual: `/opt/node20/bin/node ./node_modules/vitest/vitest.mjs run`.
- **Caché / Service Worker (PWA):** tras un deploy, si ves contenido viejo, haz **Ctrl+Shift+R**. El
  `.htaccess` ya manda `no-cache` para `index.html` y `sw.js`.
- **Apóstrofos en SQL (seeds de Inglés):** contracciones como `don't` rompen el SQL. Usa la forma larga
  ("do not") o dobla el apóstrofo (`don''t`).
- **`is_admin()` y el trigger `proteger_rol_plan`:** no los toques sin cuidado; sostienen la seguridad
  del panel admin. Un flujo de pagos server-side futuro deberá considerar que `service_role` tiene
  `auth.uid()=null`.
- **Botón de Google:** solo funciona si el proveedor está activado en Supabase **y** el redirect
  `…/auth/v1/callback` está en Google Cloud. Si no, da "provider is not enabled".
- **Vencimiento de plan:** se evalúa por fecha; cambiarla a mano en `users` para no-admin está
  bloqueado por el trigger.

## 14. Convenciones de código
- **UI:** glassmorphism + modo claro/oscuro. Usa los componentes de `src/components/ui/`
  (`Card`, `Badge`, `Input`, `Select`, `Modal`, `Button`, `useToast`). Colores por variables
  (`bg-card`, `text-primary`, `border-border`, etc.), no hardcodear.
- **SQL del catálogo:** en `cat_criterios_evaluacion` el orden es `(nivel, area, dimension, texto,
  tipo_contenido)` — nivel primero. Seeds que vinculan por UUID → bloques `DO $$ … $$;`.
- **Momentos del PDC:** primera persona plural inclusiva ("aprendemos"), etiqueta `(Práctica/Teoría/
  Producción/Valoración)` al final. La Valoración es **metacognitiva** del estudiante.
- **Recursos:** nunca cuaderno/lápiz; sí textos con autor/año y videos con URL.

## 15. Pendientes / próximos pasos
- [ ] **Decidir sobre la Edge Function** `generar-pdc` y el código de IA (hoy sin uso): borrarlo o
  reactivar la generación con IA. El límite freemium ya NO depende de ella (vive en el trigger de DB).
- [ ] Probar de punta a punta: login Google, recuperación de contraseña, flujo de pago real.
- [ ] Panel del **director** (Fase 2, plan Institucional) — infraestructura en DB, sin UI.
- [ ] Completar el catálogo SEP que falte (ver seeds en `supabase/seeds/`).

## 16. Cheat sheet de comandos
```sh
# Desarrollo
npm install
npm run dev                 # local
npm run build               # compilar
npm run lint                # linter
npm test                    # tests

# Publicar (deploy automático)
git add -A && git commit -m "cambio" && git push origin main

# Ver/forzar despliegues (requiere gh CLI autenticado)
gh run list --workflow deploy.yml --limit 5
gh workflow run deploy.yml          # deploy manual sin cambios

# Verificar el sitio en vivo
curl -I https://pdcfaster.com/
```

## 17. Aspectos legales
Cobertura legal básica para Bolivia (añadida 2026-06-30). **Los textos son BORRADOR**: revisarlos
con criterio jurídico antes de darlos por definitivos.
- **Páginas públicas:** `/terminos` y `/privacidad` (`src/pages/Terminos.jsx`, `Privacidad.jsx`;
  shell `components/LegalLayout.jsx`). Textos y datos centralizados en `src/constants/legal.js`
  (`LEGAL` + `AVISO_NO_AFILIACION`). ⚠️ `LEGAL.contacto` es un **placeholder** — poner un correo real.
- **Consentimiento:** casilla obligatoria en el registro (`Register.jsx`) que gatea "Crear cuenta" y
  Google; la evidencia (`acepto_terminos_at` + `terminos_version`) se guarda en **user_metadata** al
  hacer `signUp`.
- **No-afiliación:** `components/LegalFooter.jsx` (aviso de que no es del Ministerio + enlaces) en
  login, registro, layout y perfil.
- **Baja de cuenta:** botón en Perfil → RPC `eliminar_mi_cuenta()` (SECURITY DEFINER; borra
  `auth.users` con cascada). Migración en `supabase/migrations/2026-06-30-eliminar-mi-cuenta.sql`.
  Los archivos de comprobantes en Storage NO se borran ahí (gestionar aparte si se requiere).
- **Pendiente:** facturación/tributario del cobro Pro (NIT, factura SIAT, IVA/IT) — decisión de
  negocio + tributarista; revisar si hay ley de protección de datos posterior a 2024 y ajustar.

---
*Mantén esta guía al día cuando cambien el despliegue, la DB o la auth. Es el primer documento que
debe leer quien retome el proyecto.*
