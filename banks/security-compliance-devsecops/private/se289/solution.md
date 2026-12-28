```bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/fw.hcl
path "secret/data/fw/*" {
  capabilities = ["read"]
}
EOF
```
