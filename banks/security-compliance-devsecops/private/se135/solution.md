```bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/bill.yaml
- rule: Detect bill Shell
  desc: Unexpected shell in bill
  priority: WARNING
EOF
```
