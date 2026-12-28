```bash
mkdir -p /opt/sre/slos
cat <<'EOF' > /opt/sre/slos/deploy-lead-time.md
# SLO: deploy-lead-time

- Target: **1h**
- Window: 30d rolling
- Escalation: PagerDuty On-Call
EOF
```
