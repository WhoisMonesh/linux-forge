```bash
mkdir -p /opt/sre/slos
cat <<'EOF' > /opt/sre/slos/checkout-availability.md
# SLO: checkout-availability

- Target: **99.99%**
- Window: 30d rolling
- Escalation: PagerDuty On-Call
EOF
```
