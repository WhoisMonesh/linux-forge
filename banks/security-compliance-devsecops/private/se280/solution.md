```bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/etl.hcl
path "secret/data/etl/*" {
  capabilities = ["read"]
}
EOF
```
