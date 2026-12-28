```bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/mail.md
# Runbook: mail

1. Check `systemctl status mail`
2. Inspect `journalctl -u mail -n 50`
3. Escalate if unrecovered in 15m.
EOF
```
