```bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/blob.md
# Game Day: blob

- Hypothesis: blob survives single-AZ failover
- Abort threshold: 5xx > 2%
EOF
```
