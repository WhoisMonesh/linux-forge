```bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/boot.md
# Runbook: boot

1. Check `systemctl status boot`
2. Inspect `journalctl -u boot -n 50`
3. Escalate if unrecovered in 15m.
EOF
```
