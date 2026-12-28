```bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/db.yaml
- rule: Detect db Shell
  desc: Unexpected shell in db
  priority: WARNING
EOF
```
