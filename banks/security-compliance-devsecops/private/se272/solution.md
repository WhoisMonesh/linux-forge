```bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/core.hcl
path "secret/data/core/*" {
  capabilities = ["read"]
}
EOF
```
