```bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/mesh.hcl
path "secret/data/mesh/*" {
  capabilities = ["read"]
}
EOF
```
