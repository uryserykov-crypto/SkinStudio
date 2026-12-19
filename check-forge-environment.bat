@echo off
setlocal
cd /d "%~dp0"
set LOG=forge-environment-check.log
> "%LOG%" echo === Skin Studio: Forge build environment check ===

echo === Skin Studio: Forge build environment check ===
echo [INFO] Current Java: >> "%LOG%"
where java >> "%LOG%" 2>&1
java -version 2>> "%LOG%"
java -version 2>&1
java -version 2>&1 | findstr /C:"1.8." >nul
if errorlevel 1 (
  echo [ERROR] Java 8 is required. Select JDK 8 in JAVA_HOME/PATH.
  echo [ERROR] Java 8 not detected. >> "%LOG%"
  type "%LOG%"
  pause
  exit /b 1
)
if not exist gradlew.bat (
  echo [ERROR] gradlew.bat is missing.
  echo [ERROR] gradlew.bat is missing. >> "%LOG%"
  pause
  exit /b 1
)
if not exist gradle\wrapper\gradle-wrapper.jar (
  echo [ERROR] Gradle Wrapper JAR is missing.
  echo [ERROR] Gradle Wrapper JAR is missing. >> "%LOG%"
  pause
  exit /b 1
)

echo [INFO] Checking Gradle Wrapper. First run downloads Gradle 7.3.3 from the configured mirror.
echo [INFO] Running gradlew --version >> "%LOG%"
call gradlew.bat --version >> "%LOG%" 2>&1
set WRAPPER_EXIT=%ERRORLEVEL%
type "%LOG%"
if not "%WRAPPER_EXIT%"=="0" (
  echo [ERROR] Gradle Wrapper could not start (exit code %WRAPPER_EXIT%).
  echo Full output: %LOG%
  pause
  exit /b 1
)
echo [OK] Java 8 and Gradle Wrapper are ready.
echo Full output saved in %LOG%.
pause
endlocal
