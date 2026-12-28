```bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/git.md
# Runbook: git

1. Check `systemctl status git`
2. Inspect `journalctl -u git -n 50`
3. Escalate if unrecovered in 15m.
EOF
```
