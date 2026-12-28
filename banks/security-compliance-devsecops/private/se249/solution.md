```bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/acct.hcl
path "secret/data/acct/*" {
  capabilities = ["read"]
}
EOF
```
