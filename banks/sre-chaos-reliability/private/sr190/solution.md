```bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/api.md
# Runbook: api

1. Check `systemctl status api`
2. Inspect `journalctl -u api -n 50`
3. Escalate if unrecovered in 15m.
EOF
```
