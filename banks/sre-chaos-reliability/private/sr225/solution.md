```bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/flow.md
# Runbook: flow

1. Check `systemctl status flow`
2. Inspect `journalctl -u flow -n 50`
3. Escalate if unrecovered in 15m.
EOF
```
