```bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/ing.yaml
- rule: Detect ing Shell
  desc: Unexpected shell in ing
  priority: WARNING
EOF
```
