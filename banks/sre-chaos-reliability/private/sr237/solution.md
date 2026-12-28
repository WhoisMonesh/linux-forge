```bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/idx.md
# Runbook: idx

1. Check `systemctl status idx`
2. Inspect `journalctl -u idx -n 50`
3. Escalate if unrecovered in 15m.
EOF
```
