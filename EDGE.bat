@echo off
chcp 65001 >nul
set "BASE=http://localhost:8080/api/todos"

echo ==========================================
echo   Day 4 - Edge cases (validation + 404)
echo ==========================================
echo Uses the program on port 8080 (your IDEA app).
echo If it says "connection failed", start the app first.
echo.

echo ---- [Test 1] POST empty title  (expect 400) ----
curl.exe -s -o nul -w "HTTP status: %%{http_code}   (400 = blocked, good)\n" -X POST %BASE% -H "Content-Type: application/json" -d "{\"title\":\"\"}"
echo.

echo ---- [Test 2] POST missing title  (expect 400) ----
curl.exe -s -o nul -w "HTTP status: %%{http_code}   (400 = blocked, good)\n" -X POST %BASE% -H "Content-Type: application/json" -d "{}"
echo.

echo ---- [Test 3] GET id=99999 (not found, expect 404) ----
curl.exe -s -o nul -w "HTTP status: %%{http_code}   (404 = correct)\n" %BASE%/99999
echo.

echo ---- [Test 4] PUT id=99999 (not found, expect 404) ----
curl.exe -s -o nul -w "HTTP status: %%{http_code}   (404 = correct)\n" -X PUT %BASE%/99999 -H "Content-Type: application/json" -d "{\"title\":\"x\"}"
echo.

echo ---- [Test 5] DELETE id=99999 (not found, expect 404) ----
curl.exe -s -o nul -w "HTTP status: %%{http_code}   (404 = correct)\n" -X DELETE %BASE%/99999
echo.

echo ---- [Test 6] POST a normal title (expect 200, allowed) ----
curl.exe -s -o nul -w "HTTP status: %%{http_code}   (200 = accepted, good)\n" -X POST %BASE% -H "Content-Type: application/json" -d "{\"title\":\"day4-check\"}"
echo.

echo ==========================================
echo   PASS criteria:
echo   Tests 1,2 -> 400
echo   Tests 3,4,5 -> 404
echo   Test 6 -> 200
echo ==========================================
echo.
pause
