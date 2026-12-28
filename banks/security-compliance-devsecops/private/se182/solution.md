```bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/log.yaml
- rule: Detect log Shell
  desc: Unexpected shell in log
  priority: WARNING
EOF
```
