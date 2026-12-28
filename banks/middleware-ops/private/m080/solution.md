```bash
mkdir -p /etc/systemd/journald.conf.d
cat <<'EOF' > /etc/systemd/journald.conf.d/retention.conf
MaxRetentionSec=14day
EOF
```
