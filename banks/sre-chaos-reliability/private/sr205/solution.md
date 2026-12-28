```bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/cert.md
# Runbook: cert

1. Check `systemctl status cert`
2. Inspect `journalctl -u cert -n 50`
3. Escalate if unrecovered in 15m.
EOF
```
