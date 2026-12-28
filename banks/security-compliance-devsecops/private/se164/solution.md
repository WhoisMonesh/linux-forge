```bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/form.yaml
- rule: Detect form Shell
  desc: Unexpected shell in form
  priority: WARNING
EOF
```
