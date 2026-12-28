```bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/app.md
# Runbook: app

1. Check `systemctl status app`
2. Inspect `journalctl -u app -n 50`
3. Escalate if unrecovered in 15m.
EOF
```
