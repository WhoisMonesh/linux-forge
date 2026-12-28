```bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/alert.md
# Game Day: alert

- Hypothesis: alert survives single-AZ failover
- Abort threshold: 5xx > 2%
EOF
```
