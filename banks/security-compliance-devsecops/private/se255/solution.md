```bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/auth.hcl
path "secret/data/auth/*" {
  capabilities = ["read"]
}
EOF
```
