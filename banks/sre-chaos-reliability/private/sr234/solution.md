```bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/hook.md
# Runbook: hook

1. Check `systemctl status hook`
2. Inspect `journalctl -u hook -n 50`
3. Escalate if unrecovered in 15m.
EOF
```
