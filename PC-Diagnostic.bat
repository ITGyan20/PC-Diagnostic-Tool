@echo off
title PC Diagnostic Tool
color 0A

echo ==========================================
echo        PC DIAGNOSTIC TOOL
echo ==========================================
echo.

set "DATA=%~dp0data"

if not exist "%DATA%" mkdir "%DATA%"

echo Collecting system information...
systeminfo > "%DATA%\System-Info.txt"

echo Collecting network information...
ipconfig /all > "%DATA%\Network-Info.txt"

echo Collecting driver information...
driverquery > "%DATA%\Drivers.txt"

echo Collecting installed software...
wmic product get name,version > "%DATA%\Installed-Software.txt"

echo Collecting Windows information...
winver

echo.
echo ==========================================
echo       INFORMATION COLLECTION COMPLETE
echo ==========================================
echo.
echo Reports saved in:
echo %DATA%
echo.

pause
