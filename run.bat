@echo off
cd /d "%~dp0"
if "%CUFFC%"=="" (
    cuffc.exe main.cuff
) else (
    "%CUFFC%" main.cuff
)
exit /b %ERRORLEVEL%
