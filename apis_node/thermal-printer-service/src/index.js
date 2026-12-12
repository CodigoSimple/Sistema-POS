/**
 * index.js
 * Punto de entrada del microservicio.
 * Carga la configuración, crea el servidor Express y lo pone a escuchar.
 */

"use strict";

require("dotenv").config();

const express = require("express");
const cors    = require("cors");
const path    = require("path");
const fs      = require("fs");
const { createRouter } = require("./routes");

// ── Directorio base: si es .exe (pkg), usar la carpeta donde está el ejecutable ──
const BASE_DIR = process.pkg
  ? path.dirname(process.execPath)
  : __dirname;

// ── Configuración desde .env ──────────────────────────────────────────────
const config = {
  port        : parseInt(process.env.PORT, 10)        || 3000,
  vendorId    : parseInt(process.env.USB_VENDOR_ID,  16) || 0x0416,
  productId   : parseInt(process.env.USB_PRODUCT_ID, 16) || 0x5011,
  printerWidth: parseInt(process.env.PRINTER_WIDTH,  10) || 32,
  uploadsDir  : path.resolve(process.env.UPLOADS_DIR  || path.join(BASE_DIR, "uploads")),
};

// ── Asegurar que exista la carpeta de imágenes ────────────────────────────
if (!fs.existsSync(config.uploadsDir)) {
  fs.mkdirSync(config.uploadsDir, { recursive: true });
  console.log(`[init] Carpeta de uploads creada: ${config.uploadsDir}`);
}

// ── Servidor Express ──────────────────────────────────────────────────────
const app = express();

// Habilitar CORS para el frontend en Angular (localhost:4200)
const corsOptions = {
  origin: "http://localhost:4200",
  credentials: true,
};
app.use(cors(corsOptions));

// Manejar preflight OPTIONS explícitamente
app.options("*", cors(corsOptions));

// Parsear JSON; aumentar límite para imágenes base64
app.use(express.json({ limit: "10mb" }));

// Montar rutas
app.use("/", createRouter(config));

// Manejador global de errores (evita que el proceso muera por errores no capturados)
app.use((err, _req, res, _next) => {
  console.error("[express] Error no manejado:", err.message);
  res.status(500).json({ ok: false, error: "Error interno del servidor." });
});

// ── Iniciar servidor ──────────────────────────────────────────────────────
app.listen(config.port, () => {
  console.log("╔══════════════════════════════════════════╗");
  console.log("║   Thermal Printer Service  — Iniciado   ║");
  console.log("╠══════════════════════════════════════════╣");
  console.log(`║  Puerto     : ${String(config.port).padEnd(27)}║`);
  console.log(`║  Vendor ID  : 0x${config.vendorId.toString(16).toUpperCase().padEnd(25)}║`);
  console.log(`║  Product ID : 0x${config.productId.toString(16).toUpperCase().padEnd(25)}║`);
  console.log(`║  Ancho      : ${String(config.printerWidth + " cols").padEnd(27)}║`);
  console.log(`║  Uploads    : ${String(config.uploadsDir).slice(0, 27).padEnd(27)}║`);
  console.log("╚══════════════════════════════════════════╝");
});

// ── Manejo de errores de proceso (no detener pm2) ─────────────────────────
process.on("uncaughtException",  (err) => console.error("[process] uncaughtException:", err.message));
process.on("unhandledRejection", (err) => console.error("[process] unhandledRejection:", err));
