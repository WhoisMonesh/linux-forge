```bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/fw.md
# Game Day: fw

- Hypothesis: fw survives single-AZ failover
- Abort threshold: 5xx > 2%
EOF
```
