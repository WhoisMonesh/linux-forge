```bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/cron.hcl
path "secret/data/cron/*" {
  capabilities = ["read"]
}
EOF
```
