```bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/auth.md
# Game Day: auth

- Hypothesis: auth survives single-AZ failover
- Abort threshold: 5xx > 2%
EOF
```
