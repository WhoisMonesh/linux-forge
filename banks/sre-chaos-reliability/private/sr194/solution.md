```bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/auto.md
# Runbook: auto

1. Check `systemctl status auto`
2. Inspect `journalctl -u auto -n 50`
3. Escalate if unrecovered in 15m.
EOF
```
