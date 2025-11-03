@echo off
echo Testing Blood Request Creation...
echo.

echo Testing with valid request data:
curl -X POST "http://localhost:8080/api/blood-bank/requests" ^
  -H "Content-Type: application/json" ^
  -d "{\"patientName\":\"John Doe\",\"hospitalName\":\"City Hospital\",\"bloodTypeRequired\":\"O_POSITIVE\",\"unitsRequired\":2,\"urgencyLevel\":\"HIGH\"}"

echo.
echo.
echo Test completed. Check the response above.
pause