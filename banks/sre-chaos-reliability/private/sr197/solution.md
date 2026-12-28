```bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/bill.md
# Runbook: bill

1. Check `systemctl status bill`
2. Inspect `journalctl -u bill -n 50`
3. Escalate if unrecovered in 15m.
EOF
```
