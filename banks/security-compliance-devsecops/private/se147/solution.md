```bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/cms.yaml
- rule: Detect cms Shell
  desc: Unexpected shell in cms
  priority: WARNING
EOF
```
