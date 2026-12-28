```bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/cli.hcl
path "secret/data/cli/*" {
  capabilities = ["read"]
}
EOF
```
