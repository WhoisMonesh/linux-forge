```bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/cms.md
# Runbook: cms

1. Check `systemctl status cms`
2. Inspect `journalctl -u cms -n 50`
3. Escalate if unrecovered in 15m.
EOF
```
