```bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/ci.md
# Game Day: ci

- Hypothesis: ci survives single-AZ failover
- Abort threshold: 5xx > 2%
EOF
```
