```bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/evt.yaml
- rule: Detect evt Shell
  desc: Unexpected shell in evt
  priority: WARNING
EOF
```
