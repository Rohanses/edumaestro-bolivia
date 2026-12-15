import js from '@eslint/js'
import globals from 'globals'
import react from 'eslint-plugin-react'
import reactHooks from 'eslint-plugin-react-hooks'
import jsxA11y from 'eslint-plugin-jsx-a11y'
import reactRefresh from 'eslint-plugin-react-refresh'
import prettier from 'eslint-config-prettier'

// Configuración plana (flat config) de ESLint para EduMaestro Bolivia.
// Pensada para React 19: el nuevo runtime de JSX no requiere importar React,
// por eso se desactivan las reglas clásicas react-in-jsx-scope / react/prop-types.
export default [
  { ignores: ['dist', 'dev-dist', 'node_modules', 'public', 'tmp-*.mjs'] },
  js.configs.recommended,
  {
    files: ['**/*.{js,jsx,mjs,cjs}'],
    languageOptions: {
      ecmaVersion: 2022,
      sourceType: 'module',
      globals: {
        ...globals.browser,
        ...globals.es2021,
        // Vite lo reemplaza al compilar con la fecha y el commit de esta versión.
        __VERSION_APP__: 'readonly',
      },
      parserOptions: {
        ecmaFeatures: { jsx: true },
      },
    },
    settings: {
      react: { version: 'detect' },
    },
    plugins: {
      react,
      'react-hooks': reactHooks,
      'jsx-a11y': jsxA11y,
      'react-refresh': reactRefresh,
    },
    rules: {
      ...react.configs.recommended.rules,
      ...react.configs['jsx-runtime'].rules,
      ...reactHooks.configs.recommended.rules,
      ...jsxA11y.configs.recommended.rules,
      'react/prop-types': 'off',
      // Regla cosmética (comillas/apóstrofos literales en JSX): no aporta en español.
      'react/no-unescaped-entities': 'off',
      // useToast va junto a su ToastProvider a propósito (mismo contexto, ~50
      // pantallas lo importan de ahí): es el patrón de React para un hook de contexto.
      'react-refresh/only-export-components': [
        'warn',
        { allowConstantExport: true, allowExportNames: ['useToast'] },
      ],
      // Permite descartar variables intencionalmente (p.ej. errores capturados sin usar).
      'no-unused-vars': ['warn', { argsIgnorePattern: '^_', varsIgnorePattern: '^_' }],
      // Regla nueva de react-hooks v7 (estilo React Compiler). El código actual usa
      // setState en efectos para restaurar borradores / sincronizar perfil: válido pero
      // mejorable. Se deja como advertencia (backlog Nivel 2), no bloquea el build.
      'react-hooks/set-state-in-effect': 'warn',
      // Accesibilidad: el plugin queda activo, pero estas reglas marcan markup existente
      // que requiere una pasada de a11y dedicada (Lighthouse, Nivel 3). Como advertencia
      // para no bloquear el flujo de Nivel 1 (fundamentos) sin perder visibilidad.
      'jsx-a11y/label-has-associated-control': ['warn', { depth: 4 }],
      'jsx-a11y/click-events-have-key-events': 'warn',
      'jsx-a11y/no-static-element-interactions': 'warn',
      'jsx-a11y/no-noninteractive-element-interactions': 'warn',
    },
  },
  // Scripts de Node (carga de catálogo, utilidades), archivos de configuración y
  // pruebas E2E de Playwright: contexto Node (usan process, etc.), no navegador.
  {
    files: ['**/scripts/**/*.{js,mjs,cjs}', '**/*.config.js', '*.{mjs,cjs}', 'e2e/**/*.js'],
    languageOptions: {
      globals: { ...globals.node },
    },
  },
  // Desactiva las reglas de formato que entran en conflicto con Prettier.
  prettier,
]
