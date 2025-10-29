#!/usr/bin/env bash
set -euo pipefail

echo "[*] Bootstrapping local dev Vault (dev server assumed)"
vault secrets enable -path=kv kv-v2 || true
vault secrets enable transit || true
vault policy write app vault/policies/app.hcl
vault policy write admin vault/policies/admin.hcl

echo "[*] Creating example secret"
vault kv put kv/app APP_DB_PASSWORD=changeme-$(date +%s)

echo "[*] Transit key"
vault write -f transit/keys/app-key || true

echo "[+] Done"
