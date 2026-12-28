```bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/ha.hcl
path "secret/data/ha/*" {
  capabilities = ["read"]
}
EOF
```
