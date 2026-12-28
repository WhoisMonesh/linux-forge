```bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/acct.md
# Runbook: acct

1. Check `systemctl status acct`
2. Inspect `journalctl -u acct -n 50`
3. Escalate if unrecovered in 15m.
EOF
```
