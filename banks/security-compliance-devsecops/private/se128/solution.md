```bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/api.yaml
- rule: Detect api Shell
  desc: Unexpected shell in api
  priority: WARNING
EOF
```
