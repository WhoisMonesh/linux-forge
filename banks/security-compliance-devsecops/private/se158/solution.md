```bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/exp.yaml
- rule: Detect exp Shell
  desc: Unexpected shell in exp
  priority: WARNING
EOF
```
