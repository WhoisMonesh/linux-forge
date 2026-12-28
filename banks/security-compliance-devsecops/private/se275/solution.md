```bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/data.hcl
path "secret/data/data/*" {
  capabilities = ["read"]
}
EOF
```
