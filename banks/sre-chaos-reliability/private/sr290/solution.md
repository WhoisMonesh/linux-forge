```bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/geo.md
# Game Day: geo

- Hypothesis: geo survives single-AZ failover
- Abort threshold: 5xx > 2%
EOF
```
