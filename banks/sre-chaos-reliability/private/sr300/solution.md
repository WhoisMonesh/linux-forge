```bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/img.md
# Game Day: img

- Hypothesis: img survives single-AZ failover
- Abort threshold: 5xx > 2%
EOF
```
