```bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/iam.yaml
- rule: Detect iam Shell
  desc: Unexpected shell in iam
  priority: WARNING
EOF
```
