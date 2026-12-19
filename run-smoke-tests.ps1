$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $root

$javac = Get-Command javac -ErrorAction SilentlyContinue
$java = Get-Command java -ErrorAction SilentlyContinue
if (-not $javac -or -not $java) {
    Write-Host 'Не найдены javac/java. Установи JDK 8 или новее и добавь bin в PATH.' -ForegroundColor Red
    exit 1
}

$outDir = Join-Path $root 'build\smoke-tests'
if (Test-Path $outDir) { Remove-Item $outDir -Recurse -Force }
New-Item -ItemType Directory -Force -Path $outDir | Out-Null

$sourceDirs = @(
    (Join-Path $root 'src\main\java\ru\skinstudio\editor'),
    (Join-Path $root 'src\main\java\ru\skinstudio\mob'),
    (Join-Path $root 'src\test\java')
)
$sources = foreach ($dir in $sourceDirs) {
    Get-ChildItem -Path $dir -Filter '*.java' -Recurse | ForEach-Object { $_.FullName }
}
if (-not $sources) { throw 'Исходники тестов не найдены.' }

Write-Host "Компиляция $($sources.Count) Java-файлов..."
& javac -encoding UTF-8 -source 1.8 -target 1.8 -d $outDir $sources
if ($LASTEXITCODE -ne 0) { throw 'Компиляция тестовых классов завершилась с ошибкой.' }

$tests = Get-ChildItem -Path (Join-Path $root 'src\test\java') -Filter '*SmokeTest.java' -Recurse
$passed = 0
foreach ($test in $tests) {
    $relative = $test.FullName.Substring((Join-Path $root 'src\test\java').Length + 1)
    $className = [IO.Path]::ChangeExtension($relative, $null).Replace('\', '.').Replace('/', '.')
    Write-Host "`n== $className ==" -ForegroundColor Cyan
    & java -Djava.awt.headless=true -cp $outDir $className
    if ($LASTEXITCODE -ne 0) { throw "Тест завершился с ошибкой: $className" }
    $passed++
}
Write-Host "`nУспешно: $passed тестовых классов." -ForegroundColor Green
