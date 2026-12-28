```bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/adm.md
# Game Day: adm

- Hypothesis: adm survives single-AZ failover
- Abort threshold: 5xx > 2%
EOF
```
