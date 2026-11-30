$root = Split-Path -Parent $PSScriptRoot
$required = @('Main.hx','README.md','index.html','build.hxml')
$missing = @($required | Where-Object { -not (Test-Path -LiteralPath (Join-Path $root $_)) })
if ($missing.Count) { $missing | ForEach-Object { Write-Host "MISSING: $_" -ForegroundColor Red }; exit 1 }
Write-Host "Prototype files present." -ForegroundColor Green
$components = @('signaling-server','host-agent','client-viewer')
foreach ($component in $components) {
    if (Test-Path (Join-Path $root $component)) { Write-Host "FOUND: $component" }
    else { Write-Host "NOT INCLUDED IN SOURCE ARCHIVE: $component" -ForegroundColor Yellow }
}
