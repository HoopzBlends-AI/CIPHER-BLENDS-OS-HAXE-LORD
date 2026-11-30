$ErrorActionPreference = 'Stop'
$base = 'http://127.0.0.1:8080'
try {
    $health = Invoke-RestMethod -Uri "$base/api/health" -Method Get -TimeoutSec 3
    if ($health.ok -ne $true) { throw 'Health endpoint did not report ok=true.' }
} catch {
    Write-Host "Local service is not responding at $base." -ForegroundColor Yellow
    Write-Host "Start only a server you have reviewed and trust. No process was started or stopped."
    exit 1
}
Start-Process "$base/console"
Write-Host "Opened $base/console" -ForegroundColor Green
