```bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/cert.md
# Game Day: cert

- Hypothesis: cert survives single-AZ failover
- Abort threshold: 5xx > 2%
EOF
```
