```bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/gw.hcl
path "secret/data/gw/*" {
  capabilities = ["read"]
}
EOF
```
