```bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/chat.md
# Runbook: chat

1. Check `systemctl status chat`
2. Inspect `journalctl -u chat -n 50`
3. Escalate if unrecovered in 15m.
EOF
```
