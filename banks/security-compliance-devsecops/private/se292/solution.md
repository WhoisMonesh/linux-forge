```bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/gql.hcl
path "secret/data/gql/*" {
  capabilities = ["read"]
}
EOF
```
