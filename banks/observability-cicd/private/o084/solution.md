```bash
mkdir -p /opt/sre/slos
cat <<'EOF' > /opt/sre/slos/dns-availability.md
# SLO: dns-availability

- Target: **99.99%**
- Window: 30d rolling
- Escalation: PagerDuty On-Call
EOF
```
