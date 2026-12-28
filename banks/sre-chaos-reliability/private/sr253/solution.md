```bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/app.md
# Game Day: app

- Hypothesis: app survives single-AZ failover
- Abort threshold: 5xx > 2%
EOF
```
