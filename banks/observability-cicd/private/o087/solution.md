```bash
mkdir -p /opt/sre/slos
cat <<'EOF' > /opt/sre/slos/incident-mtta.md
# SLO: incident-mtta

- Target: **5m**
- Window: 30d rolling
- Escalation: PagerDuty On-Call
EOF
```
