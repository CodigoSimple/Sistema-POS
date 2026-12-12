/**
 * patch-pkg.js
 * Parchea paquetes ESM para que pkg pueda resolverlos.
 * - Modifica package.json (type, main, elimina exports condicionales)
 * - Modifica JS que usan subpath exports para usar rutas directas
 */

"use strict";

const fs   = require("fs");
const path = require("path");

// ── Parches de package.json ──────────────────────────────────────────────
const patches = {
  "@jimp/plugin-print": {
    main: "./dist/commonjs/index.js",
    type: "commonjs",
  },
  "@jimp/core": {
    main: "./dist/commonjs/index.js",
    type: "commonjs",
  },
  "@jimp/types": {
    main: "./dist/commonjs/index.js",
    type: "commonjs",
  },
  "@jimp/utils": {
    main: "./dist/commonjs/index.js",
    type: "commonjs",
  },
  "@jimp/js-png": {
    main: "./dist/commonjs/index.js",
    type: "commonjs",
  },
  "@jimp/js-jpeg": {
    main: "./dist/commonjs/index.js",
    type: "commonjs",
  },
  "@jimp/js-bmp": {
    main: "./dist/commonjs/index.js",
    type: "commonjs",
  },
  "@jimp/js-gif": {
    main: "./dist/commonjs/index.js",
    type: "commonjs",
  },
  "@jimp/js-tiff": {
    main: "./dist/commonjs/index.js",
    type: "commonjs",
  },
  "@jimp/plugin-blit": {
    main: "./dist/commonjs/index.js",
    type: "commonjs",
  },
  "@jimp/plugin-blur": {
    main: "./dist/commonjs/index.js",
    type: "commonjs",
  },
  "@jimp/plugin-circle": {
    main: "./dist/commonjs/index.js",
    type: "commonjs",
  },
  "@jimp/plugin-color": {
    main: "./dist/commonjs/index.js",
    type: "commonjs",
  },
  "@jimp/plugin-contain": {
    main: "./dist/commonjs/index.js",
    type: "commonjs",
  },
  "@jimp/plugin-cover": {
    main: "./dist/commonjs/index.js",
    type: "commonjs",
  },
  "@jimp/plugin-crop": {
    main: "./dist/commonjs/index.js",
    type: "commonjs",
  },
  "@jimp/plugin-displace": {
    main: "./dist/commonjs/index.js",
    type: "commonjs",
  },
  "@jimp/plugin-dither": {
    main: "./dist/commonjs/index.js",
    type: "commonjs",
  },
  "@jimp/plugin-fisheye": {
    main: "./dist/commonjs/index.js",
    type: "commonjs",
  },
  "@jimp/plugin-flip": {
    main: "./dist/commonjs/index.js",
    type: "commonjs",
  },
  "@jimp/plugin-hash": {
    main: "./dist/commonjs/index.js",
    type: "commonjs",
  },
  "@jimp/plugin-mask": {
    main: "./dist/commonjs/index.js",
    type: "commonjs",
  },
  "@jimp/plugin-quantize": {
    main: "./dist/commonjs/index.js",
    type: "commonjs",
  },
  "@jimp/plugin-resize": {
    main: "./dist/commonjs/index.js",
    type: "commonjs",
  },
  "@jimp/plugin-rotate": {
    main: "./dist/commonjs/index.js",
    type: "commonjs",
  },
  "@jimp/plugin-threshold": {
    main: "./dist/commonjs/index.js",
    type: "commonjs",
  },
  "@jimp/diff": {
    main: "./dist/commonjs/index.js",
    type: "commonjs",
  },
  "@jimp/file-ops": {
    main: "./dist/commonjs/index.js",
    type: "commonjs",
  },
  "jimp": {
    main: "./dist/commonjs/index.js",
    type: "commonjs",
  },
};

for (const [pkgName, overrides] of Object.entries(patches)) {
  const pkgPath = path.resolve(__dirname, "..", "node_modules", pkgName, "package.json");
  if (!fs.existsSync(pkgPath)) {
    console.log(`[patch-pkg] SKIP (not found): ${pkgName}`);
    continue;
  }
  const pkg = JSON.parse(fs.readFileSync(pkgPath, "utf8"));
  let changed = false;
  for (const [key, value] of Object.entries(overrides)) {
    if (JSON.stringify(pkg[key]) !== JSON.stringify(value)) {
      pkg[key] = value;
      changed = true;
    }
  }
  // Eliminar exports para que pkg no intente resolver subpaths
  if (pkg.exports) {
    delete pkg.exports;
    changed = true;
  }
  if (changed) {
    fs.writeFileSync(pkgPath, JSON.stringify(pkg, null, 2) + "\n");
    console.log(`[patch-pkg] PATCHED: ${pkgName}`);
  } else {
    console.log(`[patch-pkg] OK: ${pkgName}`);
  }
}

// ── Parches de código JS (subpath exports → rutas directas) ──────────────
const jsPatches = [
  // jimp/dist/commonjs/index.js: require("@jimp/plugin-print/load-font")
  {
    file: "node_modules/jimp/dist/commonjs/index.js",
    from: 'require("@jimp/plugin-print/load-font")',
    to:   'require("@jimp/plugin-print/dist/commonjs/load-font.js")',
  },
  // usb/dist/usb/bindings.js: node-gyp-build en pkg
  {
    file: "node_modules/usb/dist/usb/bindings.js",
    from: "const usb = require('node-gyp-build')(process.env.NODE_USB_PATH || (0, path_1.join)(__dirname, '..', '..'));",
    to:   "const usb = require('node-gyp-build')(process.env.NODE_USB_PATH || (0, path_1.join)(__dirname, '..', '..'));\nprocess.env.USB_PREBUILD = process.env.USB_PREBUILD || (typeof process.pkg !== 'undefined' ? (0, path_1.join)(require('path').dirname(process.execPath), 'prebuilds') : undefined);",
  },
];

for (const { file, from, to } of jsPatches) {
  const filePath = path.resolve(__dirname, "..", file);
  if (!fs.existsSync(filePath)) {
    console.log(`[patch-pkg] JS SKIP (not found): ${file}`);
    continue;
  }
  let content = fs.readFileSync(filePath, "utf8");
  if (content.includes(from)) {
    content = content.split(from).join(to);
    fs.writeFileSync(filePath, content, "utf8");
    console.log(`[patch-pkg] JS PATCHED: ${file}`);
  } else {
    console.log(`[patch-pkg] JS OK (no match): ${file}`);
  }
}

console.log("[patch-pkg] Done.");
