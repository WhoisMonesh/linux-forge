```bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/batch.md
# Runbook: batch

1. Check `systemctl status batch`
2. Inspect `journalctl -u batch -n 50`
3. Escalate if unrecovered in 15m.
EOF
```
