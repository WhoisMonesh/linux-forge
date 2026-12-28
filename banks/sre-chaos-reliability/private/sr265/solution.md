```bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/cart.md
# Game Day: cart

- Hypothesis: cart survives single-AZ failover
- Abort threshold: 5xx > 2%
EOF
```
