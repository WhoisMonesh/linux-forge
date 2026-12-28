```bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/dns.md
# Runbook: dns

1. Check `systemctl status dns`
2. Inspect `journalctl -u dns -n 50`
3. Escalate if unrecovered in 15m.
EOF
```
