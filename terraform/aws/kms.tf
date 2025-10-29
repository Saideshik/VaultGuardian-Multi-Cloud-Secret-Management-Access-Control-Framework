resource "aws_kms_key" "vaultguardian" {
  description = "VaultGuardian envelope key"
  deletion_window_in_days = 7
  enable_key_rotation    = true
}
