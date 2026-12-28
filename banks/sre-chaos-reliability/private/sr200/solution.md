```bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/bus.md
# Runbook: bus

1. Check `systemctl status bus`
2. Inspect `journalctl -u bus -n 50`
3. Escalate if unrecovered in 15m.
EOF
```
