```bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/meta.md
# Game Day: meta

- Hypothesis: meta survives single-AZ failover
- Abort threshold: 5xx > 2%
EOF
```
