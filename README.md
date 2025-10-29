# VaultGuardian – Multi-Cloud Secret Management & Access Control Framework

**Goal:** Secure credentials and API keys across AWS, Azure, and GCP using HashiCorp Vault, KMS, and Terraform.  
**Stack:** Python · Terraform · HashiCorp Vault · AWS KMS · Azure Key Vault · GCP Secret Manager · GitHub Actions

## Features
- Automated secret rotation, versioning, and envelope encryption via **Vault + KMS**.
- Enforce least-privilege access via **Terraform IAM boundary templates** and per-cloud policies.
- **CI/CD secret leak detection** (pre-commit + pipeline scanner) and policy-as-code checks.
- Compliance checks mapped to **NIST SP 800-57** and **CIS Benchmarks**.
- Pluggable **machine identity** bootstrap for workloads (JWT/OIDC, SPIFFE/SPIRE-ready hooks).

## Repository Layout
```
VaultGuardian/
  README.md
  LICENSE
  .gitignore
  .pre-commit-config.yaml
  requirements.txt
  Makefile
  compliance/NIST_SP800-57_CIS_Mapping.md
  scripts/bootstrap.sh
  scripts/rotate_demo.sh
  src/vaultguardian/rotator.py
  src/vaultguardian/kv_client.py
  vault/policies/app.hcl
  vault/policies/admin.hcl
  vault/transit/setup.hcl
  terraform/
    providers.tf
    variables.tf
    outputs.tf
    iam_boundaries/
      aws_boundary.json
      azure_role.json
      gcp_sa_policy.json
    aws/
      kms.tf
      secrets.tf
      iam.tf
    azure/
      keyvault.tf
      iam.tf
    gcp/
      kms.tf
      secrets.tf
      iam.tf
  .github/workflows/ci.yml
```
## Quick Start
1. **Provision KMS + secret stores** per cloud using Terraform modules in `terraform/aws`, `terraform/azure`, `terraform/gcp`.
2. **Initialize Vault** and enable `transit` + `kv` engines. Apply policies from `vault/policies`.
3. **Set environment**:
   ```bash
   export VAULT_ADDR=http://127.0.0.1:8200
   export VAULT_TOKEN=root # dev only
   ```
4. **Install** and run the rotator:
   ```bash
   pip install -r requirements.txt
   python -m vaultguardian.rotator --provider aws --name APP_DB_PASSWORD --rotate
   ```
5. **Pre-commit & CI** (detect-secrets, policy checks):
   ```bash
   pre-commit install
   pre-commit run --all-files
   ```

## Compliance
See `compliance/NIST_SP800-57_CIS_Mapping.md` for implemented controls and verification steps.

## Notes
- Default configs are **safe dev stubs**. Review and harden for production (network ACLs, auth methods, HSM-backed KMS).
- Consider integrating SPIFFE/SPIRE or Vault Agent for workload identity.
