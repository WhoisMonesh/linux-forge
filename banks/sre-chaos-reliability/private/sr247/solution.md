```bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/mesh.md
# Runbook: mesh

1. Check `systemctl status mesh`
2. Inspect `journalctl -u mesh -n 50`
3. Escalate if unrecovered in 15m.
EOF
```
