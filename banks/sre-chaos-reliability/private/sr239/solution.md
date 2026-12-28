```bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/ing.md
# Runbook: ing

1. Check `systemctl status ing`
2. Inspect `journalctl -u ing -n 50`
3. Escalate if unrecovered in 15m.
EOF
```
