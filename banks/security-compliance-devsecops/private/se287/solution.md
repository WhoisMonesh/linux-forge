```bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/flow.hcl
path "secret/data/flow/*" {
  capabilities = ["read"]
}
EOF
```
