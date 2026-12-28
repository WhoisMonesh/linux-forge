```bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/inv.hcl
path "secret/data/inv/*" {
  capabilities = ["read"]
}
EOF
```
