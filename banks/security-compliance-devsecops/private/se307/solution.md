```bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/mail.hcl
path "secret/data/mail/*" {
  capabilities = ["read"]
}
EOF
```
