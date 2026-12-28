```bash
mkdir -p /opt/sre/slos
cat <<'EOF' > /opt/sre/slos/db-write-durability.md
# SLO: db-write-durability

- Target: **99.999%**
- Window: 30d rolling
- Escalation: PagerDuty On-Call
EOF
```
