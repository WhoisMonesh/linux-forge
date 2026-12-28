```bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/git.hcl
path "secret/data/git/*" {
  capabilities = ["read"]
}
EOF
```
