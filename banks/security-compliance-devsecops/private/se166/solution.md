```bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/geo.yaml
- rule: Detect geo Shell
  desc: Unexpected shell in geo
  priority: WARNING
EOF
```
