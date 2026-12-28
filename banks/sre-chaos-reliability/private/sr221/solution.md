```bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/fed.md
# Runbook: fed

1. Check `systemctl status fed`
2. Inspect `journalctl -u fed -n 50`
3. Escalate if unrecovered in 15m.
EOF
```
