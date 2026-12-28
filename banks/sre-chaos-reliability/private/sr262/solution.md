```bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/bus.md
# Game Day: bus

- Hypothesis: bus survives single-AZ failover
- Abort threshold: 5xx > 2%
EOF
```
