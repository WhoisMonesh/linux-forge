```bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/img.hcl
path "secret/data/img/*" {
  capabilities = ["read"]
}
EOF
```
