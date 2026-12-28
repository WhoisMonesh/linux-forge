```bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/fed.hcl
path "secret/data/fed/*" {
  capabilities = ["read"]
}
EOF
```
