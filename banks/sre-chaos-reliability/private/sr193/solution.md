```bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/auth.md
# Runbook: auth

1. Check `systemctl status auth`
2. Inspect `journalctl -u auth -n 50`
3. Escalate if unrecovered in 15m.
EOF
```
