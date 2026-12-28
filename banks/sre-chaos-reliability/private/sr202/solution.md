```bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/calc.md
# Runbook: calc

1. Check `systemctl status calc`
2. Inspect `journalctl -u calc -n 50`
3. Escalate if unrecovered in 15m.
EOF
```
