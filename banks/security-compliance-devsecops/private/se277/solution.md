```bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/dns.hcl
path "secret/data/dns/*" {
  capabilities = ["read"]
}
EOF
```
