```bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/cache.yaml
- rule: Detect cache Shell
  desc: Unexpected shell in cache
  priority: WARNING
EOF
```
