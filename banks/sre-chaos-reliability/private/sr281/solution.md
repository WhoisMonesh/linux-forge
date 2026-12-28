```bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/evt.md
# Game Day: evt

- Hypothesis: evt survives single-AZ failover
- Abort threshold: 5xx > 2%
EOF
```
