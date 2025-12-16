# Script di publish per EstrattoreZipAvanzato
# Genera sia la versione FULL che la versione TRIMMED
# e copia gli .exe finali in una cartella dist/

param(
    [string]$ProjectPath = ".",
    [string]$OutputDir = "dist"
)

Write-Host "=== Publish EstrattoreZipAvanzato ==="

# Pulizia cartella dist
if (Test-Path $OutputDir) {
    Remove-Item $OutputDir -Recurse -Force
}
New-Item -ItemType Directory -Path $OutputDir | Out-Null

# Publish FULL
Write-Host ">>> Compilazione FULL..."
dotnet publish $ProjectPath -c Release -p:PublishProfile=Full

$fullExe = Join-Path $ProjectPath "bin\Release\net10.0-windows\win-x64\publish\EstrattoreZipAvanzato.exe"
if (Test-Path $fullExe) {
    Copy-Item $fullExe (Join-Path $OutputDir "EstrattoreZipAvanzato-FULL.exe")
    Write-Host ">>> Versione FULL pronta in $OutputDir\EstrattoreZipAvanzato-FULL.exe"
} else {
    Write-Host "!!! Errore: exe FULL non trovato"
}

# Publish TRIMMED
Write-Host ">>> Compilazione TRIMMED..."
dotnet publish $ProjectPath -c Release -p:PublishProfile=Trimmed

$trimExe = Join-Path $ProjectPath "bin\Release\net10.0-windows\win-x64\publish\EstrattoreZipAvanzato.exe"
if (Test-Path $trimExe) {
    Copy-Item $trimExe (Join-Path $OutputDir "EstrattoreZipAvanzato-TRIMMED.exe")
    Write-Host ">>> Versione TRIMMED pronta in $OutputDir\EstrattoreZipAvanzato-TRIMMED.exe"
} else {
    Write-Host "!!! Errore: exe TRIMMED non trovato"
}

Write-Host "=== Publish completato ==="
