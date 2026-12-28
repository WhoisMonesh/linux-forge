```bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/acct.md
# Game Day: acct

- Hypothesis: acct survives single-AZ failover
- Abort threshold: 5xx > 2%
EOF
```
