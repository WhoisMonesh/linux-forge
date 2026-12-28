```bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/edge.yaml
- rule: Detect edge Shell
  desc: Unexpected shell in edge
  priority: WARNING
EOF
```
