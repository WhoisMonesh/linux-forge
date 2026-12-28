```bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/gw.md
# Runbook: gw

1. Check `systemctl status gw`
2. Inspect `journalctl -u gw -n 50`
3. Escalate if unrecovered in 15m.
EOF
```
