```bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/file.yaml
- rule: Detect file Shell
  desc: Unexpected shell in file
  priority: WARNING
EOF
```
