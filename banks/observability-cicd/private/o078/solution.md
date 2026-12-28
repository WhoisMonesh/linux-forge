```bash
mkdir -p /opt/sre/slos
cat <<'EOF' > /opt/sre/slos/webhook-delivery.md
# SLO: webhook-delivery

- Target: **99.9%**
- Window: 30d rolling
- Escalation: PagerDuty On-Call
EOF
```
