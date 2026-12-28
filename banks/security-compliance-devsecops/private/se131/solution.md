```bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/auth.yaml
- rule: Detect auth Shell
  desc: Unexpected shell in auth
  priority: WARNING
EOF
```
