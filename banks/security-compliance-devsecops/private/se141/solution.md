```bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/cart.yaml
- rule: Detect cart Shell
  desc: Unexpected shell in cart
  priority: WARNING
EOF
```
