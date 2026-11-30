<#
Visible, consent-based enrollment configuration helper.
This script does not install software, enable unattended access, hide windows,
create persistence, or launch a remote-control agent.
#>
[CmdletBinding()]
param(
    [Parameter(Mandatory=$true)]
    [ValidatePattern('^wss://')]
    [string]$Signal,
    [Parameter(Mandatory=$true)]
    [ValidateLength(3,80)]
    [string]$Room,
    [string]$Name = $env:COMPUTERNAME
)

$ErrorActionPreference = 'Stop'
Write-Host "CIPHER BLENDS OS — device configuration" -ForegroundColor Cyan
Write-Host "This creates a local configuration file only." -ForegroundColor Yellow
Write-Host "It does NOT install or start remote access software." -ForegroundColor Yellow
$confirm = Read-Host "Do you own/administer this device and approve creating this config? Type YES"
if ($confirm -cne 'YES') { Write-Host "Cancelled."; exit 0 }

$configDir = Join-Path $env:APPDATA 'CipherBlendsSupport'
New-Item -ItemType Directory -Force -Path $configDir | Out-Null
$configPath = Join-Path $configDir 'device.config.json'
$config = [ordered]@{
    signaling = $Signal
    room = $Room
    deviceName = $Name
    requireLocalApproval = $true
    unattended = $false
    showSessionIndicator = $true
    createdUtc = [DateTime]::UtcNow.ToString('o')
}
$config | ConvertTo-Json -Depth 4 | Set-Content -LiteralPath $configPath -Encoding UTF8
Write-Host "Configuration saved to: $configPath" -ForegroundColor Green
