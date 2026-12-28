```bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/gql.md
# Runbook: gql

1. Check `systemctl status gql`
2. Inspect `journalctl -u gql -n 50`
3. Escalate if unrecovered in 15m.
EOF
```
