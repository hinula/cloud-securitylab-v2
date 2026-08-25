# v2 Notes

This package is a Windows-first rebuild of the original Cloud Security Lab.

Key fixes:
- Windows-native `setup.ps1`, `verify.ps1`, `reset.ps1`.
- Uses `docker compose` rather than legacy `docker-compose`.
- Removes the dangerous `/:/host` mount and replaces it with an isolated Docker-managed `lab_host` volume.
- Removes the unnecessary EC2 Terraform layer from the local challenge path.
- Fixes the leaked `.env` credentials so they are generated from the actual Terraform IAM access key instead of hard-coded values that could differ from the created user.
- Adds a real completion screen, timer, progress state, name entry and printable certificate.
- Adds troubleshooting documentation.
