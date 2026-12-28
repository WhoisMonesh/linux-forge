```bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/boot.hcl
path "secret/data/boot/*" {
  capabilities = ["read"]
}
EOF
```
