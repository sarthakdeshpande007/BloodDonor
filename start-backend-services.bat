@echo off
echo Starting Blood Donor Management System Backend Services...

cd blood-donor-management-system

echo Starting Service Registry (Eureka Server)...
start "Service Registry" cmd /k "cd service-registry && mvn spring-boot:run"
timeout /t 30

echo Starting API Gateway...
start "API Gateway" cmd /k "cd api-gateway && mvn spring-boot:run"
timeout /t 20

echo Starting Auth Service...
start "Auth Service" cmd /k "cd auth-service && mvn spring-boot:run"
timeout /t 15

echo Starting Donor Service...
start "Donor Service" cmd /k "cd donor-service && mvn spring-boot:run"
timeout /t 15

echo Starting Blood Bank Service...
start "Blood Bank Service" cmd /k "cd blood-bank-service && mvn spring-boot:run"
timeout /t 15

echo Starting Admin Service...
start "Admin Service" cmd /k "cd admin-service && mvn spring-boot:run"

echo All services are starting up...
echo Check each service window for startup completion.
echo Service Registry: http://localhost:8761
echo API Gateway: http://localhost:8080
pause