```bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/cdn.hcl
path "secret/data/cdn/*" {
  capabilities = ["read"]
}
EOF
```
