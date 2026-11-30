$ErrorActionPreference = 'Stop'
Write-Host "Cannot start the remote-support stack: required signaling-server and host-agent folders are missing." -ForegroundColor Yellow
Write-Host "No processes were stopped or started."
exit 2
