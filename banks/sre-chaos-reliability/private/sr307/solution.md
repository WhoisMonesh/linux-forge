```bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/mail.md
# Game Day: mail

- Hypothesis: mail survives single-AZ failover
- Abort threshold: 5xx > 2%
EOF
```
