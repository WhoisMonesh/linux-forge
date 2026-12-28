```bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/docs.md
# Game Day: docs

- Hypothesis: docs survives single-AZ failover
- Abort threshold: 5xx > 2%
EOF
```
