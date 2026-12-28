```bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/fw.md
# Runbook: fw

1. Check `systemctl status fw`
2. Inspect `journalctl -u fw -n 50`
3. Escalate if unrecovered in 15m.
EOF
```
