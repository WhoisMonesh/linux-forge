```bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/batch.hcl
path "secret/data/batch/*" {
  capabilities = ["read"]
}
EOF
```
