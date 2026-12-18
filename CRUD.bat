@echo off
echo ==========================================
echo   Todo API - CRUD test
echo ==========================================
echo.

echo ---- Step 1: GET all (list) ----
curl.exe -s http://localhost:8080/api/todos
echo.
echo.

echo ---- Step 2: POST create a todo ----
curl.exe -s -X POST http://localhost:8080/api/todos -H "Content-Type: application/json" -d "{\"title\":\"learn backend\",\"done\":false}" > post_result.txt
type post_result.txt
for /f "tokens=2 delims=,:" %%a in (post_result.txt) do set "NEWID=%%a"
echo.
echo Created todo, its id = %NEWID%
echo.
echo.

echo ---- Step 3: GET todo id=%NEWID% ----
curl.exe -s http://localhost:8080/api/todos/%NEWID%
echo.
echo.

echo ---- Step 4: PUT update id=%NEWID% (done=true) ----
curl.exe -s -X PUT http://localhost:8080/api/todos/%NEWID% -H "Content-Type: application/json" -d "{\"title\":\"learn backend\",\"done\":true}"
echo.
echo.

echo ---- Step 5: DELETE id=%NEWID% ----
curl.exe -s -X DELETE http://localhost:8080/api/todos/%NEWID% -w "HTTP status: %%{http_code}"
echo.
echo.
del post_result.txt

echo ---- Step 6: GET all again (empty means delete worked) ----
curl.exe -s http://localhost:8080/api/todos
echo.
echo.

echo ==========================================
echo   FINISHED - close this window
echo ==========================================
pause
