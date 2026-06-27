# Runbook de despliegue — EduMaestro Bolivia

Guía paso a paso para publicar la app. Pensada para retomarse en una conversación nueva.

- **Repo:** https://github.com/Rohanses/edumaestro-bolivia (privado, rama `main`, CI verde)
- **Stack:** Vite 6 + React 19 (frontend) · Supabase (DB + Auth + Edge Functions) · Vercel (hosting frontend)
- **Node:** 20 (ver `.nvmrc`)
- **Proyecto Supabase (ref):** `rxoytgfxibpdzdxgynkb` (confirmar contra `.env.local` / dashboard)

---

## 0. Estado actual (qué ya está vivo y qué falta)

| Pieza | Estado |
|---|---|
| Base de datos + esquema + catálogo (seeds) en Supabase | ✅ Ya cargado (la app funciona con datos reales: cuenta demo, catálogo) |
| Código de la app en GitHub | ✅ Subido, CI verde |
| **Frontend en Vercel con el código nuevo** | ⬜ **TAREA PRINCIPAL** (ver §1) |
| Edge Function `generar-pdc` (anclaje al catálogo) | ⬜ Opcional — el camino de IA hoy está desconectado de la UI (ver §2) |
| Migración de criterios | ⬜ Opcional — mejora de datos (ver §3) |

> Si ya existía un deploy previo en Vercel, este runbook sirve igual: solo conecta el **nuevo repo** o haz redeploy del código actual.

---

## 1. Frontend → Vercel  ⬅️ tarea principal

**Variables de entorno necesarias** (Project Settings → Environment Variables):
- `VITE_SUPABASE_URL` = la URL del proyecto Supabase (Settings → API → Project URL)
- `VITE_SUPABASE_ANON_KEY` = la clave `anon public` (Settings → API)

> Los valores reales están en tu `.env.local` (NO se versiona). Cópialos de ahí o del dashboard de Supabase.

### Opción A — Importar el repo de GitHub (recomendada, autodespliegue)
1. Entra a https://vercel.com → **Add New… → Project → Import Git Repository**.
2. Autoriza GitHub y elige `Rohanses/edumaestro-bolivia`.
3. Vercel detecta **Vite** automáticamente. Build: `npm run build` · Output: `dist`.
4. En **Environment Variables** agrega `VITE_SUPABASE_URL` y `VITE_SUPABASE_ANON_KEY`.
5. **Deploy**. A partir de ahí, cada `git push` a `main` redepliega solo.

### Opción B — Vercel CLI
```sh
npm i -g vercel
vercel login
vercel link            # vincula la carpeta a un proyecto Vercel
vercel env add VITE_SUPABASE_URL
vercel env add VITE_SUPABASE_ANON_KEY
vercel --prod          # despliega a producción
```

`vercel.json` ya incluye el rewrite SPA y las cabeceras de seguridad (CSP compatible con
`rxoytgfxibpdzdxgynkb.supabase.co` https+wss, HSTS, etc.). **No hay que tocar nada ahí.**

> ⚠️ Si cambia el proyecto Supabase, actualizar el dominio en la CSP de `vercel.json`.

---

## 2. Edge Function `generar-pdc` → Supabase  (opcional)

Despliega la versión anclada al catálogo. **Hoy el camino de IA no está conectado a los botones de la app**,
así que esto no cambia lo que el docente ve; hazlo solo si vas a (re)activar la generación con IA.

Requiere la [CLI de Supabase](https://supabase.com/docs/guides/cli) (no está instalada localmente):
```sh
# instalar CLI (Windows): scoop install supabase   o   ver docs
supabase login
supabase link --project-ref rxoytgfxibpdzdxgynkb

# Secreto del backend (NUNCA va al frontend):
supabase secrets set CLAUDE_API_KEY=sk-ant-xxxx
# SUPABASE_URL y SUPABASE_SERVICE_ROLE_KEY se inyectan solos en las Edge Functions.

# --no-verify-jwt: la función valida el JWT manualmente; así el preflight CORS (OPTIONS) no es rechazado.
supabase functions deploy generar-pdc --no-verify-jwt
```

---

## 3. Migración de criterios  (opcional, mejora de datos)

`supabase/migrations/2026-06-22-ampliar-criterios-primaria-comunicacion-3-t1.sql` lleva los criterios de un
contexto al mínimo de la RM. **Revisa los textos** (son borrador pedagógico) y ejecútalo en el **SQL Editor**
de Supabase. Es idempotente. Es un MODELO para replicar a otros contextos.

> El esquema base y los seeds del catálogo **ya están cargados**; no hay que re-ejecutarlos salvo en un
> proyecto Supabase nuevo. Orden si fuera nuevo: `schema.sql` → `catalogo-schema.sql` →
> `schema-secuencias.sql` → `schema-v2.sql` → `admin-schema.sql` → `adaptaciones-schema.sql` → seeds/bundles.

---

## 4. Verificación post-deploy

1. Abre la URL de Vercel → **registro/login** funciona (Auth de Supabase).
2. **Nuevo PDC** → elegir nivel/área/grado → "Generar borrador automático" → se llena desde el catálogo.
3. **Descargar .docx** y **Generar evaluación** funcionan.
4. DevTools → Console: sin errores. Network: las llamadas a `…supabase.co` responden 200.
5. (Opcional) Lighthouse: PWA instalable, sin warnings graves.

---

## 5. Qué requiere TUS credenciales (no se puede delegar)

- Login en **Vercel** y en **Supabase CLI** (cuentas tuyas).
- Las **claves** (`anon`, `service_role`, `CLAUDE_API_KEY`) salen de tu dashboard de Supabase / Anthropic.
- El asistente puede preparar comandos y archivos, pero **no introduce tus credenciales ni hace login por ti**.
