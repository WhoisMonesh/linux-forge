```bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/gql.yaml
- rule: Detect gql Shell
  desc: Unexpected shell in gql
  priority: WARNING
EOF
```
