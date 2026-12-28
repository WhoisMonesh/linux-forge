```bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/bak.hcl
path "secret/data/bak/*" {
  capabilities = ["read"]
}
EOF
```
