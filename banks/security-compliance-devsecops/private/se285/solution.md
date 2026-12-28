```bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/fin.hcl
path "secret/data/fin/*" {
  capabilities = ["read"]
}
EOF
```
