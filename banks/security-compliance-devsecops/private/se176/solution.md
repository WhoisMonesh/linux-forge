```bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/img.yaml
- rule: Detect img Shell
  desc: Unexpected shell in img
  priority: WARNING
EOF
```
