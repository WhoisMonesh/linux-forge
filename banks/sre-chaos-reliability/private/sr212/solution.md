```bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/cron.md
# Runbook: cron

1. Check `systemctl status cron`
2. Inspect `journalctl -u cron -n 50`
3. Escalate if unrecovered in 15m.
EOF
```
