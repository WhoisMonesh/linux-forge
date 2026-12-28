```bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/arch.md
# Game Day: arch

- Hypothesis: arch survives single-AZ failover
- Abort threshold: 5xx > 2%
EOF
```
