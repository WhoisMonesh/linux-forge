```bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/cache.hcl
path "secret/data/cache/*" {
  capabilities = ["read"]
}
EOF
```
