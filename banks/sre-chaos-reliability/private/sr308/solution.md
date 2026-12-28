```bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/map.md
# Game Day: map

- Hypothesis: map survives single-AZ failover
- Abort threshold: 5xx > 2%
EOF
```
