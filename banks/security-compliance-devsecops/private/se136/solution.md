```bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/blob.yaml
- rule: Detect blob Shell
  desc: Unexpected shell in blob
  priority: WARNING
EOF
```
