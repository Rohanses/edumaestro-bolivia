# Lista de estudiantes en la prueba local

El importador reconoce el curso por columna, por un encabezado `Curso: 4A` o por el nombre de hoja `4A`, en ese orden. Conserva únicamente las columnas de identidad; no convierte las fórmulas de asistencia o calificación del cuaderno en evaluaciones.

Para preparar una lista privada desde la raíz del proyecto:

```powershell
node scripts/preparar-lista-local.mjs "C:\ruta\lista.xlsx"
npm run dev -- --host 127.0.0.1 --port 5178 --strictPort
```

Abrir `http://127.0.0.1:5178/e2e/seguimiento-harness.html?lista=local`.

- El script valida la lista y guarda nombres y cursos en `e2e/private/lista.json`, incluido en este commit local por solicitud expresa del usuario del 11/09/2026. Contiene nombres reales. No copiar esta carpeta a un servidor público.
- La página carga la lista una sola vez en la cuenta de demostración `demo-lista-local` de IndexedDB. Recargar no duplica estudiantes ni reemplaza cambios. Preparar otro archivo no sobrescribe una demostración ya inicializada.
- La demostración está separada de las cuentas reales y no sincroniza con Supabase. Su entrada no forma parte de `dist`.
- El periodo de trabajo se elige en la pantalla; importar estudiantes no crea notas, asistencia ni antecedentes.
- Para retirar registros equivocados, usar la papelera de la demostración. No es necesario editar el Excel original.

La lista suministrada para la revisión del 10 de septiembre de 2026 contiene 229 estudiantes: 4 A (29), 4 B (28), 4 C (29), 5 A (37), 5 B (38), 6 A (34), 6 B (34). No aporta fechas de nacimiento ni RUDE; esos campos permanecen vacíos.

La lista real se versiona en este commit local por solicitud del usuario. El Excel original no se modifica ni se incorpora. La regla general e2e/private/ permanece en .gitignore; únicamente lista.json se añade explícitamente. Las pruebas automatizadas siguen usando nombres ficticios. Este commit no se publica ni se envía al repositorio remoto.
