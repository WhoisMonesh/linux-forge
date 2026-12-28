```bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/calc.hcl
path "secret/data/calc/*" {
  capabilities = ["read"]
}
EOF
```
