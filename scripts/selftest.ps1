$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$pass = 0
$fail = 0

function Test-Check([string]$Name, [bool]$Condition) {
    if ($Condition) { Write-Host "PASS  $Name" -ForegroundColor Green; $script:pass++ }
    else { Write-Host "FAIL  $Name" -ForegroundColor Red; $script:fail++ }
}

Write-Host "CIPHER BLENDS OS — safe project self-test" -ForegroundColor Cyan
$expected = @(
    'Main.hx',
    'README.md',
    'index.html',
    'build.hxml',
    'scripts/README.md',
    'scripts/docker-compose.yaml',
    'scripts/enroll-device.ps1'
)
foreach ($file in $expected) {
    Test-Check "file exists: $file" (Test-Path -LiteralPath (Join-Path $root $file))
}

$missing = @('signaling-server/server.js','host-agent/main.js','client-viewer/viewer.html')
foreach ($file in $missing) {
    Test-Check "component absent from supplied source (expected limitation): $file" (-not (Test-Path -LiteralPath (Join-Path $root $file)))
}

$compose = Join-Path $PSScriptRoot 'docker-compose.yaml'
if (Get-Command docker -ErrorAction SilentlyContinue) {
    docker compose -f $compose config --quiet
    Test-Check 'Docker Compose configuration parses' ($LASTEXITCODE -eq 0)
} else {
    Write-Host 'SKIP  Docker Compose validation (Docker not installed)' -ForegroundColor Yellow
}
Write-Host ""
Write-Host "$pass passed, $fail failed"
if ($fail -gt 0) { exit 1 } else { exit 0 }
