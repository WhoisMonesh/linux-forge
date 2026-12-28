```bash
mkdir -p /opt/sre/slos
cat <<'EOF' > /opt/sre/slos/incident-mttr.md
# SLO: incident-mttr

- Target: **30m**
- Window: 30d rolling
- Escalation: PagerDuty On-Call
EOF
```
