@echo off
setlocal
cd /d "%~dp0"
where ant >nul 2>nul
if errorlevel 1 (
  echo Apache Ant is not installed or is not in PATH.
  echo Install Ant, then run this file again.
  exit /b 1
)
ant -f build-offline.xml clean smoke-test
if errorlevel 1 exit /b %errorlevel%
echo.
echo Offline checks completed. This is not a Forge release JAR.
endlocal
