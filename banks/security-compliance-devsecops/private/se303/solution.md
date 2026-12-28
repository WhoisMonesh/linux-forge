```bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/job.hcl
path "secret/data/job/*" {
  capabilities = ["read"]
}
EOF
```
