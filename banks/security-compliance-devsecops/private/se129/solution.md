```bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/app.yaml
- rule: Detect app Shell
  desc: Unexpected shell in app
  priority: WARNING
EOF
```
