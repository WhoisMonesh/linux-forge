```bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/mail.yaml
- rule: Detect mail Shell
  desc: Unexpected shell in mail
  priority: WARNING
EOF
```
