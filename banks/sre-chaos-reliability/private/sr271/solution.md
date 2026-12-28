```bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/cms.md
# Game Day: cms

- Hypothesis: cms survives single-AZ failover
- Abort threshold: 5xx > 2%
EOF
```
