```bash
mkdir -p /opt/sre/slos
cat <<'EOF' > /opt/sre/slos/tls-renewal-lead.md
# SLO: tls-renewal-lead

- Target: **30d**
- Window: 30d rolling
- Escalation: PagerDuty On-Call
EOF
```
