```bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/map.yaml
- rule: Detect map Shell
  desc: Unexpected shell in map
  priority: WARNING
EOF
```
