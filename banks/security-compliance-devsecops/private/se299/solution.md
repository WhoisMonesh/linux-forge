```bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/idx.hcl
path "secret/data/idx/*" {
  capabilities = ["read"]
}
EOF
```
