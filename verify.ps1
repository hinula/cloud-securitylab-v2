$ErrorActionPreference = "SilentlyContinue"
Set-Location $PSScriptRoot

function Pass($msg) { Write-Host "[✓] $msg" -ForegroundColor Green }
function Fail($msg) { Write-Host "[X] $msg" -ForegroundColor Red; $script:Failures++ }

$Failures = 0
Write-Host ""
Write-Host "==============================================" -ForegroundColor Cyan
Write-Host "      CLOUD SECURITY LAB v2 - CHECKER        " -ForegroundColor Cyan
Write-Host "==============================================" -ForegroundColor Cyan
Write-Host ""

if (Get-Command docker -ErrorAction SilentlyContinue) { Pass "Docker CLI" } else { Fail "Docker CLI" }
if (Get-Command terraform -ErrorAction SilentlyContinue) { Pass "Terraform" } else { Fail "Terraform" }

try { docker info *> $null; Pass "Docker Engine" } catch { Fail "Docker Engine calisiyor" }

$services = docker compose ps --format "{{.Service}}|{{.State}}" 2>$null
if ($services -match "localstack\|running") { Pass "LocalStack container" } else { Fail "LocalStack container" }
if ($services -match "vulnerable-app\|running") { Pass "Vulnerable app container" } else { Fail "Vulnerable app container" }
if ($services -match "ctf\|running") { Pass "CTF interface container" } else { Fail "CTF interface container" }

try { Invoke-WebRequest -Uri "http://localhost:4566/_localstack/health" -UseBasicParsing -TimeoutSec 3 | Out-Null; Pass "LocalStack HTTP :4566" } catch { Fail "LocalStack HTTP :4566" }
try { Invoke-WebRequest -Uri "http://localhost:8090" -UseBasicParsing -TimeoutSec 3 | Out-Null; Pass "CTF UI HTTP :8090" } catch { Fail "CTF UI HTTP :8090" }

Write-Host ""
if ($Failures -eq 0) {
    Write-Host "STATUS: READY" -ForegroundColor Green
    Write-Host "Open: http://localhost:8090" -ForegroundColor Cyan
} else {
    Write-Host "STATUS: $Failures CHECK(S) FAILED" -ForegroundColor Red
    Write-Host "Try: .\reset.ps1 -Wipe" -ForegroundColor Yellow
}
Write-Host ""
exit $Failures
