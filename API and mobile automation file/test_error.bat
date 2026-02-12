
@echo off
setlocal

set URL=https://httpbin.org/status/404
set UA=Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36

echo Testing 404 Error Response...

curl --ssl-no-revoke -s --connect-timeout 10 --max-time 20 ^
     -H "User-Agent: %UA%" -H "Accept: application/json" ^
     -o notfound.json ^
     -w "HTTP_CODE=%%{http_code}\n" ^
     "%URL%" > error_meta.txt 2>error_err.txt

if errorlevel 1 (
    echo FAIL: curl could not complete the request.
    echo --- error_err.txt ---
    type error_err.txt
    echo -----------------------
    goto :done
)

findstr /C:"HTTP_CODE=404" error_meta.txt >nul
if %errorlevel%==0 (
    echo PASS: Correctly received 404
) else (
    echo FAIL: Expected 404 but received something else
    echo --- error_meta.txt ---
    type error_meta.txt
    echo -----------------------
)

:done
echo DONE
endlocal
