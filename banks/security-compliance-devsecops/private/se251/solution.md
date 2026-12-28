```bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/alert.hcl
path "secret/data/alert/*" {
  capabilities = ["read"]
}
EOF
```
