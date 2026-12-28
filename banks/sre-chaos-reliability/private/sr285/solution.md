```bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/fin.md
# Game Day: fin

- Hypothesis: fin survives single-AZ failover
- Abort threshold: 5xx > 2%
EOF
```
