@echo off
setlocal EnableExtensions

REM Detect Windows
set "OS_ID=windows"
set "OS_NAME=Windows"
set "OS_VERSION=Unknown"
set "OS_ARCH=%PROCESSOR_ARCHITECTURE%"

REM Detect Windows version
for /f "tokens=4-5 delims=. " %%a in ('ver') do (
    set "OS_VERSION=%%a.%%b"
)

REM Detect Windows edition
for /f "tokens=2,*" %%a in ('reg query "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion" /v ProductName 2^>nul ^| findstr "ProductName"') do (
    set "OS_NAME=%%b"
)

REM Display system information
echo Operating System : %OS_NAME%
echo OS ID            : %OS_ID%
echo OS Version       : %OS_VERSION%
echo Architecture     : %OS_ARCH%
echo.

REM OS-specific execution
if /i "%OS_ID%"=="windows" (
    echo [+] Windows detected
    REM Windows configuration
) else (
    echo [-] Unknown operating system
    REM Unknown OS configuration
)

endlocal