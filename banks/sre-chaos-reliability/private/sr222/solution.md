```bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/file.md
# Runbook: file

1. Check `systemctl status file`
2. Inspect `journalctl -u file -n 50`
3. Escalate if unrecovered in 15m.
EOF
```
