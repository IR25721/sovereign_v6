@echo off
chcp 65001
set PYTHON=.\venv32\Scripts\python.exe
set MODULE=src.jv_importer.main
set DB_DIR=data\db
set DB_FILE=jv_modular_2025.db
set DB_PATH=%DB_DIR%\%DB_FILE%

:: 10 Years (~2016)
set START_10Y=20160101000000
:: 1 Year (~2025)
set START_1Y=20250101000000

echo ==========================================================
echo  FULL RESTORE V9 (Fix Path & Directory)
echo ==========================================================

:: 1. Clean DB Directory
if exist "%DB_PATH%" (
    echo [Info] Deleting existing DB File: %DB_PATH%
    del /f /q "%DB_PATH%"
)

if not exist "%DB_DIR%" (
    echo [Info] Creating DB Directory: %DB_DIR%
    mkdir "%DB_DIR%"
)

echo.
echo [Phase 1: DIFF (Masters) - 10Y]
%PYTHON% -m %MODULE% --specs DIFF --start %START_10Y% --db %DB_PATH%

echo.
echo [Phase 2: BLOD (Breeding) - 10Y]
%PYTHON% -m %MODULE% --specs BLOD --start %START_10Y% --db %DB_PATH%

echo.
echo [Phase 3: SNAP (Records) - 10Y]
%PYTHON% -m %MODULE% --specs SNAP --start %START_10Y% --db %DB_PATH%

echo.
echo [Phase 4: OTHERS (Markets, Schedule, etc) - 10Y]
%PYTHON% -m %MODULE% --specs HOSE HOYU COMM YSCH TOKU --start %START_10Y% --db %DB_PATH%

echo.
echo [Phase 5: RACE (Heavy) - 1Y]
%PYTHON% -m %MODULE% --specs RACE --start %START_1Y% --db %DB_PATH%

echo.
echo [Phase 6: MING (Mining) - 1Y]
%PYTHON% -m %MODULE% --specs MING --start %START_1Y% --db %DB_PATH%

echo.
echo [Phase 7: TRAINING (SLOP, WOOD) - 1Y]
%PYTHON% -m %MODULE% --specs SLOP WOOD --start %START_1Y% --db %DB_PATH%

echo.
echo ==========================================================
echo  DONE
echo ==========================================================
pause
