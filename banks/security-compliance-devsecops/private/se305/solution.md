```bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/kiosk.hcl
path "secret/data/kiosk/*" {
  capabilities = ["read"]
}
EOF
```
