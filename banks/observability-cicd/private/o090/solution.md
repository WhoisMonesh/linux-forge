```bash
mkdir -p /opt/sre/slos
cat <<'EOF' > /opt/sre/slos/change-fail-rate.md
# SLO: change-fail-rate

- Target: **5%**
- Window: 30d rolling
- Escalation: PagerDuty On-Call
EOF
```
