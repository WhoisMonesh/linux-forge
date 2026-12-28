```bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/log.md
# Game Day: log

- Hypothesis: log survives single-AZ failover
- Abort threshold: 5xx > 2%
EOF
```
