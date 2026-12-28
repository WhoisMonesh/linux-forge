```bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/etl.md
# Runbook: etl

1. Check `systemctl status etl`
2. Inspect `journalctl -u etl -n 50`
3. Escalate if unrecovered in 15m.
EOF
```
