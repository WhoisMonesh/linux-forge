```bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/edge.hcl
path "secret/data/edge/*" {
  capabilities = ["read"]
}
EOF
```
