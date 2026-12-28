```bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/auto.md
# Game Day: auto

- Hypothesis: auto survives single-AZ failover
- Abort threshold: 5xx > 2%
EOF
```
