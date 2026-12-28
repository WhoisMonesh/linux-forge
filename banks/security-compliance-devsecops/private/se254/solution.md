```bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/arch.hcl
path "secret/data/arch/*" {
  capabilities = ["read"]
}
EOF
```
