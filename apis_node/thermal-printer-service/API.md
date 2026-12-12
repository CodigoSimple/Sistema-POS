# Thermal Printer Service — Documentación para Frontend

Microservicio REST para control de impresoras térmicas ESC/POS vía USB.

---

## Endpoints

### `POST /images` — Subir imagen

Convierte una imagen base64 a PNG en escala de grises, la redimensiona al ancho máximo del papel (384px para 58mm) y la guarda para su posterior impresión.

**Body:**
```json
{
  "id": "mi-imagen",
  "img": "data:image/png;base64,iVBORw0KGgo..."
}
```

**Respuesta exitosa (201):**
```json
{
  "ok": true,
  "file": "mi-imagen.png"
}
```

**Posibles errores:**
| Código | Causa |
|--------|-------|
| 400 | Falta `id` o `img`, o base64 inválido |
| 500 | Error al procesar la imagen |

---

### `POST /print` — Imprimir

Envía un conjunto de instrucciones a la impresora. Las imágenes deben haber sido subidas antes con `POST /images`.

**Body:** Array de instrucciones (se procesan en orden secuencial):

```json
[
  { "type": "title",  "value": "TICKET DE VENTA" },
  { "type": "separador" },
  { "type": "key-value", "name": "Producto", "value": "$150.00" },
  { "type": "key-value", "name": "IVA",      "value": "$28.50" },
  { "type": "separador" },
  { "type": "text",   "value": "Gracias por su compra" },
  { "type": "imagen", "value": "mi-imagen" },
  { "type": "codigoB", "value": "1234567890" },
  { "type": "spacer", "value": 3 }
]
```

**Tipos de instrucción disponibles:**

| type | value | name | Descripción |
|------|-------|------|-------------|
| `title` | texto | — | Texto centrado, negrita, tamaño doble |
| `text` | texto | — | Texto normal alineado a la izquierda |
| `key-value` | valor | etiqueta | Formato `Etiqueta......Valor` con puntos |
| `separador` | — | — | Línea de guiones (ancho completo) |
| `spacer` | número | — | Avanza N líneas en blanco (default: 1) |
| `imagen` | ID de imagen | — | Imprime imagen previamente subida |
| `codigoB` | código | — | Código de barras CODE39 centrado |

**Respuesta exitosa (200):**
```json
{
  "ok": true,
  "printed": 7
}
```

`printed` indica cuántas instrucciones se procesaron.

**Posibles errores:**
| Código | Causa |
|--------|-------|
| 400 | Body no es un array o está vacío |
| 500 | Error de comunicación USB, timeout o impresora no encontrada |

---

### `GET /health` — Estado del servicio

**Respuesta:**
```json
{
  "ok": true,
  "service": "thermal-printer-service",
  "uptime": 1234.56
}
```

---

## Flujo típico desde el frontend

```
1. POST /images  ← subir imagen(es) (opcional)
2. POST /print   ← enviar instrucciones con type:"imagen" si corresponde
```

---

## Consideraciones técnicas

- **Límite de JSON:** 10 MB (suficiente para imágenes base64).
- **Cola de impresión:** Los trabajos se ejecutan en serie. Si uno falla, el siguiente continúa.
- **Timeouts:** 5s para abrir USB, 8s para escribir, 10s para cerrar.
- **Impresora requerida:** Conectada por USB, con driver WinUSB/Zadig en Windows. Configurar `USB_VENDOR_ID` y `USB_PRODUCT_ID` en `.env`.
