```bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/log.md
# Runbook: log

1. Check `systemctl status log`
2. Inspect `journalctl -u log -n 50`
3. Escalate if unrecovered in 15m.
EOF
```
