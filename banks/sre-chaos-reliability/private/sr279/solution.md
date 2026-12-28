```bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/edge.md
# Game Day: edge

- Hypothesis: edge survives single-AZ failover
- Abort threshold: 5xx > 2%
EOF
```
