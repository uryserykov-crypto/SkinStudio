@echo off
setlocal
cd /d "%~dp0"

echo === Skin Studio: Forge 1.16.5-36.2.39 build ===
where java >nul 2>nul
if errorlevel 1 (
  echo [ERROR] Java was not found. Install/select a JDK 8 and set JAVA_HOME/PATH.
  pause
  exit /b 1
)
java -version 2>&1 | findstr /C:"1.8." >nul
if errorlevel 1 (
  echo [ERROR] Java 8 was not detected.
  java -version
  pause
  exit /b 1
)
if not exist gradlew.bat (
  echo [ERROR] Gradle Wrapper files are missing from this project.
  pause
  exit /b 1
)
if not exist gradle\wrapper\gradle-wrapper.jar (
  echo [ERROR] Gradle Wrapper JAR is missing.
  pause
  exit /b 1
)

echo Using Forge MDK Gradle Wrapper 7.3.3 and ForgeGradle 5.1.+.
echo Build output will be saved to forge-build.log.
call gradlew.bat --no-daemon --stacktrace clean build > forge-build.log 2>&1
set BUILD_EXIT=%ERRORLEVEL%
type forge-build.log
if not "%BUILD_EXIT%"=="0" (
  echo.
  echo [ERROR] Forge build failed with exit code %BUILD_EXIT%.
  echo Full output is saved in forge-build.log.
  echo Send forge-build.log here so I can diagnose the exact error.
  pause
  exit /b %BUILD_EXIT%
)

set JAR_FOUND=0
for %%F in (build\libs\*.jar) do (
  if exist "%%~fF" (
    if %%~zF GTR 0 (
      set JAR_FOUND=1
      echo [ARTIFACT] %%~nxF (%%~zF bytes)
    )
  )
)
if "%JAR_FOUND%"=="0" (
  echo.
  echo [ERROR] Gradle returned success, but no non-empty JAR was found in build\libs.
  echo Treating this as an unsuccessful build. Check forge-build.log.
  pause
  exit /b 2
)

powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0verify-forge-artifact.ps1" -LibsDirectory "%~dp0build\libs" -ReleaseDirectory "%~dp0release"
if errorlevel 1 (
  echo [ERROR] Artifact validation failed. See forge-build.log and messages above.
  pause
  exit /b 3
)

echo.
echo [SUCCESS] Forge build completed; the mod JAR was copied to release\ and its SHA-256 checksum was written.
echo Full output is saved in forge-build.log.
pause
endlocal
