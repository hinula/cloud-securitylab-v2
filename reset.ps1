param([switch]$Wipe)
$ErrorActionPreference = "Stop"
Set-Location $PSScriptRoot

Write-Host ""
Write-Host "Cloud Security Lab reset" -ForegroundColor Cyan
Write-Host ""

if ($Wipe) {
    docker compose down -v --remove-orphans
    Write-Host "[✓] Containers and lab volumes removed." -ForegroundColor Green
} else {
    docker compose down --remove-orphans
    Write-Host "[✓] Containers stopped/removed. Volumes kept." -ForegroundColor Green
}

if (Test-Path "$PSScriptRoot\terraform\.terraform") {
    Write-Host "Terraform state is kept for a normal reset." -ForegroundColor DarkGray
}

Write-Host "Run .\setup.ps1 to start again." -ForegroundColor Cyan
