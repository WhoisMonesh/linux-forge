```bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/chat.hcl
path "secret/data/chat/*" {
  capabilities = ["read"]
}
EOF
```
