```bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/edge.md
# Runbook: edge

1. Check `systemctl status edge`
2. Inspect `journalctl -u edge -n 50`
3. Escalate if unrecovered in 15m.
EOF
```
