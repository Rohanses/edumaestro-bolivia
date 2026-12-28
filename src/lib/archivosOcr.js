/**
 * Qué archivos de Tesseract copia el build a dist/ocr (ver vite.config.js) y de
 * dónde salen. Se sirven desde el propio sitio porque la política de seguridad
 * (public/.htaccess) no deja cargar código ni datos de otros dominios.
 *
 * Sólo las variantes LSTM del motor (el modo que se usa, oem 1): el navegador
 * elige una según lo que sepa hacer (SIMD relajado, SIMD o ninguno). Las otras
 * tres variantes pesarían ~12 MB más en cada deploy y nadie las pediría.
 *
 * El idioma es «best_int» (2 MB): casi lo mismo que el «4.0.0» de 8 MB para
 * letra de imprenta, a un cuarto de lo que baja el celular.
 */
export const ARCHIVOS_OCR = [
  ['tesseract.js/dist/worker.min.js', 'worker.min.js'],
  ['tesseract.js-core/tesseract-core-relaxedsimd-lstm.wasm.js', 'core/tesseract-core-relaxedsimd-lstm.wasm.js'],
  ['tesseract.js-core/tesseract-core-simd-lstm.wasm.js', 'core/tesseract-core-simd-lstm.wasm.js'],
  ['tesseract.js-core/tesseract-core-lstm.wasm.js', 'core/tesseract-core-lstm.wasm.js'],
  ['@tesseract.js-data/spa/4.0.0_best_int/spa.traineddata.gz', 'lang/spa.traineddata.gz'],
]
