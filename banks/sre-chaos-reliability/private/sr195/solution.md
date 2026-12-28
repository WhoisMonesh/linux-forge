```bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/bak.md
# Runbook: bak

1. Check `systemctl status bak`
2. Inspect `journalctl -u bak -n 50`
3. Escalate if unrecovered in 15m.
EOF
```
