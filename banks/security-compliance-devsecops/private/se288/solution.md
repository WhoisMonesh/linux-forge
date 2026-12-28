```bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/form.hcl
path "secret/data/form/*" {
  capabilities = ["read"]
}
EOF
```
