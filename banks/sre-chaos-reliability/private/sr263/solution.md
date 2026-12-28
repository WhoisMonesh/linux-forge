```bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/cache.md
# Game Day: cache

- Hypothesis: cache survives single-AZ failover
- Abort threshold: 5xx > 2%
EOF
```
