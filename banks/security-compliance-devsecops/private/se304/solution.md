```bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/key.hcl
path "secret/data/key/*" {
  capabilities = ["read"]
}
EOF
```
