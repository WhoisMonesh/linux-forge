```bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/file.md
# Game Day: file

- Hypothesis: file survives single-AZ failover
- Abort threshold: 5xx > 2%
EOF
```
