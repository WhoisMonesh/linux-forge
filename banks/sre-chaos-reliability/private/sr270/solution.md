```bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/cli.md
# Game Day: cli

- Hypothesis: cli survives single-AZ failover
- Abort threshold: 5xx > 2%
EOF
```
