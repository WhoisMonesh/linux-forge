```bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/etl.yaml
- rule: Detect etl Shell
  desc: Unexpected shell in etl
  priority: WARNING
EOF
```
