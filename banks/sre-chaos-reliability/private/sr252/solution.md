```bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/api.md
# Game Day: api

- Hypothesis: api survives single-AZ failover
- Abort threshold: 5xx > 2%
EOF
```
