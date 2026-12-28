```bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/core.md
# Game Day: core

- Hypothesis: core survives single-AZ failover
- Abort threshold: 5xx > 2%
EOF
```
