```bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/cms.hcl
path "secret/data/cms/*" {
  capabilities = ["read"]
}
EOF
```
