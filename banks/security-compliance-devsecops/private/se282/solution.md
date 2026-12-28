```bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/exp.hcl
path "secret/data/exp/*" {
  capabilities = ["read"]
}
EOF
```
