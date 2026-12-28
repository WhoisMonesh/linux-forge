```bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/flag.md
# Runbook: flag

1. Check `systemctl status flag`
2. Inspect `journalctl -u flag -n 50`
3. Escalate if unrecovered in 15m.
EOF
```
