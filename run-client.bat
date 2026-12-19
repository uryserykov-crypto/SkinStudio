@echo off
setlocal
cd /d "%~dp0"
set LOG=forge-client.log

echo === Skin Studio: запуск тестового клиента Forge 1.16.5 ===
where java >nul 2>nul
if errorlevel 1 (
  echo [ERROR] Java не найдена. Установи/выбери JDK 8 и настрой JAVA_HOME/PATH.
  pause
  exit /b 1
)
java -version 2>&1 | findstr /C:"1.8." >nul
if errorlevel 1 (
  echo [ERROR] Для этого проекта требуется Java 8.
  java -version
  pause
  exit /b 1
)
if not exist gradlew.bat (
  echo [ERROR] Не найден gradlew.bat.
  pause
  exit /b 1
)
if not exist gradle\wrapper\gradle-wrapper.jar (
  echo [ERROR] Не найден Gradle Wrapper JAR.
  pause
  exit /b 1
)

echo [INFO] Запускается ForgeGradle runClient. Первый запуск скачивает Gradle и зависимости.
echo [INFO] Журнал: %LOG%
call gradlew.bat --no-daemon --stacktrace runClient > "%LOG%" 2>&1
set RUN_EXIT=%ERRORLEVEL%
type "%LOG%"
if not "%RUN_EXIT%"=="0" (
  echo.
  echo [ERROR] Тестовый клиент не запустился. Код: %RUN_EXIT%.
  echo Отправь файл %LOG% для диагностики.
  pause
  exit /b %RUN_EXIT%
)
endlocal
