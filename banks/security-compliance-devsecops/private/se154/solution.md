```bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/docs.yaml
- rule: Detect docs Shell
  desc: Unexpected shell in docs
  priority: WARNING
EOF
```
