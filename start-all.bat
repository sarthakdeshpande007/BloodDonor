@echo off
echo ========================================
echo Blood Donor Management System Startup
echo ========================================
echo.

:: Check if Java is installed
java -version >nul 2>&1
if %errorlevel% neq 0 (
    echo ERROR: Java is not installed or not in PATH
    echo Please install Java 17 or higher
    pause
    exit /b 1
)

:: Check if Node.js is installed
node --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ERROR: Node.js is not installed or not in PATH
    echo Please install Node.js 16 or higher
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

echo Checking system requirements... OK
echo.

:: Set working directory
cd /d "%~dp0"

:: Install frontend dependencies if needed
echo Installing frontend dependencies...
cd blood-donor-frontend
if not exist node_modules (
    echo Installing npm packages...
    call npm install
    if %errorlevel% neq 0 (
        echo ERROR: Failed to install npm packages
        pause
        exit /b 1
    )
) else (
    echo Frontend dependencies already installed
)
cd ..

echo.
echo ========================================
echo Starting Backend Services...
echo ========================================

:: Start Service Registry
echo Starting Service Registry on port 8761...
start "Service Registry" cmd /k "cd blood-donor-management-system\service-registry && mvn spring-boot:run"
timeout /t 10 /nobreak >nul

:: Start API Gateway
echo Starting API Gateway on port 8080...
start "API Gateway" cmd /k "cd blood-donor-management-system\api-gateway && mvn spring-boot:run"
timeout /t 5 /nobreak >nul

:: Start Auth Service
echo Starting Auth Service on port 8081...
start "Auth Service" cmd /k "cd blood-donor-management-system\auth-service && mvn spring-boot:run"
timeout /t 5 /nobreak >nul

:: Start Donor Service
echo Starting Donor Service on port 8082...
start "Donor Service" cmd /k "cd blood-donor-management-system\donor-service && mvn spring-boot:run"
timeout /t 5 /nobreak >nul

:: Start Blood Bank Service
echo Starting Blood Bank Service on port 8083...
start "Blood Bank Service" cmd /k "cd blood-donor-management-system\blood-bank-service && mvn spring-boot:run"
timeout /t 5 /nobreak >nul

:: Start Admin Service
echo Starting Admin Service on port 8084...
start "Admin Service" cmd /k "cd blood-donor-management-system\admin-service && mvn spring-boot:run"
timeout /t 10 /nobreak >nul

echo.
echo ========================================
echo Starting Frontend...
echo ========================================

:: Start Angular Frontend
echo Starting Angular Frontend on port 4200...
start "Angular Frontend" cmd /k "cd blood-donor-frontend && npm start"

echo.
echo ========================================
echo All services are starting up...
echo ========================================
echo.
echo Please wait for all services to fully start (this may take 2-3 minutes)
echo.
echo Service URLs:
echo - Frontend: http://localhost:4200
echo - API Gateway: http://localhost:8080
echo - Service Registry: http://localhost:8761
echo.
echo Press any key to open the application in your browser...
pause >nul

:: Wait a bit more for services to be ready
timeout /t 15 /nobreak >nul

:: Open browser
start http://localhost:4200

echo.
echo Application is now running!
echo To stop all services, close all the command windows that opened.
echo.
pause