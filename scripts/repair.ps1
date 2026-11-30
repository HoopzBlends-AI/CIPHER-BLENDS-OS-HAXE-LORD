$ErrorActionPreference = 'Stop'
Write-Host "Dependency repair is unavailable: signaling-server and host-agent source folders were not included." -ForegroundColor Yellow
Write-Host "Add the complete application source before installing dependencies."
exit 2
