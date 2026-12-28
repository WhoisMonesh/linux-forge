```bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/geo.md
# Runbook: geo

1. Check `systemctl status geo`
2. Inspect `journalctl -u geo -n 50`
3. Escalate if unrecovered in 15m.
EOF
```
