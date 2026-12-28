```bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/meta.hcl
path "secret/data/meta/*" {
  capabilities = ["read"]
}
EOF
```
