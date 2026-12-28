```bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/cron.md
# Game Day: cron

- Hypothesis: cron survives single-AZ failover
- Abort threshold: 5xx > 2%
EOF
```
