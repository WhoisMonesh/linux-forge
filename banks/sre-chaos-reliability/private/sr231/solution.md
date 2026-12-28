```bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/grpc.md
# Runbook: grpc

1. Check `systemctl status grpc`
2. Inspect `journalctl -u grpc -n 50`
3. Escalate if unrecovered in 15m.
EOF
```
