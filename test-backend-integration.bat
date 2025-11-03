@echo off
echo Testing Backend API Integration...
echo.

echo 1. Testing Auth Service...
curl -X GET "http://localhost:8080/api/auth/test" -H "Content-Type: application/json"
echo.

echo 2. Testing Admin Login...
curl -X POST "http://localhost:8080/api/auth/login" -H "Content-Type: application/json" -d "{\"username\":\"admin\",\"password\":\"admin123\"}"
echo.

echo 3. Testing Donor Registration...
curl -X POST "http://localhost:8080/api/donors/register" -H "Content-Type: application/json" -d "{\"firstName\":\"Test\",\"lastName\":\"User\",\"email\":\"test@example.com\",\"phone\":\"1234567890\",\"dateOfBirth\":\"1990-01-01\",\"bloodType\":\"O_POSITIVE\",\"address\":\"123 Test St\",\"city\":\"Test City\",\"state\":\"Test State\",\"zipCode\":\"12345\",\"password\":\"password123\"}"
echo.

echo 4. Testing Donor Login...
curl -X POST "http://localhost:8080/api/donors/login" -H "Content-Type: application/json" -d "{\"email\":\"john2@email.com\",\"password\":\"password123\"}"
echo.

echo 5. Testing Blood Camps...
curl -X GET "http://localhost:8080/api/donors/blood-camps" -H "Content-Type: application/json"
echo.

echo 6. Testing Blood Inventory...
curl -X GET "http://localhost:8080/api/blood-bank/inventory" -H "Content-Type: application/json"
echo.

echo 7. Testing Blood Requests...
curl -X GET "http://localhost:8080/api/blood-bank/requests" -H "Content-Type: application/json"
echo.

echo Backend API Integration Test Complete!
pause