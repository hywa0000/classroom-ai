@echo off
echo Starting Classroom-AI Development Environment...
echo.

:: Check Node.js
node --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ERROR: Node.js not found!
    echo Please install Node.js from https://nodejs.org/
    pause
    exit /b 1
)

echo Node.js found:
node --version
echo.

:: Check .env file
if not exist "backend\.env" (
    echo ERROR: backend\.env file not found!
    echo Please copy backend\.env.example to backend\.env
    echo and add your Gemini API key
    pause
    exit /b 1
)

echo Environment config found
echo.

:: Start backend
echo Starting backend server...
start "Backend" cmd /k "cd backend && npm run dev"

:: Wait 3 seconds
ping 127.0.0.1 -n 4 >nul

:: Start frontend
echo Starting frontend server...
start "Frontend" cmd /k "cd frontend && npm run dev"

echo.
echo Servers starting...
echo Backend: http://localhost:3001
echo Frontend: http://localhost:5173
echo.
echo Press any key to close...
pause >nul
