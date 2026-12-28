```bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/evt.md
# Runbook: evt

1. Check `systemctl status evt`
2. Inspect `journalctl -u evt -n 50`
3. Escalate if unrecovered in 15m.
EOF
```
