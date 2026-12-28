```bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/core.yaml
- rule: Detect core Shell
  desc: Unexpected shell in core
  priority: WARNING
EOF
```
