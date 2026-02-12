
@echo off
setlocal

set URL=https://jsonplaceholder.typicode.com/users/2
set UA=Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36

echo Running Successful GET Test...

rem Body -> response.json | Meta (HTTP_CODE,TIME) -> meta.txt | Errors -> err.txt
curl --ssl-no-revoke -s --fail-with-body --connect-timeout 10 --max-time 20 ^
     -H "User-Agent: %UA%" -H "Accept: application/json" ^
     -o response.json ^
     -w "HTTP_CODE=%%{http_code}\nTIME=%%{time_total}s\n" ^
     "%URL%" > meta.txt 2>err.txt

if errorlevel 1 (
    echo FAIL: curl could not complete the request.
    echo --- err.txt ---
    type err.txt
    echo ---------------
    goto :done
)

echo Checking status code...
findstr /C:"HTTP_CODE=200" meta.txt >nul
if %errorlevel%==0 (
    echo PASS: Status 200 OK
) else (
    echo FAIL: Wrong status code
    echo --- meta.txt ---
    type meta.txt
    echo ---------------
)

echo DONE
endlocal
