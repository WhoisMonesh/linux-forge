```bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/hook.md
# Game Day: hook

- Hypothesis: hook survives single-AZ failover
- Abort threshold: 5xx > 2%
EOF
```
