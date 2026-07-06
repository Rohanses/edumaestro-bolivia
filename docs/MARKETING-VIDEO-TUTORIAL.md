# 🎬 Video tutorial — material de publicación

**Video:** `PDCFast-tutorial.mp4` (Escritorio · OneDrive\Desktop · 11 MB · 1:47 · 1080×1920 vertical).
Muestra el flujo REAL: búsqueda en Google → registro → PDC de Matemática 3° → Word descargado.
**Regenerarlo:** `node scripts/grabar-tutorial.mjs <carpeta>` (graba webm; convertir con ffmpeg a
MP4 1080×1920). ⚠️ Crea una cuenta demo real con los créditos de bienvenida — al terminar,
borrarla: `DELETE FROM auth.users WHERE email LIKE 'tutorial-demo-%';`

## Audio (ElevenLabs)

**Config:** modelo Eleven Multilingual v2 · voz femenina latina cálida · Stability 50% ·
Similarity 75% · Style 25% · Speed 1.0.

**Texto para pegar (con pausas):**

```
¿Sabías que tu Plan de Desarrollo Curricular puede estar listo en minutos? Mira qué fácil: busca "pdcfast bolivia" en Google, y entra a pdcfaster punto com. <break time="2.0s" />

Toca "Crear mi cuenta gratis". <break time="2.5s" />

Escribe tu nombre, tu correo y una contraseña, y acepta los términos. Al registrarte recibes dos créditos de regalo para tus primeros PDC. <break time="3.0s" /> <break time="3.0s" /> <break time="2.0s" />

¡Y ya estás adentro! Sin trámites, y sin esperas. <break time="2.0s" />

Ahora, los datos de tu clase: nivel, área, grado, paralelo y trimestre. <break time="3.0s" /> <break time="3.0s" /> <break time="2.0s" />

Elige de uno a tres temas del catálogo oficial… <break time="3.0s" /> <break time="2.5s" />

…y deja que PDCFast arme todo el plan por ti: objetivo holístico, objetivo de aprendizaje, y las cuatro semanas con sus secuencias didácticas. <break time="3.0s" /> <break time="1.5s" />

Revisa la vista previa… y descarga tu PDC en Word, listo para presentar. <break time="3.0s" /> <break time="1.0s" />

PDCFast Bolivia. Tu PDC listo en minutos. Regístrate hoy en pdcfaster punto com, y recibe tus dos créditos gratis.
```

## Sincronización (tiempo del video → línea)

| Tiempo | Línea | Escena |
|---|---|---|
| 0:00 | "¿Sabías que…pdcfaster punto com" | Búsqueda en Google |
| 0:11 | "Toca Crear mi cuenta gratis" | Landing |
| 0:17 | "Escribe tu nombre…dos créditos de regalo" | Registro |
| 0:40 | "¡Y ya estás adentro!…" | Dashboard |
| 0:46 | "Ahora, los datos de tu clase…" | Paso 1 |
| 1:02 | "Elige de uno a tres temas…" | Selector de temas |
| 1:15 | "…y deja que PDCFast arme todo el plan…" | Plan generado |
| 1:30 | "Revisa la vista previa…tu PDC en Word" | Vista previa + descarga |
| 1:40 | "PDCFast Bolivia…dos créditos gratis" | Cierre azul |

**Tips:** las pausas `<break>` son aproximadas — montar en CapCut y deslizar líneas si hace
falta (hay aire entre escenas). Alternativa: generar cada línea por separado y colocarla en su
tiempo. Música de fondo suave al ~20% de volumen. El promo animado (25 s) es
`PDCFast-promo.mp4` (también en el Escritorio; se regenera con `scripts/grabar-promo.mjs`).
