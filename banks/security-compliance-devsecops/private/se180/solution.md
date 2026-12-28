```bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/key.yaml
- rule: Detect key Shell
  desc: Unexpected shell in key
  priority: WARNING
EOF
```
