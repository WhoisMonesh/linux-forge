```bash
mkdir -p /opt/sre/slos
cat <<'EOF' > /opt/sre/slos/email-dispatch.md
# SLO: email-dispatch

- Target: **99.5%**
- Window: 30d rolling
- Escalation: PagerDuty On-Call
EOF
```
