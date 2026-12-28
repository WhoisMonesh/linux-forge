```bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/hook.yaml
- rule: Detect hook Shell
  desc: Unexpected shell in hook
  priority: WARNING
EOF
```
