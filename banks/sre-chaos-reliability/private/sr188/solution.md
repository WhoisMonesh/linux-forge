```bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/adm.md
# Runbook: adm

1. Check `systemctl status adm`
2. Inspect `journalctl -u adm -n 50`
3. Escalate if unrecovered in 15m.
EOF
```
