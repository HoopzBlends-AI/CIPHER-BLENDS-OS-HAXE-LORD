$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$pass = 0
$fail = 0
$warnings = 0

function Test-Check([string]$Name, [bool]$Condition) {
    if ($Condition) { Write-Host "PASS  $Name" -ForegroundColor Green; $script:pass++ }
    else { Write-Host "FAIL  $Name" -ForegroundColor Red; $script:fail++ }
}
function Write-WarningCheck([string]$Name) {
    Write-Host "WARN  $Name" -ForegroundColor Yellow
    $script:warnings++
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

$htmlPath = Join-Path $root 'index.html'
if (Test-Path -LiteralPath $htmlPath) {
    $html = Get-Content -LiteralPath $htmlPath -Raw
    Test-Check 'AJEH interface clearly labelled as demo' ($html.Contains('DEMO MODE'))
    Test-Check 'AJEH demo discloses no live model connection' ($html.Contains('not connected to a live AI model'))
    Test-Check 'password field uses masked input' ($html.Contains('type="password"'))
    Test-Check 'Caesar cipher carries educational-only warning' ($html.Contains('not secure encryption'))
    Test-Check 'chat output uses textContent rather than user-controlled innerHTML' ($html.Contains("textContent = '[YOU]: ' + q") -and $html.Contains("textContent = '[AJEH DEMO]: ' + reply"))
    Test-Check 'responsive mobile layout exists' ($html.Contains('@media (max-width: 720px)'))
    Test-Check 'expired Hoopz Blends store URL is absent' (-not $html.Contains('hoopzblends.store'))
}

$missing = @('signaling-server/server.js','host-agent/main.js','client-viewer/viewer.html')
foreach ($file in $missing) {
    if (-not (Test-Path -LiteralPath (Join-Path $root $file))) {
        Write-WarningCheck "remote-support component not implemented: $file"
    } else {
        Test-Check "remote-support component exists: $file" $true
    }
}

$compose = Join-Path $PSScriptRoot 'docker-compose.yaml'
if (Get-Command docker -ErrorAction SilentlyContinue) {
    docker compose -f $compose config --quiet
    Test-Check 'Docker Compose configuration parses' ($LASTEXITCODE -eq 0)
} else {
    Write-WarningCheck 'Docker Compose validation skipped (Docker not installed)'
}

Write-Host ""
Write-Host "$pass passed, $fail failed, $warnings warnings"
if ($fail -gt 0) { exit 1 } else { exit 0 }
