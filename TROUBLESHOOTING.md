# Troubleshooting — Cloud Security Lab v2

## Docker Engine çalışmıyor

Docker Desktop'ı aç:

```powershell
docker info
```

Bu komut hata veriyorsa lab başlamaz.

## Port 4566 veya 8090 kullanımda

```powershell
Get-NetTCPConnection -LocalPort 4566,8090 -ErrorAction SilentlyContinue
```

Kullanılan servisi kapat veya portları `docker-compose.yml` içinde değiştir.

## LocalStack hazır olmuyor

```powershell
docker compose logs --tail=100 localstack
```

Sonra:

```powershell
.\reset.ps1 -Wipe
.\setup.ps1
```

## Terraform hata veriyor

```powershell
cd terraform
terraform init
terraform validate
```

Sonra kök dizine dönüp:

```powershell
.\setup.ps1
```

## CTF açılıyor ama container yok

```powershell
docker compose ps
docker compose logs --tail=100 vulnerable-app
```

## Her şeyi baştan yapmak istiyorum

```powershell
.\reset.ps1 -Wipe
.\setup.ps1
```
