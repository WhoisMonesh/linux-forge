```bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/data.md
# Game Day: data

- Hypothesis: data survives single-AZ failover
- Abort threshold: 5xx > 2%
EOF
```
