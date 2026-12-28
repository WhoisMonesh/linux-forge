```bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/ha.md
# Runbook: ha

1. Check `systemctl status ha`
2. Inspect `journalctl -u ha -n 50`
3. Escalate if unrecovered in 15m.
EOF
```
