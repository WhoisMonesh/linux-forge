```bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/blob.hcl
path "secret/data/blob/*" {
  capabilities = ["read"]
}
EOF
```
