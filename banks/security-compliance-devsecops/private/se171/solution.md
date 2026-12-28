```bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/ha.yaml
- rule: Detect ha Shell
  desc: Unexpected shell in ha
  priority: WARNING
EOF
```
