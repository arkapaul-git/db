@echo off
setlocal enabledelayedexpansion

echo ==========================================================
echo           MySQL Database Seeding Suite (Windows)
echo ==========================================================
echo.

set EXITCODE=0

where python >nul 2>nul
if %ERRORLEVEL% EQU 0 (
    echo [INFO] Python detected. Running Python seeder...
    python seed.py %*
    set EXITCODE=%ERRORLEVEL%
    goto end
)

echo [WARN] Python not found in PATH.
echo [INFO] Looking for mysql CLI...
where mysql >nul 2>nul
if %ERRORLEVEL% EQU 0 (
    echo [INFO] Importing 'seed_data.sql' directly using mysql client...
    mysql -u root -p < seed_data.sql
    set EXITCODE=%ERRORLEVEL%
    echo [INFO] Import command completed.
) else (
    echo [ERROR] Neither Python nor mysql CLI found in PATH.
    echo [INFO] You can open MySQL Workbench or phpMyAdmin and execute 'seed_data.sql'.
    set EXITCODE=1
)

:end
echo.
REM Only pause if invoked without arguments (e.g. Explorer double-click)
if "%~1"=="" (
    echo Press any key to exit...
    pause >nul
)
exit /b %EXITCODE%
