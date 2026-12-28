```bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/cert.yaml
- rule: Detect cert Shell
  desc: Unexpected shell in cert
  priority: WARNING
EOF
```
