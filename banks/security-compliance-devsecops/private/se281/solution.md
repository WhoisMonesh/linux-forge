```bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/evt.hcl
path "secret/data/evt/*" {
  capabilities = ["read"]
}
EOF
```
