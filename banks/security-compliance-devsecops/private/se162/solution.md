```bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/flag.yaml
- rule: Detect flag Shell
  desc: Unexpected shell in flag
  priority: WARNING
EOF
```
