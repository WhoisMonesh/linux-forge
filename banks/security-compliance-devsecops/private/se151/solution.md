```bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/data.yaml
- rule: Detect data Shell
  desc: Unexpected shell in data
  priority: WARNING
EOF
```
