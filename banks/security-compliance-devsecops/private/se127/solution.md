```bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/alert.yaml
- rule: Detect alert Shell
  desc: Unexpected shell in alert
  priority: WARNING
EOF
```
