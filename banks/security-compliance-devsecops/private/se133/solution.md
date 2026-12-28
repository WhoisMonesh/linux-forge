```bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/bak.yaml
- rule: Detect bak Shell
  desc: Unexpected shell in bak
  priority: WARNING
EOF
```
