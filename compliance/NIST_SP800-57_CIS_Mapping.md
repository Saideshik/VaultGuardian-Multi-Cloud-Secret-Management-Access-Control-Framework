# NIST SP 800-57 & CIS Controls Mapping

| Control | Implemented By | Evidence/How-To |
|--------:|-----------------|-----------------|
| Key Generation & Storage | AWS KMS / Azure Key Vault / GCP KMS | `terraform/*/kms.tf` state + console screenshots |
| Key Rotation | Vault Transit + Rotator | Rotator logs; `vault/transit/setup.hcl` |
| Least Privilege | IAM Boundaries/Role Definitions | `terraform/iam_boundaries/*` |
| Secret Versioning | Vault KV v2 | `src/vaultguardian/kv_client.py` |
| Audit & Monitoring | CI checks, logs | `.github/workflows/ci.yml`, Vault audit device |
