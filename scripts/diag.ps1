$base = 'http://127.0.0.1:8080'
try {
    $health = Invoke-RestMethod -Uri "$base/api/health" -TimeoutSec 3
    Write-Host "Service responded: ok=$($health.ok)"
} catch {
    Write-Host "No local service responded at $base. This archive does not include the signaling server." -ForegroundColor Yellow
    exit 1
}
