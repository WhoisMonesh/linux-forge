```bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/api.hcl
path "secret/data/api/*" {
  capabilities = ["read"]
}
EOF
```
