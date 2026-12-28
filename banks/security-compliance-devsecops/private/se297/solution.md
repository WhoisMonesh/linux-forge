```bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/hr.hcl
path "secret/data/hr/*" {
  capabilities = ["read"]
}
EOF
```
