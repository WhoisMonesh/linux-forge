```bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/blob.md
# Runbook: blob

1. Check `systemctl status blob`
2. Inspect `journalctl -u blob -n 50`
3. Escalate if unrecovered in 15m.
EOF
```
