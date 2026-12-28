```bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/adm.yaml
- rule: Detect adm Shell
  desc: Unexpected shell in adm
  priority: WARNING
EOF
```
