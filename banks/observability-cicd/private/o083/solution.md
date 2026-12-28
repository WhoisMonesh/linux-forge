```bash
mkdir -p /opt/sre/slos
cat <<'EOF' > /opt/sre/slos/backup-rto.md
# SLO: backup-rto

- Target: **30m**
- Window: 30d rolling
- Escalation: PagerDuty On-Call
EOF
```
