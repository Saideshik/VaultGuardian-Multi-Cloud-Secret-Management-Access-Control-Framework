path "kv/data/app" {
  capabilities = ["read", "update", "create", "list"]
}
path "transit/*" {
  capabilities = ["update", "create", "read"]
}
