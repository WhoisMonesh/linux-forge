```bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/core.md
# Runbook: core

1. Check `systemctl status core`
2. Inspect `journalctl -u core -n 50`
3. Escalate if unrecovered in 15m.
EOF
```
