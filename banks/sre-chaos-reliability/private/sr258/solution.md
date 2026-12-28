```bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/batch.md
# Game Day: batch

- Hypothesis: batch survives single-AZ failover
- Abort threshold: 5xx > 2%
EOF
```
