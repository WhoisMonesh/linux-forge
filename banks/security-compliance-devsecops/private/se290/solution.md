```bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/geo.hcl
path "secret/data/geo/*" {
  capabilities = ["read"]
}
EOF
```
