/**
 * printer.js
 * Módulo de lógica de impresión ESC/POS.
 */

"use strict";

const { Printer, Image } = require("@node-escpos/core");
const { Jimp } = require("jimp");
const USB  = require("@node-escpos/usb-adapter");
const path = require("path");
const fs   = require("fs");

// Timeout máximo para escribir a la impresora (ms)
const WRITE_TIMEOUT_MS = 8000;

// Cola para serializar trabajos
let printQueue = Promise.resolve();

async function printJob(instructions, config) {
  const job = printQueue.then(() => _executePrintJob(instructions, config));
  printQueue = job.catch(() => {}); // la cola nunca queda rota
  return job;
}

async function _executePrintJob(instructions, config) {
  const { vendorId, productId, printerWidth, uploadsDir } = config;

  // Crear instancia USB fresca en cada trabajo
  const device = new USB(vendorId, productId);

  // Abrir con timeout de seguridad
  await Promise.race([
    new Promise((resolve, reject) => {
      device.open((err) => {
        if (err) return reject(new Error(`No se pudo abrir el dispositivo USB: ${err.message}`));
        resolve();
      });
    }),
    new Promise((_, reject) =>
      setTimeout(() => reject(new Error("Timeout abriendo dispositivo USB")), 5000)
    ),
  ]);

  const printer = new Printer(device, { width: printerWidth });

  // Reemplazar adapter.write con versión que nunca cuelga
  const originalWrite = device.write.bind(device);
  device.write = (data, callback) => {
    let done = false;
    const timer = setTimeout(() => {
      if (!done) { done = true; callback(new Error("Timeout escribiendo a la impresora")); }
    }, WRITE_TIMEOUT_MS);

    originalWrite(data, (err) => {
      if (!done) {
        done = true;
        clearTimeout(timer);
        callback(err);
      }
    });
  };

  const safeClose = () =>
    new Promise((resolve) => {
      try { device.close(() => resolve()); } catch (_) { resolve(); }
    });

  try {
    for (const instruction of instructions) {
      await _processInstruction(printer, instruction, printerWidth, uploadsDir);
    }
    printer.cut();

    // flush + close con timeout global
    await Promise.race([
      printer.close(),
      new Promise((_, reject) =>
        setTimeout(() => reject(new Error("Timeout cerrando impresora")), WRITE_TIMEOUT_MS + 2000)
      ),
    ]);
  } catch (err) {
    await safeClose();
    throw err;
  }
}

async function _processInstruction(printer, instruction, printerWidth, uploadsDir) {
  const { type, value, name } = instruction;

  switch (type) {
    case "title":
      printer.align("ct").style("b").size(2, 2).text(String(value ?? ""))
             .size(1, 1).style("normal").align("lt");
      break;

    case "separador":
      printer.align("lt").text("-".repeat(printerWidth));
      break;

    case "text":
      printer.align("lt").size(1, 1).text(String(value ?? ""));
      break;

    case "key-value": {
      const label = String(name ?? "");
      const val   = String(value ?? "");
      const dots  = Math.max(1, printerWidth - label.length - val.length);
      printer.align("lt").size(1, 1).text(`${label}${".".repeat(dots)}${val}`);
      break;
    }

    case "imagen": {
      const imgPath = path.resolve(uploadsDir, `${value}.png`);
      if (!fs.existsSync(imgPath)) { printer.text(`[Imagen no encontrada: ${value}]`); break; }

      // Cargar la imagen con ESC/POS Image.load (usa Jimp internamente)
      const imgBuffer = fs.readFileSync(imgPath);
      const escposImage = await Image.load(imgBuffer, "image/png");
      printer.align("ct");
      await printer.image(escposImage);
      break;
    }

    case "spacer":
      printer.feed(Number(value) || 1);
      break;

    case "codigoB": {
      const barcode = String(value ?? "");
      if (!barcode) { printer.text("[Código de barras vacío]"); break; }
      printer.align("ct");
      printer.barcode(barcode, "CODE39", {
        font: "b",
        position: "blw",
        width: 3,
        height: 100,
        includeParity: false,
      });
      printer.align("lt");
      break;
    }

    default:
      console.warn(`[printer] Tipo desconocido: "${type}" — omitido.`);
  }
}

module.exports = { printJob };
