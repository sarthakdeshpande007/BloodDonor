@echo off
echo Starting Backend Services...

cd /d "C:\casestudy_blooddoner\blood-donor-management-system"

echo Starting Service Registry...
start "Service Registry" java -jar service-registry/target/service-registry-1.0.0.jar

echo Waiting 15 seconds for Service Registry...
timeout /t 15 /nobreak

echo Starting API Gateway...
start "API Gateway" java -jar api-gateway/target/api-gateway-1.0.0.jar

echo Waiting 10 seconds for API Gateway...
timeout /t 10 /nobreak

echo Starting Auth Service...
start "Auth Service" java -jar auth-service/target/auth-service-1.0.0.jar

echo Starting Donor Service...
start "Donor Service" java -jar donor-service/target/donor-service-1.0.0.jar

echo Starting Blood Bank Service...
start "Blood Bank Service" java -jar blood-bank-service/target/blood-bank-service-1.0.0.jar

echo Starting Admin Service...
start "Admin Service" java -jar admin-service/target/admin-service-1.0.0.jar

echo.
echo All services are starting...
echo Please wait 30 seconds for all services to initialize.
echo.
echo Service URLs:
echo - Service Registry: http://localhost:8761
echo - API Gateway: http://localhost:8080
echo - Frontend: http://localhost:4200
echo.
echo Login Credentials:
echo Admin: admin / admin123
echo Donor: john2@email.com / password123
echo.
pause