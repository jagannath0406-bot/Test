
@echo off
setlocal enabledelayedexpansion

set URL=https://httpbin.org/delay/3
set UA=Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36
set THRESHOLD=3.5

echo Testing API Response Time...

curl --ssl-no-revoke -s --connect-timeout 10 --max-time 20 ^
     -H "User-Agent: %UA%" -H "Accept: application/json" ^
     -o perf.json ^
     -w "TIME=%%{time_total}\nHTTP_CODE=%%{http_code}\n" ^
     "%URL%" > perf_meta.txt 2>perf_err.txt

if errorlevel 1 (
    echo FAIL: curl could not complete the request.
    echo --- perf_err.txt ---
    type perf_err.txt
    echo ----------------------
    goto :done
)

rem Extract TIME (as a float string)
for /f "tokens=2 delims==" %%a in ('findstr /C:"TIME=" perf_meta.txt') do set TIME=%%a
echo Response time: !TIME! seconds

rem Numeric compare using PowerShell to avoid string pitfalls
for /f %%v in ('powershell -NoProfile -Command "[double]::Parse(''!TIME!'') -lt [double]::Parse(''%THRESHOLD%'')"') do set ISFAST=%%v

if /i "!ISFAST!"=="True" (
    echo PASS: API within acceptable performance limit ^(<%THRESHOLD%s^)
) else (
    echo FAIL: API
