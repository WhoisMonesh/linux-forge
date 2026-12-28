```bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/meta.md
# Runbook: meta

1. Check `systemctl status meta`
2. Inspect `journalctl -u meta -n 50`
3. Escalate if unrecovered in 15m.
EOF
```
