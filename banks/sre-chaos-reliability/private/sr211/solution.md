```bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/crm.md
# Runbook: crm

1. Check `systemctl status crm`
2. Inspect `journalctl -u crm -n 50`
3. Escalate if unrecovered in 15m.
EOF
```
