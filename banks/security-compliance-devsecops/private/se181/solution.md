```bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/kiosk.yaml
- rule: Detect kiosk Shell
  desc: Unexpected shell in kiosk
  priority: WARNING
EOF
```
