```bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/bus.yaml
- rule: Detect bus Shell
  desc: Unexpected shell in bus
  priority: WARNING
EOF
```
