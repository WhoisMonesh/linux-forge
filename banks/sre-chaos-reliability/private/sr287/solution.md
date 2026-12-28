```bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/flow.md
# Game Day: flow

- Hypothesis: flow survives single-AZ failover
- Abort threshold: 5xx > 2%
EOF
```
