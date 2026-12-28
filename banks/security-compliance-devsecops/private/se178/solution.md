```bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/inv.yaml
- rule: Detect inv Shell
  desc: Unexpected shell in inv
  priority: WARNING
EOF
```
