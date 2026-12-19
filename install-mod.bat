@echo off
setlocal
cd /d "%~dp0"
set JAR=release\SkinStudio-1.16.5-Forge-36.2.39.jar
set MODS=%APPDATA%\.minecraft\mods

if not exist "%JAR%" (
  echo [ERROR] Не найден собранный файл:
  echo %JAR%
  echo Сначала успешно запусти build-forge.bat.
  pause
  exit /b 1
)
if not exist "%MODS%" mkdir "%MODS%"
if errorlevel 1 (
  echo [ERROR] Не удалось создать папку %MODS%.
  pause
  exit /b 2
)
copy /Y "%JAR%" "%MODS%\SkinStudio-1.16.5-Forge-36.2.39.jar" >nul
if errorlevel 1 (
  echo [ERROR] Не удалось скопировать мод в папку mods.
  pause
  exit /b 3
)
echo [OK] Skin Studio установлен в:
echo %MODS%\SkinStudio-1.16.5-Forge-36.2.39.jar
echo Теперь запусти Minecraft 1.16.5 с Forge 36.2.39 через лаунчер.
pause
endlocal
