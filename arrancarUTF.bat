@echo off
title Sistema POS - Iniciando servicios...
cd /d "%~dp0"
echo ========================================
echo  Iniciando Sistema POS - Punto de Venta
echo ========================================
echo.

REM -- 1. MariaDB -----------------------------------------------------------
echo [1/6] Iniciando MariaDB (puerto 3307)...
start /B /MIN mariaDB\bin\mysqld.exe --defaults-file=mariaDB\data\my.ini
if errorlevel 1 (
    echo ERROR: No se pudo iniciar MariaDB
    pause
    exit /b 1
)

REM Esperar a que MariaDB este lista
echo        Esperando a que MariaDB se inicialice...
timeout /t 4 /nobreak >nul

REM -- 2. Thermal Printer Service --------------------------------------------
echo [2/6] Iniciando Thermal Printer Service (puerto 3000)...
:: 1. Configura la ruta de tu Node portable
set "NODE_PORTABLE=C:\SISTEMA_POSv1_LOCAL\node\node-v24.18.0-win-x64"
:: 2. Configura la ruta exacta de tu proyecto (donde esta el package.json)
set "PROYECTO_DIR=C:\SISTEMA_POSv1_LOCAL\apis_node\thermal-printer-service"
:: 3. Anade Node al entorno temporal de esta ventana
set "PATH=%NODE_PORTABLE%;%PATH%"
:: 4. Salta directamente a la carpeta de tu proyecto
cd /d "%PROYECTO_DIR%"
:: 5. Valida si realmente existe el package.json antes de correr npm
if not exist "package.json" (
    echo [ERROR] No se encontro el archivo package.json en: %PROYECTO_DIR%
    goto final
)
echo Iniciando proyecto en %PROYECTO_DIR%...
pushd "%PROYECTO_DIR%"
REM start "ThermalPrinter" cmd /k "npm start"
start /B /MIN cmd /c "npm start"
popd

REM Volver a la carpeta base del sistema para los siguientes pasos
cd /d "%~dp0"

REM -- 3. REST API ------------------------------------------------------------
echo [3/6] Iniciando REST API (puerto 8000)...
start /B /MIN php\php.exe -S localhost:8000 apis_php\api\router.php
if errorlevel 1 (
    echo ERROR: No se pudo iniciar REST API
    pause
    exit /b 1
)

REM -- 4. GraphQL API -----------------------------------------------------------
echo [4/6] Iniciando GraphQL API (puerto 8001)...
start /B /MIN php\php.exe -S localhost:8001 -t apis_php\apiGeneralPOS
if errorlevel 1 (
    echo ERROR: No se pudo iniciar GraphQL API
    pause
    exit /b 1
)

REM -- 5. Frontend --------------------------------------------------------------
echo [5/6] Iniciando Frontend (puerto 4200)...
start /B /MIN php\php.exe -S localhost:4200 -t frontEnd\sistemaPOSv1.0
if errorlevel 1 (
    echo ERROR: No se pudo iniciar Frontend
    pause
    exit /b 1
)

start "" "http://localhost:4200/"

echo.
echo ========================================
echo  Todos los servicios estan en ejecucion.
echo ========================================
echo.
echo  Frontend:           http://localhost:4200/
echo  REST API:           http://localhost:8000/api/
echo  GraphQL API:        http://localhost:8001/apiGeneralPOS/index.php
echo  Thermal Printer:    http://localhost:3000/
echo  MariaDB:            localhost:3307
echo.
echo ========================================
echo  Presiona cualquier tecla para detener
echo  todos los servicios...
echo ========================================
pause >nul

echo.
echo Deteniendo servicios...
REM Detener MariaDB de forma segura
echo        Deteniendo MariaDB...
mariaDB\bin\mysqladmin.exe -u root shutdown 2>nul

REM Forzar cierre de procesos restantes
echo        Deteniendo PHP...
taskkill /F /IM php.exe >nul 2>&1
echo        Deteniendo Thermal Printer Service...
taskkill /F /IM node.exe >nul 2>&1

echo.
echo Servicios detenidos correctamente.
echo Presiona cualquier tecla para cerrar...
pause >nul
exit /b 0

:final
pause
exit /b 1
