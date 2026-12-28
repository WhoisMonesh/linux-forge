```bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/auto.hcl
path "secret/data/auto/*" {
  capabilities = ["read"]
}
EOF
```
