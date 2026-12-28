```bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/cron.yaml
- rule: Detect cron Shell
  desc: Unexpected shell in cron
  priority: WARNING
EOF
```
