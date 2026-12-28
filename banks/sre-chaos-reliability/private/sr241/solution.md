```bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/job.md
# Runbook: job

1. Check `systemctl status job`
2. Inspect `journalctl -u job -n 50`
3. Escalate if unrecovered in 15m.
EOF
```
