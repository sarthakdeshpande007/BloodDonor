@echo off
echo Starting Frontend...

cd /d "C:\casestudy_blooddoner\blood-donor-frontend"

echo Installing dependencies...
call npm install

echo Starting Angular development server...
call ng serve

pause