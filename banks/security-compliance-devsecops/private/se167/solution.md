```bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/git.yaml
- rule: Detect git Shell
  desc: Unexpected shell in git
  priority: WARNING
EOF
```
