```bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/meta.yaml
- rule: Detect meta Shell
  desc: Unexpected shell in meta
  priority: WARNING
EOF
```
