# Skin Studio — рабочая область Forge MDK 1.16.5

Этот архив собран на основе предоставленного Forge MDK версии 1.16.5-36.2.39.
Исходники Skin Studio помещены в `src/`, а конфигурация ForgeGradle настроена на modId `skinstudio` и mappings snapshot `20210309-1.16.5`.

## Проверка автономного кода

Требуются JDK 8 или новее и Apache Ant:

```bat
build-offline.bat
```

Эта проверка компилирует только независимые от Minecraft/Forge части и запускает smoke-тесты. Она не создаёт устанавливаемый мод.

## Полная сборка Forge

Требуется интернет для загрузки Gradle 7.3.3, ForgeGradle и зависимостей Minecraft/Forge:

```bat
gradlew.bat --no-daemon build
```

Готовый production JAR после успешной сборки должен появиться в `build/libs/` и пройти задачу `reobfJar`. До успешного выполнения этой команды архив не считается готовым к установке.
