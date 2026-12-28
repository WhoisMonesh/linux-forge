```bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/hook.hcl
path "secret/data/hook/*" {
  capabilities = ["read"]
}
EOF
```
