```bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/cert.hcl
path "secret/data/cert/*" {
  capabilities = ["read"]
}
EOF
```
