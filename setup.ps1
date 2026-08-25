$ErrorActionPreference = "Stop"
Set-Location $PSScriptRoot

function Require-Command($name, $installHint) {
    if (-not (Get-Command $name -ErrorAction SilentlyContinue)) {
        Write-Host "[X] $name bulunamadi." -ForegroundColor Red
        Write-Host "    $installHint" -ForegroundColor Yellow
        exit 1
    }
    Write-Host "[✓] $name bulundu." -ForegroundColor Green
}

Write-Host ""
Write-Host "==============================================" -ForegroundColor Cyan
Write-Host "        CLOUD SECURITY LAB v2                 " -ForegroundColor Cyan
Write-Host "        Windows Setup                         " -ForegroundColor Cyan
Write-Host "==============================================" -ForegroundColor Cyan
Write-Host ""

Write-Host "[1/5] Gereksinimler kontrol ediliyor..."
Require-Command "docker" "Docker Desktop kur: https://www.docker.com/products/docker-desktop/"
Require-Command "terraform" "Terraform kur: https://developer.hashicorp.com/terraform/install"

Write-Host ""
Write-Host "[2/5] Docker Engine kontrol ediliyor..."
try {
    docker info *> $null
} catch {
    Write-Host "[X] Docker Desktop calismiyor. Docker Desktop'i acip tekrar deneyin." -ForegroundColor Red
    exit 1
}
Write-Host "[✓] Docker Engine aktif." -ForegroundColor Green

docker compose version

Write-Host ""
Write-Host "[3/5] LocalStack baslatiliyor..."
docker compose up -d localstack

Write-Host "LocalStack'in hazir olmasi bekleniyor..."
$ready = $false
for ($i = 0; $i -lt 40; $i++) {
    try {
        $r = Invoke-WebRequest -Uri "http://localhost:4566/_localstack/health" -UseBasicParsing -TimeoutSec 2
        if ($r.StatusCode -eq 200) { $ready = $true; break }
    } catch {}
    Start-Sleep -Seconds 2
}

if (-not $ready) {
    Write-Host "[X] LocalStack hazir olmadi." -ForegroundColor Red
    docker compose logs --tail=80 localstack
    exit 1
}
Write-Host "[✓] LocalStack hazir." -ForegroundColor Green

Write-Host ""
Write-Host "[4/5] Terraform altyapisi kuruluyor..."
Push-Location terraform
terraform init -input=false
terraform apply -auto-approve -input=false
Pop-Location

Write-Host ""
Write-Host "[5/5] Lab servisleri baslatiliyor..."
docker compose up -d vulnerable-app ctf

Write-Host ""
& "$PSScriptRoot\verify.ps1"
