param(
    [Parameter(Mandatory=$true)][string]$LibsDirectory,
    [string]$ReleaseDirectory = ''
)
$ErrorActionPreference = 'Stop'
$resolved = Resolve-Path -LiteralPath $LibsDirectory -ErrorAction Stop
$jars = @(Get-ChildItem -LiteralPath $resolved.Path -Filter '*.jar' -File | Where-Object { $_.Length -gt 0 })
if ($jars.Count -eq 0) { Write-Host '[ERROR] No non-empty JAR found.' -ForegroundColor Red; exit 1 }

Add-Type -AssemblyName System.IO.Compression.FileSystem
$valid = @()
foreach ($jar in $jars) {
    Write-Host "Checking $($jar.Name) ..."
    $zip = [System.IO.Compression.ZipFile]::OpenRead($jar.FullName)
    try {
        $names = @($zip.Entries | ForEach-Object { $_.FullName })
        $hasManifest = $names -contains 'META-INF/MANIFEST.MF'
        $hasModInfo = $names -contains 'META-INF/mods.toml'
        $hasClasses = (($names | Where-Object { $_ -match '^ru/skinstudio/.+\.class$' }).Count -gt 0)
        if ($hasManifest -and $hasModInfo -and $hasClasses) {
            Write-Host "[OK] $($jar.Name): manifest, mod metadata, and Skin Studio classes found." -ForegroundColor Green
            $valid += $jar
        } else {
            Write-Host "[SKIP] $($jar.Name): auxiliary or incomplete JAR (not a release candidate)." -ForegroundColor Yellow
        }
    }
    finally { $zip.Dispose() }
}
if ($valid.Count -ne 1) {
    Write-Host "[ERROR] Expected exactly one valid mod JAR; found $($valid.Count)." -ForegroundColor Red
    exit 5
}

if ([string]::IsNullOrWhiteSpace($ReleaseDirectory)) {
    $ReleaseDirectory = Join-Path (Split-Path -Parent $resolved.Path) 'release'
}
New-Item -ItemType Directory -Force -Path $ReleaseDirectory | Out-Null
$releasePath = Join-Path $ReleaseDirectory 'SkinStudio-1.16.5-Forge-36.2.39.jar'
Copy-Item -LiteralPath $valid[0].FullName -Destination $releasePath -Force
$hash = (Get-FileHash -LiteralPath $releasePath -Algorithm SHA256).Hash.ToLowerInvariant()
$hashPath = "$releasePath.sha256"
Set-Content -LiteralPath $hashPath -Encoding ASCII -Value "$hash *$(Split-Path -Leaf $releasePath)"
Write-Host "[RELEASE] $releasePath" -ForegroundColor Green
Write-Host "[SHA256] $hashPath" -ForegroundColor Green
exit 0
