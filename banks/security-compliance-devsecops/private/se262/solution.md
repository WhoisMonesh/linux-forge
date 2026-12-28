```bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/bus.hcl
path "secret/data/bus/*" {
  capabilities = ["read"]
}
EOF
```
