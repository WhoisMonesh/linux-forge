```bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/crm.hcl
path "secret/data/crm/*" {
  capabilities = ["read"]
}
EOF
```
