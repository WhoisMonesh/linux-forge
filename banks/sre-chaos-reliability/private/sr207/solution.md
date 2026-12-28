```bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/ci.md
# Runbook: ci

1. Check `systemctl status ci`
2. Inspect `journalctl -u ci -n 50`
3. Escalate if unrecovered in 15m.
EOF
```
