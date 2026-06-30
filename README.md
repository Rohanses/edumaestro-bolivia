# EduMaestro Bolivia 🇧🇴

PWA para docentes bolivianos que genera **Planes de Desarrollo Curricular (PDC)** oficiales del
Sistema Educativo Plurinacional (SEP), alineados a la **RM N°0001/2026**, con IA en tiempo real
(Claude, streaming SSE) y exportación al formato Word oficial.

> 🟢 **En producción:** https://pdcfaster.com
> 🛠️ **Para desarrollar/modificar la app, lee primero [`docs/GUIA-DESARROLLO.md`](docs/GUIA-DESARROLLO.md)** — guía maestra con flujo de trabajo, despliegue, DB, auth y trampas conocidas.

## Stack

| Capa | Tecnología |
|---|---|
| Frontend | React 19 · Vite 6 · Tailwind CSS v4 · React Router v7 |
| Backend | Supabase (PostgreSQL + Auth + Edge Functions) |
| IA | Claude API · `claude-sonnet-4-6` · streaming SSE |
| Documentos | `docx` v9 (generación del .docx en el navegador) |
| PWA | vite-plugin-pwa + Workbox (offline-first) |
| Deploy | **Hostinger** (estático) vía **GitHub Actions (FTP)** · Supabase (backend) |

## Puesta en marcha

### 1. Supabase

1. Crea un proyecto en [supabase.com](https://supabase.com).
2. Abre **SQL Editor** y ejecuta el contenido de [`supabase/schema.sql`](supabase/schema.sql)
   (tablas `users` y `pdcs`, RLS y trigger de perfil automático).
3. En **Settings → API** copia la URL del proyecto y la clave `anon`.

### 2. Variables de entorno (frontend)

Edita `.env.local`:

```env
VITE_SUPABASE_URL=https://TU-PROYECTO.supabase.co
VITE_SUPABASE_ANON_KEY=eyJ...
```

### 3. Edge Function (backend)

Requiere la [CLI de Supabase](https://supabase.com/docs/guides/cli):

```sh
supabase login
supabase link --project-ref TU-PROYECTO

# Secretos del backend — NUNCA van al frontend
supabase secrets set CLAUDE_API_KEY=sk-ant-xxxx
# SUPABASE_URL y SUPABASE_SERVICE_ROLE_KEY se inyectan automáticamente en las Edge Functions

# Desplegar (la función valida el JWT manualmente, por eso --no-verify-jwt
# para que el preflight OPTIONS de CORS no sea rechazado)
supabase functions deploy generar-pdc --no-verify-jwt
```

### 4. Frontend en local

```sh
npm install
npm run dev
```

### 5. Deploy (automático)

El despliegue es **automático**: cada `git push` a `main` dispara
[`.github/workflows/deploy.yml`](.github/workflows/deploy.yml), que compila y sube `dist/` a
Hostinger por FTP (sitio en vivo: https://pdcfaster.com). Detalles, secrets y document root en
[`docs/GUIA-DESARROLLO.md`](docs/GUIA-DESARROLLO.md#6-cómo-funciona-el-despliegue).

## Plan freemium

| Plan | Precio | Incluye |
|---|---|---|
| Free | Bs. 0/mes | 3 PDCs/mes · historial 30 días |
| Pro | Bs. 25/mes | PDCs ilimitados · historial completo · todos los niveles |
| Institucional | Bs. 150/mes | Toda la UE · panel del director · multiusuario |

El límite se controla **en la Edge Function** (status 429 → `{ error: "limite_free" }`); el
frontend abre automáticamente el modal de upgrade. Los pagos se gestionan desde el **panel admin**
(`/admin → Pagos`): el docente sube el comprobante del QR y el administrador lo aprueba, activando
Pro por los meses pagados (`users.plan_vence`). Ver [`docs/GUIA-DESARROLLO.md`](docs/GUIA-DESARROLLO.md#11-planes-y-pagos).

## Flujo principal

registro → login → formulario Nuevo PDC (3 pasos) → generación con Claude en streaming →
descarga del `.docx` con formato oficial SEP → guardado en historial.
