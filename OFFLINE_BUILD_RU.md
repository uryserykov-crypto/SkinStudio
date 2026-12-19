# Автономная проверка Skin Studio без Gradle

В проект добавлен альтернативный сценарий для проверки частей кода, не зависящих от Minecraft/Forge:

- `build-offline.xml` — сборка и запуск smoke-тестов через Apache Ant;
- `build-offline.bat` — запуск проверки в Windows;
- `SmokeTestRunner` — запуск всех 25 автономных тестовых классов без JUnit.

Команда:

```bat
build-offline.bat
```

Или вручную:

```text
ant -f build-offline.xml clean smoke-test
```

**Ограничение:** этот способ компилирует редакторские/модельные классы, не импортирующие Minecraft и Forge, и запускает их автономные тесты. Он не компилирует клиентские экраны и главный класс мода, не выполняет ForgeGradle `reobfJar` и не создаёт устанавливаемый в `mods` релизный JAR. Для этого по-прежнему нужны Forge/Minecraft dependencies и корректная production-обфускация.

Примечание по совместимости: Ant-скрипт использует `source="1.8"` и `target="1.8"`, поэтому может запускаться на JDK 8. Полная Forge-сборка по-прежнему требует интернет для Gradle Wrapper и Maven-зависимостей.
