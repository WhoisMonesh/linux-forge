```bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/boot.yaml
- rule: Detect boot Shell
  desc: Unexpected shell in boot
  priority: WARNING
EOF
```
