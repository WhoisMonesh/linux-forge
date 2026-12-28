```bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/cache.md
# Runbook: cache

1. Check `systemctl status cache`
2. Inspect `journalctl -u cache -n 50`
3. Escalate if unrecovered in 15m.
EOF
```
