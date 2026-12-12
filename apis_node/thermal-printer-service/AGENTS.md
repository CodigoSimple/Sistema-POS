# AGENTS.md — Thermal Printer Service

## Comandos de Build / Lint / Test

Este es un proyecto Node.js/Express simple **sin paso de build, sin linter, sin framework de tests**.

| Comando | Propósito |
|---------|-----------|
| `npm start` | Iniciar servidor de producción |
| `npm run dev` | Modo desarrollo con reinicio automático (nodemon) |
| `npm run pm2:start` | Iniciar mediante PM2 |
| `npm run pm2:stop` | Detener proceso PM2 |
| `npm run pm2:logs` | Ver logs de PM2 |

No hay comandos de lint ni test. Si agregas tests, usa un framework acorde a la simplicidad del proyecto (ej. `node:test` integrado, o `vitest`). Si agregas linting, prefiere `eslint` con configuración `standard`. En cualquier caso, agrega el script correspondiente en `package.json`.

## Estilo de Código

### Lenguaje y Runtime
- **JavaScript (ES2020+)**, módulos CommonJS (`require`/`module.exports`)
- Node.js >= 18.0.0
- Todo archivo fuente comienza con `"use strict";`

### Imports
- `require` al inicio del archivo, sin `import`/`export`
- Orden: paquetes de terceros → built-ins de Node (`path`, `fs`) → módulos locales (`./printer`)
- Sin líneas en blanco entre grupos de require; alinear nombres de variables con espacios
- Destructurar exports de módulos locales: `const { createRouter } = require("./routes")`

### Strings
- Solo **comillas dobles** (`"`). Template literals (`` ` ``) solo para interpolación.
- Sin comillas simples en el código fuente.

### Punto y coma & Llaves
- Punto y coma al final de cada sentencia (sin ASI).
- Estilo egipcio/OTBS (llave de apertura en la misma línea).
- Usar siempre llaves en `if`/`else` (incluso una sola línea).
- `catch` en su propia línea.

### Espaciado y Sangría
- **Sangría de 2 espacios** (sin tabs).
- Espacios dentro de literales de objeto: `{ ok: true, file: x }`.
- Espacios alrededor de operadores: `const x = a + b`.
- Sin espacios internos en paréntesis de llamadas a funciones.

### Convenciones de Nombres
- **camelCase** para variables, funciones, parámetros, claves de objeto.
- **UPPER_SNAKE_CASE** para constantes: `const WRITE_TIMEOUT_MS = 8000;`.
- Guion bajo inicial para funciones "privadas": `_executePrintJob`, `_processInstruction`.
- Parámetros de callback no usados con guion bajo: `(_req, res, _next)`.
- Nombres de archivo: `kebab-case.js` en minúsculas (ej. `ecosystem.config.js`).

### Funciones
- `async`/`await` para todo flujo asíncrono.
- Funciones flecha para callbacks inline y manejadores de rutas.
- Palabra clave `function` para funciones de nivel superior / exportadas.
- Estilo `async function` (no flecha asignada a variable).

### Manejo de Errores
- Todo manejador de ruta asíncrono envuelto en try/catch; errores enviados como:
  ```js
  res.status(500).json({ ok: false, error: "mensaje legible" });
  ```
- Respuestas exitosas siempre incluyen `ok: true`.
- Operaciones USB envueltas en `Promise.race` con timeout (5s open, 8s write, 10s close).
- Cola de impresión con encadenamiento a prueba de fallos: `printQueue = job.catch(() => {})` para que un trabajo fallido nunca rompa la cola.
- Helper `safeClose()` traga errores de cierre para que la limpieza tras fallo no lance excepción.
- Middleware global de error Express en `src/index.js:41`.
- Manejadores a nivel de proceso para `uncaughtException` / `unhandledRejection` (solo log, no salir).

### Logging en Consola
- Etiquetas con corchetes: `[init]`, `[images]`, `[print]`, `[printer]`, `[express]`, `[process]`.
- Ejemplo: `console.log("[images] Imagen guardada:", id);`
- Divisores de sección: `// ── Título de sección ──`.
- Comentario bloque JSDoc `/** ... */` al inicio de cada archivo fuente.

### Configuración
- Toda la configuración fluye a través de `.env` → `process.env` → objeto `config` → pasado como parámetro de función.
- Sin valores hardcodeados en el código fuente.
- Campos del objeto `config` usan valores por defecto con `||`.

### Envoltorio de Respuesta (API REST)
- Siempre `{ ok: true/false, ... }`.
- Error: `{ ok: false, error: "mensaje" }`.
- Éxito: `{ ok: true, <campos de datos> }`.

### Arquitectura del Proyecto
- Monoproceso, sin clustering. Un servidor Express vinculando un puerto.
- Directorio de uploads creado automáticamente al inicio si no existe.
- Trabajos de impresión serializados mediante cola de promesas encadenadas (`let printQueue = Promise.resolve()`).
- Cada trabajo de impresión crea una instancia USB nueva.

### Dependencias
| Paquete | Versión | Propósito |
|---------|---------|-----------|
| express | ^4.19.2 | Servidor HTTP |
| @node-escpos/core | 0.6.0 | Protocolo de impresora ESC/POS |
| @node-escpos/usb-adapter | 0.3.1 | Transporte USB para ESC/POS (WinUSB/Zadig) |
| jimp | ^1.6.0 | Procesamiento de imágenes (base64→RGB PNG) |
| dotenv | ^16.4.5 | Carga de configuración .env |
| nodemon | ^3.1.3 (dev) | Reinicio automático en cambios |
| pkg | ^5.8.1 (global) | Empaquetado a .exe |

### Generación de .exe (pkg)
- **Comando:** `npm run build:exe` (o manual: `pkg src/index.js --targets node18-win-x64 --output dist/thermal-printer-service.exe --public`)
- El `.exe` se genera en `dist/` (~57 MB).
- Al distribuir, **incluir obligatoriamente** al lado del `.exe`:
  - `.env` (configuración)
  - Carpeta `uploads/` (se crea sola al iniciar, pero debe existir el directorio padre)
- El `.exe` usa `process.pkg` para detectar si está empaquetado: si es así, `BASE_DIR = path.dirname(process.execPath)` (la carpeta donde está el .exe).
- Los bindings nativos USB (`usb` → `node.napi.node`) se incluyen como assets en `package.json > pkg > assets`.
- Las warnings "Failed to make bytecode" en archivos ESM (`.mjs`) de `@node-escpos` y `file-type` son **normales e inocuas** (el código se ejecuta como script plano, sin bytecode).
- **Driver Windows requerido:** La máquina destino necesita el driver **WinUSB** (via Zadig) para la impresora térmica, igual que en modo desarrollo.
- Si `pkg` falla por bindings nativos, alternativa: empaquetar con `ncc build src/index.js -o dist/build && pkg dist/build/index.js` o usar Inno Setup + Node portable.

### Scripts en package.json
- `"build:exe": "pkg src/index.js --targets node18-win-x64 --output dist/thermal-printer-service.exe --public"`

### Al agregar código
- Coincidir exactamente con los patrones existentes (CommonJS, sangría 2 espacios, comillas dobles, etc.)
- Mantener archivos enfocados: `src/index.js` (entrada/config Express), `src/routes.js` (endpoints), `src/printer.js` (lógica ESC/POS).
- Sin TypeScript, sin JSX, sin transpilación.
