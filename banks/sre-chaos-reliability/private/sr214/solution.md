```bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/db.md
# Runbook: db

1. Check `systemctl status db`
2. Inspect `journalctl -u db -n 50`
3. Escalate if unrecovered in 15m.
EOF
```
