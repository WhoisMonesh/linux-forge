```bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/dns.md
# Game Day: dns

- Hypothesis: dns survives single-AZ failover
- Abort threshold: 5xx > 2%
EOF
```
