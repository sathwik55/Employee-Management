@echo off
echo ========================================
echo  Professional Employee Management System
echo ========================================
echo.

cd /d "d:\employment-management\frontendeemployee"

echo Step 1: Installing dependencies...
call npm install
if %errorlevel% neq 0 (
    echo Error: npm install failed!
    pause
    exit /b 1
)

echo Step 2: Building React app...
call npm run build
if %errorlevel% neq 0 (
    echo Error: React build failed!
    pause
    exit /b 1
)

echo Step 3: Copying build files to Spring Boot static resources...
if exist "d:\employment-management\employeeapi\src\main\resources\static" (
    rmdir /s /q "d:\employment-management\employeeapi\src\main\resources\static"
)
mkdir "d:\employment-management\employeeapi\src\main\resources\static"

xcopy /E /I /Y "d:\employment-management\frontendeemployee\build\*" "d:\employment-management\employeeapi\src\main\resources\static\"

echo.
echo ========================================
echo  ✅ Build and deployment completed!
echo ========================================
echo.
echo 🚀 Your professional Employee Management System is ready!
echo.
echo 📋 Features:
echo   • Professional login system
echo   • Complete CRUD operations (Create, Read, Update, Delete)
echo   • Modern responsive design
echo   • Real-time data persistence
echo.
echo 🔧 Next steps:
echo   1. Start Spring Boot: mvn spring-boot:run
echo   2. Visit: http://localhost:9090
echo   3. Login with: admin / admin123
echo.
pause
