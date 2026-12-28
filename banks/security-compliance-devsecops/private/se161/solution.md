```bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/fin.yaml
- rule: Detect fin Shell
  desc: Unexpected shell in fin
  priority: WARNING
EOF
```
