[CmdletBinding(SupportsShouldProcess=$true, ConfirmImpact='High')]
param([switch]$Apply)
$ErrorActionPreference = 'Stop'
$targets = @("$env:TEMP","$env:LOCALAPPDATA\Temp","$env:LOCALAPPDATA\npm-cache","$env:LOCALAPPDATA\Pip\cache") | Where-Object { $_ -and (Test-Path -LiteralPath $_) }
$items = foreach ($dir in $targets) {
    Get-ChildItem -LiteralPath $dir -Force -File -Recurse -ErrorAction SilentlyContinue
}
$total = ($items | Measure-Object -Property Length -Sum).Sum
if ($null -eq $total) { $total = 0 }
Write-Host ("Candidate files: {0}; potential space: {1:N1} MB" -f @($items).Count,($total / 1MB)) -ForegroundColor Cyan
if (-not $Apply) {
    Write-Host "Preview only. To delete these cache/temp files, rerun with -Apply and confirm each target." -ForegroundColor Yellow
    $targets | ForEach-Object { Write-Host "  $($_)" }
    exit 0
}
foreach ($dir in $targets) {
    if ($PSCmdlet.ShouldProcess($dir,'Delete files under this temporary/cache directory')) {
        Get-ChildItem -LiteralPath $dir -Force -File -Recurse -ErrorAction SilentlyContinue |
            Remove-Item -Force -WhatIf:$false -ErrorAction Continue
    }
}
Write-Host "Cleanup finished. Review free space with Get-PSDrive." -ForegroundColor Green
