```bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/ci.hcl
path "secret/data/ci/*" {
  capabilities = ["read"]
}
EOF
```
