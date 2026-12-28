```bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/cart.hcl
path "secret/data/cart/*" {
  capabilities = ["read"]
}
EOF
```
