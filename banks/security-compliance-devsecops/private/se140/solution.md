```bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/calc.yaml
- rule: Detect calc Shell
  desc: Unexpected shell in calc
  priority: WARNING
EOF
```
