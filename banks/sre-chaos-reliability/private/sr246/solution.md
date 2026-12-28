```bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/map.md
# Runbook: map

1. Check `systemctl status map`
2. Inspect `journalctl -u map -n 50`
3. Escalate if unrecovered in 15m.
EOF
```
