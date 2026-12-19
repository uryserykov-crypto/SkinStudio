@echo off
setlocal
cd /d "%~dp0"
if exist gradlew.bat if exist gradle\wrapper\gradle-wrapper.jar (
  echo [OK] Official Gradle Wrapper from Forge MDK 1.16.5-36.2.39 is included.
  echo Run check-forge-environment.bat, then build-forge.bat.
  exit /b 0
)
echo [ERROR] Gradle Wrapper files are missing. Re-download the complete Skin Studio archive.
exit /b 1
