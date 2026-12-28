```bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/arch.md
# Runbook: arch

1. Check `systemctl status arch`
2. Inspect `journalctl -u arch -n 50`
3. Escalate if unrecovered in 15m.
EOF
```
