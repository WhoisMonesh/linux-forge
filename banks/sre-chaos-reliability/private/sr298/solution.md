```bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/iam.md
# Game Day: iam

- Hypothesis: iam survives single-AZ failover
- Abort threshold: 5xx > 2%
EOF
```
