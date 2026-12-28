```bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/form.md
# Game Day: form

- Hypothesis: form survives single-AZ failover
- Abort threshold: 5xx > 2%
EOF
```
