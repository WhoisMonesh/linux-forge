```bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/job.md
# Game Day: job

- Hypothesis: job survives single-AZ failover
- Abort threshold: 5xx > 2%
EOF
```
