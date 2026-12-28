```bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/img.md
# Runbook: img

1. Check `systemctl status img`
2. Inspect `journalctl -u img -n 50`
3. Escalate if unrecovered in 15m.
EOF
```
