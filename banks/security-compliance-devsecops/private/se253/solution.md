```bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/app.hcl
path "secret/data/app/*" {
  capabilities = ["read"]
}
EOF
```
