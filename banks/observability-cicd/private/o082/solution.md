```bash
mkdir -p /opt/sre/slos
cat <<'EOF' > /opt/sre/slos/backup-rpo.md
# SLO: backup-rpo

- Target: **5m**
- Window: 30d rolling
- Escalation: PagerDuty On-Call
EOF
```
