```bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/git.md
# Game Day: git

- Hypothesis: git survives single-AZ failover
- Abort threshold: 5xx > 2%
EOF
```
