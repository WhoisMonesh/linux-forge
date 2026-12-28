```bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/iam.md
# Runbook: iam

1. Check `systemctl status iam`
2. Inspect `journalctl -u iam -n 50`
3. Escalate if unrecovered in 15m.
EOF
```
