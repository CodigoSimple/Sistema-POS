/**
 * routes.js
 * Define los endpoints REST del microservicio.
 */

"use strict";

const express = require("express");
const path    = require("path");
const fs      = require("fs");
const { Jimp, PNGColorType } = require("jimp");
const { printJob } = require("./printer");

function createRouter(config) {
  const router = express.Router();

  // ──────────────────────────────────────────────────────────────────────
  // POST /images
  // Recibe base64, normaliza a PNG RGB 24-bit (sin canal alfa)
  // y guarda como [id].png en uploadsDir
  // ──────────────────────────────────────────────────────────────────────
  router.post("/images", async (req, res) => {
    const { id, img } = req.body;

    if (!id || !img) {
      return res.status(400).json({
        ok: false,
        error: 'Se requieren los campos "id" e "img".',
      });
    }

    const base64Data = img.replace(/^data:image\/\w+;base64,/, "");

    if (!/^[A-Za-z0-9+/=]+$/.test(base64Data)) {
      return res.status(400).json({ ok: false, error: "El campo img no contiene base64 válido." });
    }

    try {
      const inputBuffer = Buffer.from(base64Data, "base64");

      // Leer con Jimp v1, escalar al ancho de la impresora y convertir a grises
      const image = await Jimp.read(inputBuffer);
      const MAX_WIDTH = 384; // 58mm a 203.2 dpi ≈ 384px
      if (image.bitmap.width > MAX_WIDTH) {
        image.resize({ w: MAX_WIDTH });
      }
      image.greyscale();
      const outputBuffer = await image.getBuffer("image/png", {
        colorType: PNGColorType.COLOR, // 2 = RGB, descarta canal alfa
      });

      const outPath = path.resolve(config.uploadsDir, `${id}.png`);
      fs.writeFileSync(outPath, outputBuffer);

      console.log(`[images] Imagen guardada y normalizada: ${id}.png (${outputBuffer.length} bytes)`);
      return res.status(201).json({ ok: true, file: `${id}.png` });
    } catch (err) {
      console.error(`[images] Error al procesar imagen: ${err.message}`);
      return res.status(500).json({
        ok: false,
        error: `No se pudo procesar la imagen: ${err.message}`,
      });
    }
  });

  // ──────────────────────────────────────────────────────────────────────
  // POST /print
  // ──────────────────────────────────────────────────────────────────────
  router.post("/print", async (req, res) => {
    const instructions = req.body;

    if (!Array.isArray(instructions) || instructions.length === 0) {
      return res.status(400).json({
        ok: false,
        error: "El body debe ser un array no vacío de instrucciones.",
      });
    }

    try {
      await printJob(instructions, config);
      console.log(`[print] Trabajo completado (${instructions.length} instrucciones).`);
      return res.json({ ok: true, printed: instructions.length });
    } catch (err) {
      console.error(`[print] Error de impresión: ${err.message}`);
      return res.status(500).json({
        ok: false,
        error: err.message || "Error desconocido al imprimir.",
      });
    }
  });

  // ──────────────────────────────────────────────────────────────────────
  // GET /health
  // ──────────────────────────────────────────────────────────────────────
  router.get("/health", (_req, res) => {
    res.json({ ok: true, service: "thermal-printer-service", uptime: process.uptime() });
  });

  return router;
}

module.exports = { createRouter };
