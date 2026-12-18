param([Parameter(Mandatory=$true)][string]$Destino)
$ErrorActionPreference = 'Stop'
$Destino = (Resolve-Path -LiteralPath $Destino).Path
$Origen = $PSScriptRoot
if ($Destino -eq $Origen) { throw 'El origen y destino deben ser distintos.' }
if (!(Test-Path (Join-Path $Destino 'pubspec.yaml')) -or !(Test-Path (Join-Path $Destino '.git'))) { throw 'Destino no es un repositorio Flutter.' }
if (!(Select-String -LiteralPath (Join-Path $Destino 'pubspec.yaml') -Pattern '^name:\s*bwerly_mobile\s*$' -Quiet)) { throw 'El proyecto no es Bwerly.' }
$estado = git -C $Destino status --porcelain
if ($LASTEXITCODE -ne 0 -or $estado) { throw 'Git no esta limpio. Guarda o revisa tus cambios primero.' }
$rama = git -C $Destino branch --show-current
if ($LASTEXITCODE -ne 0 -or $rama -notin @('feature/daniel-feed','feature/daniel-catalog')) { throw 'Selecciona la rama de Daniel antes de integrar.' }
$backup = Join-Path (Split-Path $Destino -Parent) ('Bwerly_backup_' + (Get-Date -Format 'yyyyMMdd_HHmmss_fff') + '.zip')
git -C $Destino archive --format=zip "--output=$backup" HEAD
if ($LASTEXITCODE -ne 0) { throw 'No se pudo crear el respaldo.' }
foreach ($dir in @('lib','assets','test')) {
  Get-ChildItem -LiteralPath (Join-Path $Origen $dir) -Recurse -File | ForEach-Object {
    $rel = $_.FullName.Substring($Origen.Length).TrimStart('\','/')
    $target = Join-Path $Destino $rel
    New-Item -ItemType Directory -Force -Path (Split-Path $target -Parent) | Out-Null
    Copy-Item -LiteralPath $_.FullName -Destination $target -Force
  }
}
foreach ($file in @('pubspec.yaml','analysis_options.yaml','README.md','CHANGELOG.md','integrar.ps1')) { Copy-Item -LiteralPath (Join-Path $Origen $file) -Destination (Join-Path $Destino $file) -Force }
Write-Host "Integracion completada. Respaldo: $backup"
git -C $Destino status --short
