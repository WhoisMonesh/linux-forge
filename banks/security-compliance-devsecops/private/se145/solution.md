```bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/ci.yaml
- rule: Detect ci Shell
  desc: Unexpected shell in ci
  priority: WARNING
EOF
```
