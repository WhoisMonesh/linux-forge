```bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/hr.yaml
- rule: Detect hr Shell
  desc: Unexpected shell in hr
  priority: WARNING
EOF
```
