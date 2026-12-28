```bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/cdn.md
# Game Day: cdn

- Hypothesis: cdn survives single-AZ failover
- Abort threshold: 5xx > 2%
EOF
```
