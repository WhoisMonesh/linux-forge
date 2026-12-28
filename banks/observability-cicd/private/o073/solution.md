```bash
mkdir -p /opt/sre/slos
cat <<'EOF' > /opt/sre/slos/api-availability.md
# SLO: api-availability

- Target: **99.95%**
- Window: 30d rolling
- Escalation: PagerDuty On-Call
EOF
```
