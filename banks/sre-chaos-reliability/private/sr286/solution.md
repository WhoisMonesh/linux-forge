```bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/flag.md
# Game Day: flag

- Hypothesis: flag survives single-AZ failover
- Abort threshold: 5xx > 2%
EOF
```
