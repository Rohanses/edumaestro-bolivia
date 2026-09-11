# Seguimiento educativo: implementación inicial

## Recorrido

`/seguimiento` integra la lista de estudiantes, asistencia, evaluación, objetivos, cuaderno continuo, guía de clase y documentos. `/familias` muestra informes publicados para una cuenta verificada y mensajes asociados. El cuaderno imprimible anterior se conserva en `/cuaderno` y enlaza al seguimiento.

El desarrollo comenzó desde `57b7dc2` en la rama `codex/seguimiento-educativo`. No aplicar SQL a producción antes de publicar el frontend compatible, según la guía del repositorio.

## Funciones implementadas

- Excel/XLS/CSV, PDF con texto o imagen, Word DOCX, imágenes y texto. Word DOC requiere conversión a DOCX. El OCR en español se ejecuta en el navegador con archivos servidos por la propia aplicación. Revisión editable, selección de filas y control de duplicados. Importación transaccional por lote.
- Identidad permanente, corrección de datos, credenciales QR imprimibles, reemplazo de credencial, lector con cámara y alternativa manual. Estados de asistencia A/F/R/L; no registrado no equivale a falta.
- Registros en IndexedDB separados por cuenta y cola de sincronización manual. Reintentos idempotentes, revisión de conflictos y control de versiones. Las retiradas se sincronizan como marcas, preservando historial.
- Evidencias diagnósticas y curriculares separadas, mediciones con protocolo/unidad/contexto/adaptación, estado no evaluado/adaptado/interrumpido. Ocho ámbitos pedagógicos y sugerencias editables de observación inicial y actividades.
- SER 10, SABER 45, HACER 40, AUTO 5 para Educación Regular. Promedio de evidencias válidas de cada dimensión, sin límite fijo de columnas. Sin dato no es cero y no hay total hasta completar las cuatro dimensiones. No se asignan notas por asistencia ni por antecedentes psicológicos. Adaptaciones se registran, pero la conversión automática a nota está deshabilitada: el docente conserva su evidencia y debe definir el criterio curricular aplicable.
- Objetivos individuales, revisión, actividades voluntarias en casa y antecedentes privados con procedencia.
- Referencias versionadas a TGMD-3, Movement ABC-3, DCDQ, YFIT, Move! y estudios de altura. No se reproducen manuales ni baremos propietarios. Las observaciones propias no se presentan como pruebas validadas. La selección clínica, validación local y autorización de instrumentos siguen pendientes de revisión especializada.
- Excel del cuaderno con hojas de estudiantes, asistencia, evidencias, resumen, objetivos y concreción; PDF individual para familias; guía editable en Word. Las exportaciones son instantáneas del registro, no archivos sincronizados de vuelta automáticamente.
- Enlace a PDC guardado, selección de área y semana, conservación del objetivo holístico si existe, objetivo de aprendizaje separado y consulta del texto original. La distribución en actividades y evidencias la revisa el docente. No sustituye los generadores oficiales de PDC.
- Escaneo documental con texto editable, sugerencias de fechas, agenda confirmada y seguimiento de pendientes. Original local y sincronización a bucket privado. El OCR no interpreta automáticamente una fecha como plazo.
- Publicación explícita del informe para un correo confirmado, después de verificar el vínculo familiar; permisos por cuenta, mensajes por informe y revocación. Los reportes son versiones publicadas deliberadamente, no acceso a toda la ficha privada. Se requiere nueva publicación para compartir cambios posteriores. No se enviaron mensajes reales durante desarrollo.

## Activación

1. Instalar dependencias con `npm ci`. `npm run dev` y `npm run build` preparan automáticamente los recursos OCR de `public/ocr` (no se versionan). El modelo español y los motores ocupan aproximadamente 54 MB antes de compresión HTTP; no se precargan todos al abrir la app.
2. Configurar las variables públicas de Supabase existentes en el entorno local. No copiar claves privilegiadas al frontend.
3. Verificar `npm test`, `npm run test:seguimiento-db`, `npm run lint`, `npm run build` y `npx playwright test e2e/seguimiento.spec.js`.
4. Publicar el frontend por el flujo habitual y aplicar `supabase/migrations/20260909222832_seguimiento_educativo.sql`. La migración crea tablas, RPC, historial, políticas y bucket privado; no modifica las tablas ni datos previos. No es un script de ejecución repetida.
5. Probar con cuentas ficticias de docente/familia: sincronizar una lista, registrar, generar reporte, publicar, responder y revocar. Verificar también desde un segundo dispositivo y probar la cámara con credenciales impresas antes de introducir información real.

Sin la migración el trabajo local sigue disponible y la interfaz informa que la sincronización está pendiente. No indica falsamente que esté guardado en la nube. No se debe usar la demo E2E para información real: el arnés solo existe en desarrollo, no entra en `dist` y no evita el login en las rutas de producción.

## Límites y siguientes entregas

- Primer alcance: un docente propietario de sus registros. La administración institucional de varios docentes y el acceso delegado de dirección requieren un modelo institucional adicional; no se atribuye ese permiso a cualquier administrador comercial de la app.
- Biblioteca científica inicial de referencias y observación pedagógica; faltan selección final de batería por edad, capacitación, baremos locales y revisión profesional. No hay detector universal de trastornos, diagnóstico automatizado ni tratamiento psicológico.
- El formato Word de concreción recupera la estructura de las conversaciones “Guías de concreción PDC”; no reproduce aún el diseño ilustrado de 12 páginas ni genera imágenes o actividades por IA.
- El cuaderno nuevo es una vista continua vinculada al registro. No importa de vuelta cambios manuales realizados en un Excel exportado ni altera la plantilla tradicional cobrada con créditos.
- Escáner con entrada de cámara y OCR, sin editor manual de perspectiva/recorte ni garantía de reconocimiento de escritura manuscrita. Listas sin estructura requieren más corrección. PDF máximo 50 páginas; archivos máximo 20 MB.
- La sincronización es manual y los mensajes se consultan al abrir el informe; no hay notificaciones push, servicio de emergencias ni seguimiento permanente.
- Los originales se sincronizan cuando el docente pulsa sincronizar; hasta entonces el equipo de origen contiene la única copia. El navegador debe tener espacio y no eliminar los datos del sitio.
- El portal muestra los 200 informes recientes y hasta 500 mensajes de cada informe. Añadir paginación de navegación para mayor escala.
- No hay compra de licencias ni contratación de servicios en esta implementación. El costo real de alojamiento y almacenamiento depende de uso y plan de Supabase.

## Seguridad y evidencia

RLS separa registros docentes, informes y mensajes. El correo se resuelve solo entre cuentas confirmadas; conocer el QR no concede acceso a datos. Los originales no usan URLs públicas. Se elimina la caché REST compartida antigua de la PWA, porque podría mezclar respuestas autenticadas; los recursos OCR sí pueden cachearse al no contener datos de estudiantes.

`scripts/test-seguimiento-db.mjs` aplica la migración a PostgreSQL embebido PGlite con esquemas Auth/Storage de prueba y verifica aislamiento, mutaciones, historial, publicación, mensajes y revocación. Esto verifica SQL y políticas localmente; no demuestra que la migración se haya aplicado a Supabase ni sustituye un ensayo en el servicio real.
