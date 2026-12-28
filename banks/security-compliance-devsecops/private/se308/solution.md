```bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/map.hcl
path "secret/data/map/*" {
  capabilities = ["read"]
}
EOF
```
