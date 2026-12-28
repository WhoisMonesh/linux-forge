```bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/alert.md
# Runbook: alert

1. Check `systemctl status alert`
2. Inspect `journalctl -u alert -n 50`
3. Escalate if unrecovered in 15m.
EOF
```
