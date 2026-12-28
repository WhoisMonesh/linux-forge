```bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/crm.yaml
- rule: Detect crm Shell
  desc: Unexpected shell in crm
  priority: WARNING
EOF
```
