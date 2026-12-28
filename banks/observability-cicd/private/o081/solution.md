```bash
mkdir -p /opt/sre/slos
cat <<'EOF' > /opt/sre/slos/etl-freshness.md
# SLO: etl-freshness

- Target: **15m**
- Window: 30d rolling
- Escalation: PagerDuty On-Call
EOF
```
