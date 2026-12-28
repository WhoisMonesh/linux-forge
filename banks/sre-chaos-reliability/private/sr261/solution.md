```bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/boot.md
# Game Day: boot

- Hypothesis: boot survives single-AZ failover
- Abort threshold: 5xx > 2%
EOF
```
