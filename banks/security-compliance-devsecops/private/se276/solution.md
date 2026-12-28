```bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/db.hcl
path "secret/data/db/*" {
  capabilities = ["read"]
}
EOF
```
