@echo off
net session >nul 2>&1
if %errorLevel% neq 0 (
    powershell -NoProfile -Command "Start-Process -FilePath \"%~f0\" -Verb RunAs"
    exit /b
)

copy /y "C:\ProgramData\NetFree\CA\netfree-ca-bundle-curl.crt" "C:\Program Files\FreeFileSync\Resources\cacert.pem"

if %errorLevel% equ 0 (
    echo.
    echo Success! NetFree certificate was copied to FreeFileSync.
) else (
    echo.
    echo Error! Please check that NetFree certificate and FreeFileSync are installed in the default paths.
)

echo.
pause
