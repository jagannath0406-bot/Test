
@echo off
setlocal

echo ==== API TEST RUN (%date% %time%) ==== > report.txt

echo.>>report.txt
echo --- Test 1: GET Success (JSONPlaceholder) --- >> report.txt
call test_get_success.bat >> report.txt

echo.>>report.txt
echo --- Test 2: POST 201 (JSONPlaceholder) --- >> report.txt
call test_status_code.bat >> report.txt

echo.>>report.txt
echo --- Test 3: 404 Error (httpbin) --- >> report.txt
call test_error.bat >> report.txt

echo.>>report.txt
echo --- Test 4: Performance ~3s (httpbin) --- >> report.txt
call test_performance.bat >> report.txt

echo.
echo Report generated: report.txt
endlocal
