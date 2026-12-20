@echo off
chcp 65001 >nul
setlocal EnableDelayedExpansion

set "JAVA=C:\Program Files\Java\bin\java.exe"
set "JAR=D:\workbuddy\2026-12-17-20-47-48\todo-api\target\todo-api-0.0.1-SNAPSHOT.jar"
set "PORT=8090"
set "BASE=http://localhost:8090/api/todos"

echo ==========================================
echo   Day 3 - Persistence test (port 8090)
echo ==========================================
echo This script uses a SEPARATE port 8090,
echo so it will not touch your IDEA program on 8080.
echo.

echo ---- [Step 1] Start a fresh server on 8090 ----
start "todo-persist" /b "%JAVA%" -jar "%JAR%" --server.port=%PORT% > nul 2>&1

echo Wait for server to be ready...
set /a READY=0
:waitloop
curl.exe -s -m 2 -o nul -w "%%{http_code}" %BASE% > code.txt 2>nul
set /p CODE=<code.txt
if "%CODE%"=="200" goto ready
set /a READY=!READY!+1
if !READY! GEQ 40 goto timeout
ping -n 2 127.0.0.1 > nul
goto waitloop
:timeout
echo [ERROR] Server did not start. Check if port 8090 is free.
del code.txt >nul 2>&1
pause
exit /b

:ready
echo Server is up.
del code.txt >nul 2>&1
echo.

echo ---- [Step 2] Current data (before adding) ----
curl.exe -s %BASE%
echo.
echo.

echo ---- [Step 3] Add a marked record ----
curl.exe -s -X POST %BASE% -H "Content-Type: application/json" -d "{\"title\":\"PERSIST-CHECK\",\"done\":false}"
echo.
echo.
echo (remember the id above - we will look for it after restart)
echo.

echo ---- [Step 4] STOP the server (kill its process) ----
for /f "tokens=1" %%p in ('netstat -ano ^| findstr ":%PORT%" ^| findstr "LISTENING"') do set PID=%%~p
for /f "tokens=5" %%p in ('netstat -ano ^| findstr ":%PORT%" ^| findstr "LISTENING"') do set PID=%%p
if defined PID (
  taskkill /PID %PID% /F > nul 2>&1
  echo Server stopped. PID=%PID%
) else (
  echo Could not find PID; continuing anyway.
)
ping -n 3 127.0.0.1 > nul
echo.

echo ---- [Step 5] START the server again ----
start "todo-persist" /b "%JAVA%" -jar "%JAR%" --server.port=%PORT% > nul 2>&1

echo Wait for server...
set /a READY2=0
:waitloop2
curl.exe -s -m 2 -o nul -w "%%{http_code}" %BASE% > code.txt 2>nul
set /p CODE=<code.txt
if "%CODE%"=="200" goto ready2
set /a READY2=!READY2!+1
if !READY2! GEQ 40 goto timeout2
ping -n 2 127.0.0.1 > nul
goto waitloop2
:timeout2
echo [ERROR] Server did not restart.
del code.txt >nul 2>&1
pause
exit /b
:ready2
echo Server restarted.
del code.txt >nul 2>&1
echo.

echo ---- [Step 6] Data AFTER restart (the proof) ----
curl.exe -s %BASE%
echo.
echo.
echo ==========================================
echo   If PERSIST-CHECK is still here after
echo   the restart, persistence WORKS.
echo ==========================================
echo.
echo NOTE: this script leaves the server running on 8090.
echo To stop it: find java.exe in Task Manager, or just
echo close this window and run:  taskkill /F /IM java.exe
echo (that last command also closes your IDEA app - use with care)
echo.
pause

echo ---- cleanup: stop the 8090 server ----
for /f "tokens=5" %%p in ('netstat -ano ^| findstr ":%PORT%" ^| findstr "LISTENING"') do set PID2=%%p
if defined PID2 taskkill /PID %PID2% /F > nul 2>&1
endlocal
