```bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/key.md
# Runbook: key

1. Check `systemctl status key`
2. Inspect `journalctl -u key -n 50`
3. Escalate if unrecovered in 15m.
EOF
```
