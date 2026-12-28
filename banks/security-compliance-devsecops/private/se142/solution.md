```bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/cdn.yaml
- rule: Detect cdn Shell
  desc: Unexpected shell in cdn
  priority: WARNING
EOF
```
