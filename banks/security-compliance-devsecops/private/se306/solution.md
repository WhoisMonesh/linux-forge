```bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/log.hcl
path "secret/data/log/*" {
  capabilities = ["read"]
}
EOF
```
