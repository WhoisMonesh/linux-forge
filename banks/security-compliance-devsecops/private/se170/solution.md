```bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/gw.yaml
- rule: Detect gw Shell
  desc: Unexpected shell in gw
  priority: WARNING
EOF
```
