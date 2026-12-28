```bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/hr.md
# Runbook: hr

1. Check `systemctl status hr`
2. Inspect `journalctl -u hr -n 50`
3. Escalate if unrecovered in 15m.
EOF
```
