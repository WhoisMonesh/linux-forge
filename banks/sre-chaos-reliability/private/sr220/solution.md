```bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/exp.md
# Runbook: exp

1. Check `systemctl status exp`
2. Inspect `journalctl -u exp -n 50`
3. Escalate if unrecovered in 15m.
EOF
```
