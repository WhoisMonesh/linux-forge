```bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/docs.md
# Runbook: docs

1. Check `systemctl status docs`
2. Inspect `journalctl -u docs -n 50`
3. Escalate if unrecovered in 15m.
EOF
```
