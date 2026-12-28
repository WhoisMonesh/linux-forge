```bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/chat.md
# Game Day: chat

- Hypothesis: chat survives single-AZ failover
- Abort threshold: 5xx > 2%
EOF
```
