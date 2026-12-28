```bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/cli.md
# Runbook: cli

1. Check `systemctl status cli`
2. Inspect `journalctl -u cli -n 50`
3. Escalate if unrecovered in 15m.
EOF
```
