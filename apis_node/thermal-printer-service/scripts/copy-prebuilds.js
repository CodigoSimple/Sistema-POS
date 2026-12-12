/**
 * copy-prebuilds.js
 * Copia los binarios nativos de usb junto al .exe compilado.
 */

"use strict";

const fs   = require("fs");
const path = require("path");

const DIST_DIR   = path.resolve(__dirname, "..", "dist");
const PREBUILD_SRC = path.resolve(__dirname, "..", "node_modules", "usb", "prebuilds");

if (!fs.existsSync(DIST_DIR)) {
  console.log("[copy-prebuilds] dist/ no existe, saltando.");
  process.exit(0);
}

if (!fs.existsSync(PREBUILD_SRC)) {
  console.log("[copy-prebuilds] node_modules/usb/prebuilds no existe, saltando.");
  process.exit(0);
}

const entries = fs.readdirSync(PREBUILD_SRC, { withFileTypes: true });
for (const entry of entries) {
  if (entry.isDirectory()) {
    const targetDir = path.join(DIST_DIR, "prebuilds", entry.name);
    fs.mkdirSync(targetDir, { recursive: true });
    const files = fs.readdirSync(path.join(PREBUILD_SRC, entry.name));
    for (const file of files) {
      const src  = path.join(PREBUILD_SRC, entry.name, file);
      const dest = path.join(targetDir, file);
      fs.copyFileSync(src, dest);
      console.log(`[copy-prebuilds] Copiado: prebuilds/${entry.name}/${file}`);
    }
  } else {
    const src  = path.join(PREBUILD_SRC, entry.name);
    const dest = path.join(DIST_DIR, "prebuilds", entry.name);
    fs.mkdirSync(path.join(DIST_DIR, "prebuilds"), { recursive: true });
    fs.copyFileSync(src, dest);
    console.log(`[copy-prebuilds] Copiado: prebuilds/${entry.name}`);
  }
}

console.log("[copy-prebuilds] Done.");
