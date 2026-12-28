```bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/idx.yaml
- rule: Detect idx Shell
  desc: Unexpected shell in idx
  priority: WARNING
EOF
```
