```bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/ing.hcl
path "secret/data/ing/*" {
  capabilities = ["read"]
}
EOF
```
