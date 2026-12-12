# Thermal Printer Service

Microservicio Node.js que actúa como puente HTTP entre cualquier Front-End y una impresora térmica de **58 mm conectada por USB** en Windows. Recibe instrucciones en JSON, las traduce a comandos ESC/POS y gestiona un almacén local de imágenes para impresión.

---

## Tabla de contenidos

1. [Requisitos](#requisitos)
2. [Instalación del driver USB (Zadig)](#instalación-del-driver-usb-zadig)
3. [Instalación del proyecto](#instalación-del-proyecto)
4. [Configuración (.env)](#configuración-env)
5. [Estructura del proyecto](#estructura-del-proyecto)
6. [Ejecución](#ejecución)
7. [API Reference](#api-reference)
   - [GET /health](#get-health)
   - [POST /images](#post-images)
   - [POST /print](#post-print)
8. [Tipos de instrucción ESC/POS](#tipos-de-instrucción-escpos)
9. [Ejemplos con cURL](#ejemplos-con-curl)
10. [Gestión con PM2](#gestión-con-pm2)
11. [Solución de problemas](#solución-de-problemas)
12. [Notas técnicas](#notas-técnicas)

---

## Requisitos

| Herramienta | Versión mínima | Notas |
|---|---|---|
| Node.js | 18.x | [nodejs.org](https://nodejs.org) |
| npm | 8.x | Incluido con Node.js |
| PM2 _(opcional)_ | cualquiera | `npm i -g pm2` |
| Zadig | cualquiera | Solo Windows — [zadig.akeo.ie](https://zadig.akeo.ie) |

---

## Instalación del driver USB (Zadig)

> Este paso es **obligatorio en Windows** antes de iniciar el servicio. Sin él, Node.js no puede acceder al dispositivo USB.

1. Descargar y abrir [Zadig](https://zadig.akeo.ie/).
2. Conectar la impresora por USB y encenderla.
3. En el menú **Options** activar **List All Devices**.
4. Seleccionar la impresora en el desplegable.
5. En el selector de driver elegir **WinUSB**.
6. Clic en **Replace Driver** (o **Install Driver** si es la primera vez).
7. Esperar a que finalice. Listo.

> **Importante:** si en algún momento Windows actualiza el driver automáticamente y la impresora deja de funcionar, repetir este proceso.

---

## Instalación del proyecto

```bash
# 1. Clonar o descomprimir el proyecto
cd thermal-printer-service

# 2. Instalar dependencias
npm install
```

---

## Configuración (.env)

El archivo `.env` en la raíz del proyecto controla todos los parámetros. **No hay valores hardcodeados en el código.**

```env
# Puerto del servidor HTTP
PORT=3000

# IDs USB de la impresora
# Obtenerlos en: Administrador de dispositivos → clic derecho en impresora
# → Propiedades → Detalles → IDs de hardware → buscar VID_XXXX&PID_XXXX
USB_VENDOR_ID=0x0416
USB_PRODUCT_ID=0x5011

# Ancho en columnas de caracteres
# 32 columnas → papel de 58 mm
# 48 columnas → papel de 80 mm
PRINTER_WIDTH=32

# Carpeta donde se guardan las imágenes recibidas (se crea automáticamente)
UPLOADS_DIR=./uploads
```

### Cómo encontrar VendorID y ProductID

**Opción A — Administrador de dispositivos:**
`Win + X` → Administrador de dispositivos → Puertos o Dispositivos USB → clic derecho en la impresora → Propiedades → Detalles → IDs de hardware. Verás algo como `USB\VID_0416&PID_5011`.

**Opción B — Node.js (desde el directorio del proyecto):**
```bash
node -e "const USB = require('@node-escpos/usb-adapter'); console.log(USB.findPrinter())"
```

---

## Estructura del proyecto

```
thermal-printer-service/
│
├── src/
│   ├── index.js          # Punto de entrada: carga config, levanta Express
│   ├── routes.js         # Definición de endpoints REST
│   └── printer.js        # Lógica ESC/POS, cola de impresión, timeouts USB
│
├── uploads/              # Imágenes guardadas via POST /images (auto-creado)
├── logs/                 # Logs de PM2 (auto-creado por PM2)
│
├── .env                  # Configuración de entorno (NO subir a git)
├── .gitignore
├── ecosystem.config.js   # Configuración de PM2
├── package.json
└── README.md
```

---

## Ejecución

### Modo desarrollo (terminal visible, auto-restart al guardar)

```bash
npm run dev
```

### Modo producción (proceso en segundo plano con PM2)

```bash
# Instalar PM2 globalmente (una sola vez)
npm install -g pm2

# Iniciar el servicio
npm run pm2:start

# Hacer que arranque automáticamente al encender Windows
pm2 save
pm2 startup
```

Al iniciar correctamente verás en consola:

```
╔══════════════════════════════════════════╗
║   Thermal Printer Service  — Iniciado   ║
╠══════════════════════════════════════════╣
║  Puerto     : 3000                       ║
║  Vendor ID  : 0x0416                     ║
║  Product ID : 0x5011                     ║
║  Ancho      : 32 cols                    ║
║  Uploads    : C:\...\uploads             ║
╚══════════════════════════════════════════╝
```

---

## API Reference

Todas las rutas aceptan y devuelven `application/json`. El servidor escucha en `http://localhost:{PORT}`.

---

### GET /health

Verifica que el servicio esté activo. Útil para monitoreo o healthchecks de PM2.

**Respuesta 200:**
```json
{
  "ok": true,
  "service": "thermal-printer-service",
  "uptime": 142.5
}
```

---

### POST /images

Recibe una imagen codificada en base64 y la persiste en la carpeta `uploads/` con el nombre `{id}.png`. Las imágenes guardadas pueden referenciarse después en `POST /print` usando su `id`.

**Body:**
```json
{
  "id": "logo",
  "img": "data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAA..."
}
```

| Campo | Tipo | Requerido | Descripción |
|---|---|---|---|
| `id` | string | ✅ | Identificador único. Se usará como nombre de archivo. |
| `img` | string | ✅ | Imagen en base64. Acepta con o sin prefijo `data:image/png;base64,`. |

**Respuesta 201 — éxito:**
```json
{
  "ok": true,
  "file": "logo.png"
}
```

**Respuesta 400 — campos faltantes:**
```json
{
  "ok": false,
  "error": "Se requieren los campos \"id\" e \"img\"."
}
```

---

### POST /print

Envía un trabajo de impresión a la impresora. El body es un **array de instrucciones** que se ejecutan en orden de arriba hacia abajo. Al finalizar, la impresora corta el papel automáticamente.

Los trabajos se encolan internamente — si se reciben varias peticiones simultáneas, se procesan una por una sin perder ninguna.

**Body:**
```json
[
  { "type": "title",     "value": "Mi Tienda" },
  { "type": "separador" },
  { "type": "text",      "value": "Producto A" },
  { "type": "key-value", "name": "Precio", "value": "$100" },
  { "type": "separador" },
  { "type": "imagen",    "value": "logo" },
  { "type": "spacer",    "value": 3 }
]
```

**Respuesta 200 — impresión exitosa:**
```json
{
  "ok": true,
  "printed": 7
}
```

**Respuesta 400 — body inválido:**
```json
{
  "ok": false,
  "error": "El body debe ser un array no vacío de instrucciones."
}
```

**Respuesta 500 — impresora no disponible:**
```json
{
  "ok": false,
  "error": "No se pudo abrir el dispositivo USB: ..."
}
```

> Un error 500 **no detiene el servicio**. La próxima petición se procesará con normalidad.

---

## Tipos de instrucción ESC/POS

Referencia completa de todos los `type` disponibles en `POST /print`:

### `title`
Texto centrado, tamaño doble (2×2) y negrita. Ideal para el nombre del negocio o encabezado del ticket.

```json
{ "type": "title", "value": "Ticket de Venta" }
```

Resultado impreso:
```
      TICKET DE VENTA
```

---

### `separador`
Línea de guiones que ocupa todo el ancho del papel. No requiere campos extra.

```json
{ "type": "separador" }
```

Resultado impreso (con `PRINTER_WIDTH=32`):
```
--------------------------------
```

---

### `text`
Texto alineado a la izquierda en tamaño normal. Para descripciones, notas o cualquier línea libre.

```json
{ "type": "text", "value": "Gracias por su compra" }
```

---

### `key-value`
Dos columnas: `name` a la izquierda y `value` a la derecha, unidos con puntos hasta cubrir el ancho del papel.

```json
{ "type": "key-value", "name": "Subtotal", "value": "$450.00" }
```

Resultado impreso (con `PRINTER_WIDTH=32`):
```
Subtotal................$450.00
```

| Campo | Descripción |
|---|---|
| `name` | Etiqueta izquierda (ej: nombre del producto, concepto) |
| `value` | Valor derecho (ej: precio, cantidad) |

---

### `imagen`
Busca en `uploads/` el archivo `{value}.png` e imprime la imagen centrada. La imagen debe haberse subido previamente con `POST /images`.

```json
{ "type": "imagen", "value": "logo" }
```

> Si la imagen no existe, imprime el texto `[Imagen no encontrada: logo]` en lugar de lanzar error.

---

### `spacer`
Avanza el papel un número de líneas en blanco. Útil para separar secciones o dejar margen antes del corte.

```json
{ "type": "spacer", "value": 3 }
```

| Campo | Descripción |
|---|---|
| `value` | Número de líneas en blanco. Por defecto `1` si se omite. |

---

## Ejemplos con cURL

> En Windows CMD usar `-d @archivo.json` es más confiable que pasar JSON inline.

**1. Crear archivo `test.json`:**
```json
[
  { "type": "title",     "value": "TICKET DE PRUEBA" },
  { "type": "separador" },
  { "type": "text",      "value": "Producto A            x1" },
  { "type": "text",      "value": "Producto B            x2" },
  { "type": "separador" },
  { "type": "key-value", "name": "Subtotal", "value": "$300" },
  { "type": "key-value", "name": "IVA 16%",  "value": "$48"  },
  { "type": "key-value", "name": "TOTAL",    "value": "$348" },
  { "type": "separador" },
  { "type": "text",      "value": "Gracias por su compra" },
  { "type": "spacer",    "value": 4 }
]
```

**2. Ejecutar:**
```bash
# Health check
curl http://localhost:3000/health

# Imprimir ticket
curl -X POST http://localhost:3000/print -H "Content-Type: application/json" -d @test.json

# Subir imagen
curl -X POST http://localhost:3000/images -H "Content-Type: application/json" -d @imagen.json
```

---

## Gestión con PM2

```bash
pm2 start ecosystem.config.js   # Iniciar
pm2 stop thermal-printer         # Detener
pm2 restart thermal-printer      # Reiniciar
pm2 status                       # Ver estado de todos los procesos
pm2 logs thermal-printer         # Ver logs en tiempo real
pm2 logs thermal-printer --lines 100  # Últimas 100 líneas de log
pm2 delete thermal-printer       # Eliminar el proceso de PM2
```

Los logs se guardan en `logs/out.log` (salida estándar) y `logs/error.log` (errores).

---

## Solución de problemas

### `No se pudo abrir el dispositivo USB`
- Verificar que Zadig instaló el driver **WinUSB** correctamente.
- Asegurarse de que la impresora está encendida y conectada.
- Confirmar que `USB_VENDOR_ID` y `USB_PRODUCT_ID` en `.env` coinciden con los de tu impresora.
- En algunos equipos, ejecutar el terminal como **Administrador**.

### `Timeout abriendo dispositivo USB`
- La impresora no responde en 5 segundos. Desconectar y reconectar el cable USB.
- Si ocurre frecuentemente, puede ser un problema de cable o hub USB — probar conectar directamente al PC.

### El servicio responde `ok: true` pero no imprime nada
- Verificar que `PRINTER_WIDTH` coincide con el ancho real del papel.
- Revisar que el papel esté correctamente cargado en la impresora.

### `USB.USB is not a constructor` / `USB is not a constructor`
- Regenerar `node_modules`: borrar la carpeta y ejecutar `npm install` de nuevo.
- Verificar que las versiones en `package.json` son exactamente `"@node-escpos/core": "0.6.0"` y `"@node-escpos/usb-adapter": "0.3.1"`.

### El proceso muere solo en PM2
- Revisar `logs/error.log` para ver la causa.
- `pm2 restart thermal-printer` para reiniciarlo manualmente.

---

## Notas técnicas

### Cola de impresión
Los trabajos de impresión se serializan mediante una cadena de promesas (`printQueue`). Si llegan dos peticiones simultáneas, la segunda espera a que termine la primera. La cola **nunca queda bloqueada** — si un trabajo falla, el siguiente se ejecuta con normalidad.

### Timeouts USB
La librería `@node-escpos/usb-adapter` puede dejar callbacks sin resolver si el dispositivo está en estado inconsistente. El servicio protege cada operación con timeouts independientes:

| Operación | Timeout |
|---|---|
| `device.open()` | 5 segundos |
| `device.write()` por llamada | 8 segundos |
| `printer.close()` (flush + cierre) | 10 segundos |

Si cualquier timeout se dispara, el error se devuelve como respuesta 500 y el puerto USB queda liberado para el siguiente trabajo.

### Límite de payload
El servidor acepta bodies JSON de hasta **10 MB**, suficiente para imágenes en base64 de tamaño razonable para impresión térmica.
