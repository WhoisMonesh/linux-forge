```bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/auto.yaml
- rule: Detect auto Shell
  desc: Unexpected shell in auto
  priority: WARNING
EOF
```
