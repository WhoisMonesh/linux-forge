```bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/cdn.md
# Runbook: cdn

1. Check `systemctl status cdn`
2. Inspect `journalctl -u cdn -n 50`
3. Escalate if unrecovered in 15m.
EOF
```
