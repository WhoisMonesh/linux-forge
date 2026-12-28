```bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/hr.md
# Game Day: hr

- Hypothesis: hr survives single-AZ failover
- Abort threshold: 5xx > 2%
EOF
```
