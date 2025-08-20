@echo off
chcp 65001 >nul
echo ========================================
echo    Classroom-AI Development Environment
echo ========================================
echo.

:: Check if Node.js is installed
node --version >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERROR] Node.js not found, please install Node.js first
    echo Download: https://nodejs.org/
    pause
    exit /b 1
)

:: Show Node.js version
echo [OK] Node.js version:
node --version
echo.

:: Check environment config file
if not exist "backend\.env" (
    echo [ERROR] Environment config file backend\.env not found
    echo Please copy backend\.env.example to backend\.env and configure Gemini API key
    pause
    exit /b 1
)

echo [OK] Environment config file found
echo.

:: Check if dependencies are installed
if not exist "backend\node_modules" (
    echo [INFO] Installing backend dependencies...
    cd backend
    npm install
    cd ..
)

if not exist "frontend\node_modules" (
    echo [INFO] Installing frontend dependencies...
    cd frontend
    npm install
    cd ..
)

echo [OK] All dependencies installed
echo.

echo [INFO] Starting development servers...
echo.
echo Important Notes:
echo   1. Backend server will start at http://localhost:3001
echo   2. Frontend server will start at http://localhost:5173
echo   3. Make sure you have configured Gemini API key in backend\.env
echo   4. Use Ctrl+C to stop services
echo.

:: Start backend service in new window
echo [INFO] Starting backend service...
start "Classroom-AI Backend" cmd /k "cd backend && npm run dev"

:: Wait a few seconds for backend to start
timeout /t 3 /nobreak >nul

:: Start frontend service in new window
echo [INFO] Starting frontend service...
start "Classroom-AI Frontend" cmd /k "cd frontend && npm run dev"

echo.
echo [SUCCESS] Development servers started!
echo.
echo Quick Access:
echo   - Frontend App: http://localhost:5173
echo   - Backend API: http://localhost:3001/health
echo.
echo More Information:
echo   - README.md - Project documentation
echo   - docs\QUICK_START.md - Quick start guide
echo.
echo Press any key to close this window...
pause >nul
