```bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/arch.yaml
- rule: Detect arch Shell
  desc: Unexpected shell in arch
  priority: WARNING
EOF
```
