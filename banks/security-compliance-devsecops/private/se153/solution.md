```bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/dns.yaml
- rule: Detect dns Shell
  desc: Unexpected shell in dns
  priority: WARNING
EOF
```
