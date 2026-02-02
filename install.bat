@echo off
echo ========================================
echo Installing Vue.js Frontend
echo ========================================
echo.

echo Installing dependencies...
call npm install

echo.
echo ========================================
echo Installation complete!
echo ========================================
echo.
echo Next steps:
echo 1. Edit .env file with your API URL
echo 2. Replace src/assets/logo.png with your logo (optional)
echo 3. Run: npm run serve
echo.
pause
