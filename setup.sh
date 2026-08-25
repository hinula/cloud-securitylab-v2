#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

command -v docker >/dev/null || { echo "[X] Docker gerekli."; exit 1; }
command -v terraform >/dev/null || { echo "[X] Terraform gerekli."; exit 1; }
docker info >/dev/null 2>&1 || { echo "[X] Docker Engine calismiyor."; exit 1; }

echo "[1/4] LocalStack baslatiliyor..."
docker compose up -d localstack

echo "[2/4] LocalStack bekleniyor..."
for i in {1..40}; do
  if curl -fsS http://localhost:4566/_localstack/health >/dev/null 2>&1; then break; fi
  sleep 2
done
curl -fsS http://localhost:4566/_localstack/health >/dev/null

echo "[3/4] Terraform uygulanıyor..."
cd terraform
terraform init -input=false
terraform apply -auto-approve -input=false
cd ..

echo "[4/4] Lab servisleri baslatiliyor..."
docker compose up -d vulnerable-app ctf

echo
echo "=============================================="
echo "LAB READY"
echo "CTF:       http://localhost:8090"
echo "LocalStack: http://localhost:4566"
echo "=============================================="
