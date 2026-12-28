```bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/bill.hcl
path "secret/data/bill/*" {
  capabilities = ["read"]
}
EOF
```
