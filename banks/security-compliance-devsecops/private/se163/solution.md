```bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/flow.yaml
- rule: Detect flow Shell
  desc: Unexpected shell in flow
  priority: WARNING
EOF
```
