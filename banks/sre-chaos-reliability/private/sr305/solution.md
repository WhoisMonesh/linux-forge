```bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/kiosk.md
# Game Day: kiosk

- Hypothesis: kiosk survives single-AZ failover
- Abort threshold: 5xx > 2%
EOF
```
