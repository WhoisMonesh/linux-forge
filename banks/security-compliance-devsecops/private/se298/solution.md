```bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/iam.hcl
path "secret/data/iam/*" {
  capabilities = ["read"]
}
EOF
```
