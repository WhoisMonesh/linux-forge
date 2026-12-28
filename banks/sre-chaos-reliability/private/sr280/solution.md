```bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/etl.md
# Game Day: etl

- Hypothesis: etl survives single-AZ failover
- Abort threshold: 5xx > 2%
EOF
```
