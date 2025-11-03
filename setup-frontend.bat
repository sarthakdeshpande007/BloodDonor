@echo off
echo ========================================
echo Frontend Setup - Blood Donor System
echo ========================================
echo.

:: Check if Node.js is installed
node --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ERROR: Node.js is not installed or not in PATH
    echo Please install Node.js 16 or higher from https://nodejs.org/
    pause
    exit /b 1
)

:: Check if npm is installed
npm --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ERROR: npm is not installed or not in PATH
    pause
    exit /b 1
)

echo Node.js and npm are installed ✓
echo.

:: Navigate to frontend directory
cd /d "%~dp0blood-donor-frontend"

echo Installing Angular CLI globally...
call npm install -g @angular/cli@16
if %errorlevel% neq 0 (
    echo WARNING: Could not install Angular CLI globally
    echo This might be due to permissions. The project should still work.
)

echo.
echo Installing project dependencies...
call npm install
if %errorlevel% neq 0 (
    echo ERROR: Failed to install npm packages
    echo Please check your internet connection and try again
    pause
    exit /b 1
)

echo.
echo ========================================
echo Frontend setup completed successfully!
echo ========================================
echo.
echo You can now:
echo 1. Run 'npm start' to start the development server
echo 2. Or use the main 'start-all.bat' script to start everything
echo.
pause