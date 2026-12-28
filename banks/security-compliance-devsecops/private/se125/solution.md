```bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/acct.yaml
- rule: Detect acct Shell
  desc: Unexpected shell in acct
  priority: WARNING
EOF
```
