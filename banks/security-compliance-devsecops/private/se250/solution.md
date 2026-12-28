```bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/adm.hcl
path "secret/data/adm/*" {
  capabilities = ["read"]
}
EOF
```
