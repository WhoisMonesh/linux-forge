```bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/kiosk.md
# Runbook: kiosk

1. Check `systemctl status kiosk`
2. Inspect `journalctl -u kiosk -n 50`
3. Escalate if unrecovered in 15m.
EOF
```
