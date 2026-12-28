```bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/flag.hcl
path "secret/data/flag/*" {
  capabilities = ["read"]
}
EOF
```
