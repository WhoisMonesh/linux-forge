```bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/chat.yaml
- rule: Detect chat Shell
  desc: Unexpected shell in chat
  priority: WARNING
EOF
```
