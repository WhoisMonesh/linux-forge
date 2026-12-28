```bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/gql.md
# Game Day: gql

- Hypothesis: gql survives single-AZ failover
- Abort threshold: 5xx > 2%
EOF
```
