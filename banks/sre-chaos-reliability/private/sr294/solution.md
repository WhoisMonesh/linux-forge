```bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/gw.md
# Game Day: gw

- Hypothesis: gw survives single-AZ failover
- Abort threshold: 5xx > 2%
EOF
```
