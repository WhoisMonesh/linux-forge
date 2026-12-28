```bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/fed.md
# Game Day: fed

- Hypothesis: fed survives single-AZ failover
- Abort threshold: 5xx > 2%
EOF
```
