```bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/inv.md
# Game Day: inv

- Hypothesis: inv survives single-AZ failover
- Abort threshold: 5xx > 2%
EOF
```
