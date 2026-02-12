
@echo off
setlocal

set URL=https://jsonplaceholder.typicode.com/posts
set UA=Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36

echo {  "title":"Tiffany", "body":"straton", "userId":20 } > payload.json

echo Testing status code 201 for POST...

curl --ssl-no-revoke -s --fail-with-body --connect-timeout 10 --max-time 20 ^
     -X POST -H "Content-Type: application/json" -H "User-Agent: %UA%" -H "Accept: application/json" ^
     --data-binary "@payload.json" ^
     -o post_response.json ^
     -w "HTTP_CODE=%%{http_code}\n" ^
     "%URL%" > post_meta.txt 2>post_err.txt

if errorlevel 1 (
    echo FAIL: curl could not complete the POST.
    echo --- post_err.txt ---
    type post_err.txt
    echo ---------------------
    goto :done
)

findstr /C:"HTTP_CODE=201" post_meta.txt >nul
if %errorlevel%==0 (
    echo PASS: Status 201 Created
) else (
    echo FAIL: Status code incorrect
    echo --- post_meta.txt ---
    type post_meta.txt
    echo ---------------------
)

rem Optional: verify response JSON contains an "id" field
findstr /R "\"id\"[ ]*:[ ]*[0-9][0-9]*" post_response.json >nul
if %errorlevel%==0 (
    echo INFO: Response contains an "id" field
) else (
    echo WARN: Could not find an "id" field in response (check post_response.json)
)

:done
echo DONE
endlocal
