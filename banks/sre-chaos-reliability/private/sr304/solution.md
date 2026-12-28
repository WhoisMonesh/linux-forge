```bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/key.md
# Game Day: key

- Hypothesis: key survives single-AZ failover
- Abort threshold: 5xx > 2%
EOF
```
