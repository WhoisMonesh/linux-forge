```bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/bill.md
# Game Day: bill

- Hypothesis: bill survives single-AZ failover
- Abort threshold: 5xx > 2%
EOF
```
