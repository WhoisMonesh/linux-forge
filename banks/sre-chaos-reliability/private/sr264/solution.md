```bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/calc.md
# Game Day: calc

- Hypothesis: calc survives single-AZ failover
- Abort threshold: 5xx > 2%
EOF
```
