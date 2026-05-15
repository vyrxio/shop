@echo off
echo Starting Vyntra...
echo.

REM Start API server in a new terminal window
start "Vyntra API (port 8080)" cmd /k "cd /d %~dp0 && artifacts\api-server\node_modules\.bin\tsx.CMD artifacts\api-server\src\index.ts"

REM Wait briefly for API to start
timeout /t 3 /nobreak >nul

REM Start Vite frontend in another terminal window
start "Vyntra Frontend (port 5173)" cmd /k "cd /d %~dp0\artifacts\vyntra && node_modules\.bin\vite.CMD --config vite.config.ts --host 0.0.0.0"

echo.
echo Both servers starting...
echo.
echo   Frontend: http://localhost:5173
echo   API:      http://localhost:8080/api
echo.
echo   Admin login: admin@vyntra.gg / admin123
echo   Coupon code: VYNTRA10
echo.
