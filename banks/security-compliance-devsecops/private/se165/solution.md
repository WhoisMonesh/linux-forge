```bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/fw.yaml
- rule: Detect fw Shell
  desc: Unexpected shell in fw
  priority: WARNING
EOF
```
