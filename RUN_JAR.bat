@echo off
chcp 65001 >nul
echo ==========================================
echo   Run Todo API as standalone jar
echo ==========================================
echo.

cd /d "D:\workbuddy\2026-12-17-20-47-48\todo-api"
echo Working folder: %CD%
echo.

echo Starting the app (port 8080)...
echo Wait for "Started TodoApiApplication", then open:
echo   http://localhost:8080/api/todos
echo.
echo Press Ctrl+C to stop the server.
echo.

"C:\Program Files\Java\bin\java.exe" -jar "target\todo-api-0.0.1-SNAPSHOT.jar"

echo.
echo Server stopped.
pause
