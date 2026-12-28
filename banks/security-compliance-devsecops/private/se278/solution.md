```bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/docs.hcl
path "secret/data/docs/*" {
  capabilities = ["read"]
}
EOF
```
