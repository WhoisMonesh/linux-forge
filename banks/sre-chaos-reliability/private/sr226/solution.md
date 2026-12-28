```bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/form.md
# Runbook: form

1. Check `systemctl status form`
2. Inspect `journalctl -u form -n 50`
3. Escalate if unrecovered in 15m.
EOF
```
