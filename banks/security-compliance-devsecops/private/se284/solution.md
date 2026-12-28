```bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/file.hcl
path "secret/data/file/*" {
  capabilities = ["read"]
}
EOF
```
