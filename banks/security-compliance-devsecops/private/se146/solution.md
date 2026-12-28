```bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/cli.yaml
- rule: Detect cli Shell
  desc: Unexpected shell in cli
  priority: WARNING
EOF
```
