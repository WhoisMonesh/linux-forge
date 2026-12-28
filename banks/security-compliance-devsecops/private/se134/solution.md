```bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/batch.yaml
- rule: Detect batch Shell
  desc: Unexpected shell in batch
  priority: WARNING
EOF
```
