/**
 * ecosystem.config.js
 * Configuración de PM2 para ejecutar el servicio en segundo plano.
 * Uso: pm2 start ecosystem.config.js
 */
module.exports = {
  apps: [
    {
      name        : "thermal-printer",
      script      : "src/index.js",
      watch       : false,
      restart_delay: 3000,        // esperar 3 s antes de reintentar
      max_restarts : 10,
      env: {
        NODE_ENV: "production",
      },
      // Guardar logs en la carpeta del proyecto
      out_file    : "./logs/out.log",
      error_file  : "./logs/error.log",
      merge_logs  : true,
      log_date_format: "YYYY-MM-DD HH:mm:ss",
    },
  ],
};
