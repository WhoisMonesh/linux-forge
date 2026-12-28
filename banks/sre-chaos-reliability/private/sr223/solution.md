```bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/fin.md
# Runbook: fin

1. Check `systemctl status fin`
2. Inspect `journalctl -u fin -n 50`
3. Escalate if unrecovered in 15m.
EOF
```
