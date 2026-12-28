```bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/inv.md
# Runbook: inv

1. Check `systemctl status inv`
2. Inspect `journalctl -u inv -n 50`
3. Escalate if unrecovered in 15m.
EOF
```
