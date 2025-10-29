#!/usr/bin/env bash
set -euo pipefail

echo "[*] Demo: rotate APP_DB_PASSWORD"
python -m vaultguardian.rotator --provider aws --name APP_DB_PASSWORD --rotate --kv-path kv/app
