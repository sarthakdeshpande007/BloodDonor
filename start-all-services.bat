@echo off
echo Starting Blood Donor Management System...
echo.

echo Starting Backend Services...
echo.

echo 1. Starting Service Registry (Port 8761)...
start "Service Registry" cmd /k "cd /d C:\casestudy_blooddoner\blood-donor-management-system\service-registry && mvn spring-boot:run"
timeout /t 30 /nobreak

echo 2. Starting API Gateway (Port 8080)...
start "API Gateway" cmd /k "cd /d C:\casestudy_blooddoner\blood-donor-management-system\api-gateway && mvn spring-boot:run"
timeout /t 20 /nobreak

echo 3. Starting Auth Service (Port 8081)...
start "Auth Service" cmd /k "cd /d C:\casestudy_blooddoner\blood-donor-management-system\auth-service && mvn spring-boot:run"
timeout /t 15 /nobreak

echo 4. Starting Donor Service (Port 8082)...
start "Donor Service" cmd /k "cd /d C:\casestudy_blooddoner\blood-donor-management-system\donor-service && mvn spring-boot:run"
timeout /t 15 /nobreak

echo 5. Starting Blood Bank Service (Port 8083)...
start "Blood Bank Service" cmd /k "cd /d C:\casestudy_blooddoner\blood-donor-management-system\blood-bank-service && mvn spring-boot:run"
timeout /t 15 /nobreak

echo 6. Starting Admin Service (Port 8084)...
start "Admin Service" cmd /k "cd /d C:\casestudy_blooddoner\blood-donor-management-system\admin-service && mvn spring-boot:run"
timeout /t 15 /nobreak

echo.
echo Starting Frontend...
echo.

echo 7. Starting Angular Frontend (Port 4200)...
start "Angular Frontend" cmd /k "cd /d C:\casestudy_blooddoner\blood-donor-frontend && npm start"

echo.
echo All services are starting up...
echo.
echo Please wait for all services to fully start before using the application.
echo.
echo Access Points:
echo - Frontend: http://localhost:4200
echo - API Gateway: http://localhost:8080
echo - Service Registry: http://localhost:8761
echo.
echo Default Login Credentials:
echo - Admin: admin / admin123
echo - Donor: john2@email.com / password123
echo.

timeout /t 10 /nobreak
echo Opening application in browser...
start http://localhost:4200

echo.
echo System startup complete!
pause