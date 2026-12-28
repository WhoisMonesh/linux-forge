```bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/grpc.hcl
path "secret/data/grpc/*" {
  capabilities = ["read"]
}
EOF
```
