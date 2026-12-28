```bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/fed.yaml
- rule: Detect fed Shell
  desc: Unexpected shell in fed
  priority: WARNING
EOF
```
